p0;p1.
w:-p0.
:- not a,b,q0.
w:-p1,q1.
q1:-w,b.
q0;q1.
{b}.
q0:-w,a.
{a}.
#project p0.
#project p1.
#project q0.
#project q1.
