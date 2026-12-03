day(3).
testResult(part1, "test-1", 1).
testResult(part1, "1.test-2", 1).
testResult(part1, "1.test-3", 1).
testResult(part1, "1.test-4", 1).
testResult(part1, "1.test-5", 2).
testResult(part1, "1.test-6", 2).
testResult(part1, "1.test-7", 2).
testResult(part1, "1.test-8", 2).
testResult(part1, "1.test-9", 5).
testResult(part1, "1.test-10", 30).
testResult(part2, "test-1", 1).
testResult(part2, "2.test-2", 1).
testResult(part2, "2.test-3", 1).
testResult(part2, "2.test-4", 1).
testResult(part2, "2.test-5", 6).
testResult(part2, "2.test-6", 6).
testResult(part2, "2.test-7", 5).
testResult(part2, "2.test-8", 196).

:- use_module(lib/solve).

square([X, Y], S) :- 
  tree(X, Y), tree(X, Yp),
  S is Yp - Y, S > 0, Xp is X + S,
  tree(Xp, Y), tree(Xp, Yp).

squareAnyDirection([X, Y], [Sx, Sy]) :-
  tree(X, Y), tree(X2, Y2),
  Sx is X2 - X, Sx > 0, Sy is Y2 - Y, Sy >= 0,
  X3 is X  - Sy, Y3 is Y  + Sx, tree(X3, Y3),
  X4 is X2 - Sy, Y4 is Y2 + Sx, tree(X4, Y4).

resultPart1(_, Result) :- 
  bagof([Start,Size], square(Start, Size), Squares),
  length(Squares, Result).

resultPart2(_, Result) :- 
  bagof([Start,Size], squareAnyDirection(Start, Size), Squares),
  length(Squares, Result).

/* required for loadData */
initPredicates() :- retractall(tree(_, _)).

data_line(Index, Trees, Line) :- string_chars(Line, Trees), assertTrees(Index, 1, Trees).

assertTrees(_, _, []).
assertTrees(X, Y, [#|T]) :- assert(tree(X, Y)),  Yn is Y + 1, assertTrees(X, Yn, T).
assertTrees(X, Y, [_|T]) :- Yn is Y + 1, assertTrees(X, Yn, T).
