#!/usr/bin/env python3
"""Exact normalized principal-kernel families of support five and six, d=5."""
from itertools import combinations, permutations, product
from fractions import Fraction
from functools import lru_cache
import sys

def parts(n):
    if n==0:
        yield ()
        return
    for a in parts(n-1):
        for b in range(max(a,default=-1)+2):
            yield a+(b,)

def support6():
    # A full-supported kernel means every nonempty proper class has 2..4 labels.
    # Up to taking complements the class indicator is a two-set or a three-set containing 0.
    S=[tuple(int(i in a) for i in range(6)) for a in combinations(range(6),2)]
    S += [tuple(int(i in a) for i in range(6)) for a in combinations(range(6),3) if 0 in a]
    vs=set()
    for rows in combinations(S,4):
        m=[[Fraction(x) for x in r[1:]]+[-Fraction(r[0])] for r in [(1,)*6]+list(rows)]
        ok=True
        for k in range(5):
            a=next((i for i in range(k,5) if m[i][k]),None)
            if a is None:
                ok=False
                break
            m[k],m[a]=m[a],m[k]
            d=m[k][k];m[k]=[x/d for x in m[k]]
            for i in range(5):
                if i!=k and m[i][k]:
                    z=m[i][k];m[i]=[x-z*y for x,y in zip(m[i],m[k])]
        if ok:
            v=(Fraction(1),)+tuple(r[-1] for r in m)
            if all(x.denominator==1 and x for x in v):
                vs.add(tuple(int(x) for x in v))
    assert len(vs)==255
    return sorted(vs)

def support5():
    vs=set()
    for z in range(1,6):
        S=[i for i in range(6) if i!=z]
        for center,iso in permutations(S,2):
            if iso==0:
                continue
            v=tuple(0 if i==z else 1 if i==center else 2 if i==iso else -1 for i in range(6))
            vs.add(tuple(v[0]*i for i in v))
    assert len(vs)==80
    return sorted(vs)

def canon(seq):
    m={}
    return tuple(m.setdefault(i,len(m)) for i in seq)

def refine(p,q):
    return all(p[i]!=p[j] or q[i]==q[j] for i in range(5) for j in range(5))

def typeoptions(v,sigma):
    good={}
    for f in parts(6):
        if max(f)==0:
            continue
        if any(sum(v[i] for i in range(6) if f[i]==k) for k in set(f)):
            continue
        p=canon(f[1:])
        if max(p)==0:
            continue
        for a in (0,1):
            x,y=(2,3) if a else (1,2)
            if sorted([f[0],f[sigma+1]])!=sorted([f[x],f[y]]):
                continue
            if a and p[sigma] not in (p[1],p[2]):
                continue
            if a and p[0]!=p[1] and p[2]!=p[sigma]:
                continue
            good.setdefault(p,set()).add(a)
    return tuple((p,tuple(sorted(aa))) for p,aa in sorted(good.items()))

def rowmasks(p):
    return tuple(sum(1<<i for i in range(5) if p[i]==k) for k in set(p))

@lru_cache(None)
def rankrows(ms):
    m=[[int(x>>i&1) for i in range(5)] for x in ms];r=0
    for j in range(5):
        k=next((k for k in range(r,len(m)) if m[k][j]),None)
        if k is None:
            continue
        m[r],m[k]=m[k],m[r];d=m[r][j]
        for i in range(r+1,len(m)):
            if m[i][j]:
                m[i]=[a*d-b*m[i][j] for a,b in zip(m[i],m[r])]
        r+=1
    return r

def families(v,sigma):
    good=typeoptions(v,sigma)
    for roles in product(*[[-1]+list(aa) for p,aa in good]):
        f=tuple((p,a) for (p,aa),a in zip(good,roles) if a!=-1)
        if len(f)<2 or all(a for p,a in f):
            continue
        if any(all(refine(q,p) for q,b in f) for p,a in f):
            continue
        if rankrows(tuple(sorted(set(x for p,a in f for x in rowmasks(p)))))!=5:
            continue
        yield f

if __name__=="__main__":
    support=int(sys.argv[1])
    vs={5:support5,6:support6}[support]()
    fs=[(v,s,f) for v in vs for s in (0,1) for f in families(v,s)]
    fs.sort(key=lambda c:(len(c[2]),c))
    assert len(fs)=={5:13617,6:14742}[support]
    assert max(len(f) for v,s,f in fs)<={5:10,6:11}[support]
    print(len(fs))
    for v,s,f in fs:
        print(s,len(f),*v[1:])
        for p,a in f:
            print(*p,a)
