day(5).
testResult(part1, "test", 4268).
testResult(part2, "test", 35332647).

:- use_module(lib/solve).

reachableWithN(0, Value, [Value]) :- !.
reachableWithN(C, Value, Reachable) :-
  Cn is C - 1,
  setof(N, button(Value, N), NextValues),
  bagof(R, V^(member(V, NextValues), reachableWithN(Cn, V, R)), RestValues),
  append(RestValues, Rest),
  sort([Value|Rest], Reachable).

resultPart1(_, Result) :-
  reachableWithN(3, 0, Reachable),
  sum_list(Reachable, Result).

reachable(Value, [Value]) :- done(Value), !.
reachable(Value, Reachable) :-
  assert(done(Value)),
  setof(N, checkedButton(Value, N), NextValues),
  bagof(R, V^(member(V, NextValues), reachable(V, R)), RestValues),
  append(RestValues, Rest),
  sort([Value|Rest], Reachable).

checkedButton(Value, Result) :- button(Value, R), (R < 10000 -> Result = R ; R = Value).

resultPart2(_, Result) :-
  reachable(0, Reachable),
  sum_list(Reachable, Result).

/* required for loadData */
data_line(Buttons, Line) :- 
  split_string(Line, " ", "[]", ButtonStrings),
  maplist(parseButton, ButtonStrings, Buttons).

initPredicates() :- retractall(button(_,_)), retractall(done(_)).

parseButton(String, Button) :-
  re_matchsub("^(\\d+)$", String, re_match{0: _, 1: Number}),
  Button = number{v: Number},
  number_string(V, Number),
  assert(button(Value, Result) :- Result is Value * 10 + V).
parseButton(String, Button) :-
  re_matchsub("^\\*(\\d+)$", String, re_match{0: _, 1: Factor}),
  Button = mul{f: Factor},
  number_string(F, Factor),
  assert(button(Value, Result) :- Result is Value * F).
parseButton(String, Button) :-
  re_matchsub("^\\/(\\d+)$", String, re_match{0: _, 1: Divisor}),
  Button = div{d: Divisor},
  number_string(D, Divisor),
  assert(button(Value, Result) :- Result is Value div D).
parseButton(String, Button) :-
  re_matchsub("^(\\d+)->(\\d+)$", String, re_match{0: _, 1: A, 2: B}),
  Button = replace{a: A, b: B},
  assert(button(Value, Result) :- (number_string(Value, S1), re_replace(A/g, B, S1, S2), number_string(Result, S2))).
parseButton("oct", Button) :-
  Button = oct,
  assert(button(Value, Result) :- dec_oct(Value, Result)).
parseButton("bksp", Button) :-
  Button = bksp,
  assert(button(Value, Result) :- Result is Value div 10).

dec_oct(0, 0) :- !.
dec_oct(Decimal, Octal) :-
  D1 is Decimal mod 8, D2 is Decimal // 8,
  dec_oct(D2, OctalRest),
  Octal is OctalRest * 10 + D1.
