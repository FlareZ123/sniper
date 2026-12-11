#!/usr/bin/env python3
"""Pure-Python exact bounded-rank gap-window pressure certificates."""
from fractions import Fraction as Q
from math import comb

def matrix(r,x):
    return [[sum((x**g for g in range(2*r+1) if max(0,s+g-r)==t),Q(0)) for t in range(r+1)] for s in range(r+1)]

def check_pressure(r,x,y,q):
    assert len(q)==r+1 and min(q)>0 and x>0 and y>0
    for s,row in enumerate(matrix(r,x)):
        assert y*sum(a*v for a,v in zip(row,q))<=q[s]

def g(j,s):
    if s<0:return 0
    if j==0:return 3**s
    return sum(comb(v+j-1,j-1)*3**(s-v) for v in range(s+1))

def score(a,b,j,s):
    return g(j-a,s-b) if a<j else 2**(a-j)*g(0,s-b-a+j)

def dual_bound(r,j,s,x,y,lam,sparse):
    """All positive-rank types; at most one pure-b marker of any exponent."""
    U=lam;pos=[]
    for a in range(1,r+1):
        for b in range(1,s+1):
            c=score(a,b,j,s)
            if not c:continue
            red=c-lam*x**a*y**b
            if red>0:
                cap=1 if a<=sparse else comb(a+b,a)
                U+=cap*red;pos.append((a,b,cap))
    # Any zero-score word only improves the bound. There is at most one
    # pure-b word, since two different powers of b do not form a UD code.
    U+=max([Q(0)]+[score(0,b,j,s)-lam*y**b for b in range(1,s+1)])
    assert U<g(j,s),(j,s,U,g(j,s))
    print('strict',j,s,'exact floor',U.numerator//U.denominator,'positive types',pos)
    return U

def late(r,j,s,x,y):
    assert x==Q(2,3) and y>Q(1,3)
    assert 3**s*Q(3,2)**j/(3*y)<g(j,s)
    print('all later degrees',j,'from',s)

if __name__=='__main__':
    x=Q(671,1000);y=Q(333859410227,10**12)
    q=[1000000000000,992757957932,981965048739,965880236231,941908831600,906183936471]
    check_pressure(5,x,y,q)
    u=dual_bound(5,3,5,x,y,Q(400903,500),0)
    assert u==Q(100467575058615122309721759,125000000000000000000000)
    x=Q(67,100);y=Q(334791333951,10**12)
    q=[1000000000000,992848755296,982175255738,966244659382,942467649897,906979576037]
    check_pressure(5,x,y,q)
    dual_bound(5,4,6,x,y,Q(121000000000000000000000000000000,33711092222658272055141615963),2)
    dual_bound(5,5,7,x,y,Q(2430000000000000000000000,150670061857755535919),3)
    x=Q(2,3);y=Q(337903484193,10**12)
    q=[1000000000000,993144773709,982861934273,967437675118,944301286386,909596703288]
    check_pressure(5,x,y,q)
    for j,s in [(3,6),(4,7),(5,8)]:late(5,j,s,x,y)
