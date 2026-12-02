day(2).
testResult(part1, "1.test-1", 16).
testResult(part1, "1.test-2", 11).
testResult(part1, "1.test-3", 30).
testResult(part1, "1.test-4", 35).
testResult(part2, "2.test-1", 32).
testResult(part2, "2.test-2", 33).
testResult(part2, "2.test-3", 55).
testResult(part2, "2.test-4", 103).

:- use_module(lib/solve).

extract(_, [], [], []) :- !.
extract(H, [H|T], [H|Hn], Tn) :- !, extract(H, T, Hn, Tn).
extract(E, [H|T], Hn, [H|Tn]) :- !, extract(E, T, Hn , Tn).

optimizeProgram([], [], []).
optimizeProgram([H|T], Program, OptimizedProgram) :-
  extract(H, Program, Hs, RemainingProgram),
  optimizeProgram(T, RemainingProgram, RemainingOptimizedProgram),
  append(Hs, RemainingOptimizedProgram, OptimizedProgram).

next(C, N) :- append([_,[C,N],_], [r,o,y,g,b,v,r]), !.

process([], _, 0).
process([W|T], W, C) :- !, next(W, N), process(T, N, Cn), C is Cn+1.
process(Program, W, C) :- !, next(W, N), process(Program, N, Cn), C is Cn+1.

resultPart1([Program], Result) :- process(Program, o, Result).

resultPart2([Program], Result) :-
  optimizeProgram([r, v, b, g, y, o], Program, OptimizedProgram),
  process(OptimizedProgram, o, Result).

/* required for loadData */
data_line(Program, Line) :- string_chars(Line, Program).
