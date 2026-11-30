#!/usr/bin/env python3
"""Exact rational endpoint checks for the five-band analytic cutoff 600.
No graph enumeration, floating-point arithmetic, or numerical LP dependency.
"""
from fractions import Fraction as Q
from math import factorial
from functools import lru_cache

def atanh_bounds(y):
    assert 0<=y<=Q(1,3)
    p=2*sum((y**(2*j+1)/Q(2*j+1) for j in range(32)),Q(0))
    e=2*y**65/(65*(1-y*y))
    return p,p+e

@lru_cache(None)
def logb(x):
    x=Q(x)
    assert x>0
    if x<1:
        lo,hi=logb(1/x); return -hi,-lo
    if x>=2:
        t=0
        while x>=2: x/=2;t+=1
        a,b=logb(x)
        c,d=atanh_bounds(Q(1,3))
        return a+t*c,b+t*d
    return atanh_bounds((x-1)/(x+1))

def linlog(*pairs):
    lo=hi=Q(0)
    for a,x in pairs:
        u,v=logb(Q(x))
        lo+=min(a*u,a*v);hi+=max(a*u,a*v)
    return lo,hi

def H(a):return linlog((1+a,1+a),(-a,a))
def J(a):return linlog((2+a,2+a),(-2*(1+a),1+a),(a,a))
def S(c,x):return linlog((c,c),(-x,x),(-(c-x),c-x))
def Rrate(c):return linlog((3*(c-1),c-1),(-2*(c-2),c-2),(-c,c))
rows=[tuple(map(Q,r)) for r in [
("2.37","2.39",".2",".11",".062",5,".19",2),
("2.39","2.6",".16",".072",".052",3,".3125",1),
("2.6","3",".1",".084",".046",3,".25",1),
("3","4",".053",".057",".036",2,"1/6",1),
("4","5",".032",".059",".035",1,".125",1)]]
k=600
def less_exp(coef,exponent):
    return logb(Q(coef))[1]<exponent

for a,b,x,g,v,l,t,m in rows:
    l=int(l)
    assert J(b-2)[0]-S(b,x)[1]>g
    assert x*logb(a-1)[0]>v
    assert less_exp(100*m*(b*k+1),(g-v)*k)
    assert t>(1/(a-1))**(l+1)
    assert less_exp(Q(9,2)*(b*k)**l/factorial(l)/(t-(1/(a-1))**(l+1)),v*k)
    assert (g-v)*k>1 and v*k>l
    print("row",str(a),str(b),"PASS")
assert logb(Q(2))[0]>Q(".69")
assert less_exp(10,(Q(".69")-Q(".062"))*k)
assert less_exp(Q(11,5)*5000*k,Q(".035")*k)
assert less_exp(1980*k*k,Q(".035")*k)
assert less_exp(20*k,2*k*Q(".69"))
assert H(Q(".37"))[0]>Q(".79")
assert less_exp(Q("1.39")*(Q("1.39")*k+1),Q(".02")*k)
assert S(Q("2.39"),Q(".2"))[1]<Q(".69")
assert less_exp(82000,Q(".08")*k)
assert less_exp(2000,Q(".062")*k)
assert less_exp(64*6*(3*k+1),Q(".11")*k)
assert less_exp(64,Q(".062")*k)
assert H(Q(".49"))[0]>Q(".94") and J(Q(".37"))[1]<Q(".82")
assert less_exp(20*(Q("1.5")*k+1)*(Q("1.39")*k+1),Q(".12")*k)
assert Q(24,k)+Q(1,20)<Q(1,2)
assert less_exp(18*(k+1),Q(k,20)*logb(Q(3,2))[0])
assert Q(k,20)*logb(Q(3,2))[0]>1
assert Rrate(Q("2.37"))[1]<-Q(".015")
assert Rrate(Q("2.39"))[0]>Q(".025")
assert less_exp(8,Q(".015")*k)
assert 2*logb(Q(50))[1]+logb(Q(k))[1]<2*Q(".025")*k
print("all endpoint certificates PASS")
