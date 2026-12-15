#!/usr/bin/env python3
"""Exact prefix-slack selector inequalities. (alpha,beta) are integer numerators at scale D."""
from itertools import combinations_with_replacement, product
from fractions import Fraction

def domain(k,q):
    n=3*k+1
    assert 0<=q<=n
    return range(max(0,k-n+q),min(k,q)+1)

def valid(k,q,D,profile):
    p=tuple(domain(k,q))
    if D<=0 or set(profile)!=set(p): return False
    if any(not (0<=profile[x][0]<=profile[x][1]<=D) for x in p): return False
    for x,y,z in combinations_with_replacement(p,3):
        s=q-x-y-z
        if s>=0:
            if sum(profile[t][0] for t in (x,y,z))>D*(s+1): return False
            if sum(profile[t][1] for t in (x,y,z))>D*(s+2): return False
    for x,y in product(p,repeat=2):
        s=q-2*x-y
        if s==0 and (profile[x][0] or profile[x][1]+profile[y][1]>D): return False
        if s==1 and profile[x][0]+profile[y][0]>D: return False
    for x in p:
        s=q-3*x
        if s in (0,1) and profile[x][0]: return False
        if s==0 and profile[x][1]: return False
    return True

def deterministic(k,q):
    p=tuple(domain(k,q))
    for slots in product(range(3),repeat=len(p)):
        prof={x:(int(j==0),int(j<=1)) for x,j in zip(p,slots)}
        if valid(k,q,1,prof): yield prof

def objective(p,c):
    return sum(a*c[2*x]+b*c[2*x+1] for x,(a,b) in p.items())

def strict_example():
    k,q,D=8,8,3
    prof=dict(enumerate([(0,0),(0,2),(0,1),(0,2),(0,2),(3,3),(0,0),(0,0),(3,3)]))
    c=[-2,1,4,3,0,6,-7,4,8,7,5,-2,-8,-10,-6,-8,8,0]
    assert valid(k,q,D,prof)
    scores=[objective(p,c) for p in deterministic(k,q)]
    assert len(scores)==545 and max(scores)==22
    value=Fraction(objective(prof,c),D)
    assert value==Fraction(67,3)>max(scores)
    print('strict fractional example','q',q,'D',D,'value',value,'best deterministic',max(scores),'valid deterministic',len(scores))
    assert valid(8,24,1,{7:(1,1),8:(0,0)})
    print('low-count nonmonotone selector valid at k=8,q=24')
    for k in range(1,13):
        for q in range(3*k+2):
            lo=min((q-1-k)//2,(q-2)//3)
            prof={p:(int(p<=lo),int(p<=lo)) for p in domain(k,q)}
            assert valid(k,q,1,prof)
    print('low-count closed-form selector checked for k=1..12 and every q')

if __name__=='__main__': strict_example()
