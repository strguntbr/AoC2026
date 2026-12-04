day(4).
testResult(part1, "1.test", 16).
testResult(part2, "2.test", 16).

:- use_module(lib/solve).

split(Barcode, false, Start, End) :- append(Start, End, Barcode), length(Start, L),  length(End, L).
split(Barcode, true,  Start, End) :- append(Start, End, Barcode), length(Start, Ls), length(End, Le),  Ls >= Le.

color(X, X, X) :- !.
color('?', X, X) :- !.
color(X, '?', X) :- !.

merge(Barcode, [], Barcode).
merge([H1|T1], [H2|T2], [H|T]) :-
  color(H1, H2, H), 
  merge(T1, T2, T).

fold(Barcode, First, Result) :-
  split(Barcode, First, Start, End),
  merge(Start, End, Merged),
  (fold(Merged, false, Result) ; Result = Merged).

shortestSequenceOfInstructions(Barcode, ShortestLength) :-
  bagof(F, fold(Barcode, true, F), FoldedBarcodes),
  maplist(length, FoldedBarcodes, Lengths),
  min_list(Lengths, ShortestLength).

resultPart1(Barcodes, Result) :-
  maplist(shortestSequenceOfInstructions, Barcodes, Instructions),
  sum_list(Instructions, Result).

resultPart2(Barcodes, Result) :-
  append(Barcodes, Barcode),
  shortestSequenceOfInstructions(Barcode, Result).

/* required for loadData */
data_line(Colors, Line) :- string_chars(Line, Colors).
