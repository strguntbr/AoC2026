day(1). testResult(part1, 186276). testResult(part2, 193050).

:- use_module(lib/solve).

compareCount(<, E1, E2) :- E1.count < E2.count, !.
compareCount(>, E1, E2) :- E1.count > E2.count, !.
compareCount(<, E1, E2) :- E1.id < E2.id, !.
compareCount(>, E1, E2) :- E1.id > E2.id, !.
compareCount(=, _, _).

remove(_, [], 0, []).
remove(H, [H|T], C, Tn) :- !, remove(H, T, Cn, Tn), C is Cn+1.
remove(R, [H|T], Cn, [H|Tn]) :- remove(R, T, Cn, Tn).

counts([], []).
counts([H|T], [count{id: H, count: C}|OtherCounts]) :-
  remove(H, [H|T], C, RemainingContainers),
  counts(RemainingContainers, OtherCounts).

resultPart1(Numbers, Result) :-
  counts(Numbers, Counts),
  predsort(compareCount, Counts, SortedCounts),
  append(_, [E1, E2, E3], SortedCounts),
  Result is E1.id * E2.id * E3.id.

resultPart2(Numbers, Result) :-
  counts(Numbers, Counts),
  predsort(compareCount, Counts, [E1, E2, E3 | _]),
  Result is E1.id * E2.id * E3.id.

/* required for loadData */
data_line(Number, Line) :- number_string(Number, Line).
