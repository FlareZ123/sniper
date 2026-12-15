#!/usr/bin/env python3
"""Exact local Muirhead certificates for the literal multinomial determinants.
Every negative orbit is compensated by moving one exponent from rank 3 to rank 2.
The integer capacity check permits shared majorizers but never double-counts mass.
"""
from collections import Counter
from math import factorial
from functools import lru_cache
from itertools import permutations
import sys

def dominates(x,y):
    a=b=0
    for u,v in zip(x,y):
        a+=u;b+=v
        if a<b:return False
    return a==b

def orbit_size(x):
    v=factorial(len(x))
    for c in Counter(x).values():v//=factorial(c)
    return v

def certificate(h):
    masses={x:orbit_size(x)*c for x,c in h.items()}
    used=Counter();negative=0
    for x,c in masses.items():
        if c>=0:continue
        assert x[1]==x[2] and x[1]>=4,(x,c)
        z=list(x);z[1]+=1;z[2]-=1;y=tuple(sorted(z,reverse=True))
        assert dominates(y,x) and masses.get(y,0)>0,(x,y)
        used[y]+=-c;negative+=1
    for y,c in used.items():assert c<=masses[y],(y,c,masses[y])
    assert sum(masses.values())>0
    print('PASS monomials',sum(orbit_size(x) for x in h),'orbits',len(h),'neg',negative,'majorizers',len(used),'leftover',sum(masses.values()),flush=True)
    return negative

# A second literal enumeration for the four-category comparison, independent of
# the sorted-partition split method. Reproduces the earlier Agent12 table exactly.
@lru_cache(None)
def comps(t,n=4):
    if n==1:return ((t,),)
    return tuple((i,)+u for i in range(t+1) for u in comps(t-i,n-1))
def norm2(v):return sum(sorted(v,reverse=True)[:2])
@lru_cache(None)
def polys(t):
    a,b,d=Counter(),Counter(),Counter()
    for x in comps(t):
        c=factorial(t)
        for u in x:c//=factorial(u)
        base=norm2((2,)+x)
        if norm2((1,)+x)-base==-1:d[x]+=c
        for i in range(4):
            z=x[:i]+(x[i]+1,)+x[i+1:]
            inc=norm2((1,)+z)-base
            if inc==1:a[z]+=c
            elif inc==-1:b[z]+=c
            else:assert inc==0
    return a,b,d
def mul(f,g):
    h=Counter()
    for x,c in f.items():
        for y,d in g.items():h[tuple(i+j for i,j in zip(x,y))]+=c*d
    return h
def literal_det(t,j):
    p=polys(t);q=polys(t+1)
    h=mul(q[0],p[j]);h.subtract(mul(p[0],q[j]));return {x:c for x,c in h.items() if c}

def run(lines):
    num=negative=monomials=orbits=0;h=None;seen=set()
    for line in lines:
        s=line.split()
        if not s:continue
        if s[0]=='BEGIN':
            assert h is None
            n,t,j=map(int,s[1:]);h={};deg=2*t+4-j
            assert (n,t,j) not in seen;seen.add((n,t,j))
            print('n',n,'t',t,'AB' if j==1 else 'AD',flush=True)
        elif s[0]=='END':
            assert h is not None
            k,neg,mass=map(int,s[1:]);assert len(h)==k and sum(c<0 for c in h.values())==neg
            assert sum(orbit_size(x)*c for x,c in h.items())==mass
            if n==4:
                L=literal_det(t,j)
                assert {y:c for x,c in h.items() for y in set(permutations(x))}==L
                if t==7 and j==1:
                    assert len(L)==1092 and k==66 and neg==2
                    assert [h[x] for x in ((8,4,4,1),(9,4,4,0),(8,5,4,0),(9,5,3,0))]==[-13440,-5250,10682,11410]
            negative+=certificate(h);monomials+=sum(orbit_size(x) for x in h);orbits+=len(h);num+=1;h=None
        else:
            assert h is not None
            x=tuple(map(int,s[:-1]));c=int(s[-1]);assert len(x)==n and sum(x)==deg and x==tuple(sorted(x,reverse=True)) and min(x)>=0 and c!=0 and x not in h
            h[x]=c
    assert h is None
    assert seen=={(n,t,j) for n,hi in ((4,8),(5,12),(6,18)) for t in range(7,hi+1) for j in (1,2)}
    print('PASS all',num,'determinants;',negative,'negative orbits;',orbits,'nonzero orbits;',monomials,'represented monomials')

if __name__=='__main__':run(open(sys.argv[1]) if len(sys.argv)>1 else sys.stdin)
