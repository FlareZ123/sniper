#!/usr/bin/env python3
"""Exact new arithmetic for the global fourth-physical-insertion theorem."""
from fractions import Fraction as F
from math import factorial

N,Q = 128,100000
total=0
for i in range(1,N):
    lo,hi=0,Q
    while hi-lo>1:
        j=(lo+hi)//2
        if j**3*N*N <= i*(N-i)*Q**3:
            lo=j
        else:
            hi=j
    assert lo**3*N*N <= i*(N-i)*Q**3 < (lo+1)**3*N*N
    total += lo
assert total==6772830
Llo=F(total,N*Q)
qlo=F(6719,1000)
assert 4**8*1000**3 > (6*6719)**3
assert F(1,4)-Llo**2*qlo/8 < F(121,8000)
h2=F(1,20)*F(22,31)**2
D=F(1,8)+F(3,5)*h2
assert h2==F(121,4805)
assert D==F(26929,192200)
assert D/F(5,16)==F(53858,120125) < F(9,20)
print("Exact center and cross-pairing bound PASS")

J=F(625,1732); c1=F(1307,8000)
assert 192*J**2>25
rows=[(1,567,456),(2,726,567),(3,800,618),(4,844,647),
      (10,927,707),(20,952,729),(30,958,737),(40,960,741),
      (50,962,743),(100,964,748)]
def tail(w):
    assert J*w<30
    return J**5*w**4/(factorial(5)*factorial(4)*(1-J*w/30))
for k,x,y in rows:
    x,y=F(x,100),F(y,100)
    w=x*x/(1+x)+x*x/(k*(k+x))
    H=c1*(1+x)/(3*(1+x+x*x/3))
    assert y>=F(3,2)
    Ht=c1/3*(1-5*y*y/(12*(1+y+y*y/3)))
    assert H>tail(w)
    assert Ht>tail(y*(1+F(1,k)))
print("All 20 exact interval inequalities PASS")
