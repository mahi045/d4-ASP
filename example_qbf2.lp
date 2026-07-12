% Run with options: A=2 a=1 c=2 E=1 e=2 k=2 o=example_qbf2.lp 
% e0 | ne0.
a0 | na0.
a1 | na1.
a0 :- w.
na0 :- w.
a1 :- w.
na1 :- w.
w1 :- a1,na0.
w1 :- na0,na1.
w :- w1.
:- not w.
