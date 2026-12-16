#!/usr/bin/env python3
"""Exhaustive exact interval certificate for the 11/2 center-median threshold."""
from fractions import Fraction as Q
from collections import Counter

c=Q(7,22)
assert 4*(1+c*14)**2/9-14+1 == Q(27,121)>0
assert 8*c*(1+c*14)/9-1 == Q(197,363)>0
assert Q(-71,99)**2-4*Q(49,1089)*Q(31,9)==Q(-115,1089)<0

start=((Q(11,2),Q(14)),(Q(1),Q(4)),(Q(1),Q(3)))

def upper_L(Nlo, vhi):
    D=max(2*Nlo-9*vhi, 2*Nlo-3-6*vhi)
    U=min(Q(1),vhi)
    if D>0: U=min(U,vhi*vhi/D)
    return U

def reject(B):
    (nl,nu),(sl,su),(tl,tu)=B
    if su+tu<1+c*nl: return 'mass'
    if su<tl or sl>2*tu: return 'ratio'
    P=2*sl*tl
    if P>nu-1: return 'expansion'
    Ls=upper_L(nl,su-1)
    Lt=upper_L(nl,tu-1)
    A=max((sl-1)*(1-Ls),(tl-1)*(1-Lt))
    delta=max(Q(0),sl-2*tu+1-Ls)
    if delta>Q(1,2): return 'sibling'
    if P+2*A+2*delta>nu-1: return 'stem'
    return None

stack=[(start,0)]; counts=Counter();depth=0;nodes=0
while stack:
    B,d=stack.pop();nodes+=1;depth=max(depth,d)
    r=reject(B)
    if r is not None: counts[r]+=1;continue
    if d>=90:
        raise AssertionError(('UNRESOLVED',B,d,counts))
    i=max(range(3),key=lambda j:(B[j][1]-B[j][0]) / (3 if j==0 else 1))
    lo,hi=B[i];mid=(lo+hi)/2
    for p in [(lo,mid),(mid,hi)]: stack.append((B[:i]+(p,)+B[i+1:],d+1))
assert nodes==3531 and depth==32
assert counts==Counter(stem=932,mass=587,expansion=19,ratio=225,sibling=3)
assert sum(counts.values())==1766
print('PASS',nodes,'nodes; max depth',depth,'reject leaves',dict(counts))
