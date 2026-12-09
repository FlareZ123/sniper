"""Exact replay of MO 518368 construction, independent of Lean.

The general field, CRT, and local-ring claims are analytic, not inferred
from these finite checks.
"""
from itertools import product
from math import prod

PAIRS = ((0,1),(0,2),(1,0),(1,2),(2,0),(2,1))

def check_mod4():
    edges = set()
    count = 0
    for a,b,c,d,e,f in product(range(4), repeat=6):
        q = (a,b,c,d,e,f)
        if any((x*x-x*x*x)%4 for x in q) or prod(q)%4 != 2:
            continue
        count += 1
        edges.add((a*a*b*b*e*f % 4, c*c*e*e*b*d % 4))
    assert count == 6 and edges == set(PAIRS)
    return 4**6, count

def check_crt(n,p,e):
    pe = p**e
    assert n%pe == 0 and n//pe%p != 0
    # c = p modulo the chosen primary factor, 1 on all others.
    c = next(x for x in range(n) if x%pe==p and x%(n//pe)==1%(n//pe))
    allowed = [x for x in range(n) if pow(x,e,n)==pow(x,e+1,n)]
    # Dynamic enumeration of the six selector positions; count multiplicities
    # while retaining the two output products.
    states = {(1%n,1%n,1%n): 1}
    # Labels 0,1,2 correspond respectively to powers c^e,c^0,c^1.
    power = {0:e,1:0,2:1}
    for i,j in PAIRS:
        nxt = {}
        for (z,u,v), count in states.items():
            for x in allowed:
                key=(z*x%n,u*pow(x,power[i],n)%n,v*pow(x,power[j],n)%n)
                nxt[key]=nxt.get(key,0)+count
        states=nxt
    projected={(u,v):count for (z,u,v),count in states.items() if z==c}
    labels={i:pow(c,power[i],n) for i in power}
    assert len(set(labels.values())) == 3
    assert projected=={(labels[i],labels[j]):1 for i,j in PAIRS}, (n,p,e,projected)
    return len(states)

if __name__ == '__main__':
    print('mod 4 assignments, valid:', *check_mod4())
    cases=[]
    for n in range(4,101):
        for p in (2,3,5,7):
            e=0; m=n
            while m%p==0:
                m//=p; e+=1
            if e>=2:
                cases.append((n,p,e))
    total=sum(check_crt(*case) for case in cases)
    print('CRT selector cases, terminal DP states:',len(cases),total)
