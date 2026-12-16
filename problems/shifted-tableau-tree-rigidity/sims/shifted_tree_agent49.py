#!/usr/bin/env python3
"""Finite diagnostics of shifted path-tree reconstruction (standard library)."""
from fractions import Fraction
from math import factorial
from functools import lru_cache


def parts(s):
    return [i+1 for i in range(s.bit_length()) if s>>i&1]


def down(s):
    if s&1:
        yield s^1
    q=s & ~(s<<1) & ~1
    while q:
        b=q&-q;q-=b
        yield s^b^(b>>1)


def up(s,cap=None):
    if not s&1 and (cap is None or cap>0):
        yield s|1
    q=s & ~(s>>1)
    while q:
        b=q&-q;q-=b
        if cap is None or b.bit_length()<cap:
            yield s^b^(b<<1)


@lru_cache(None)
def g(s):
    if not s:return 1
    return sum(g(q) for q in down(s))


def hook(s):
    p=parts(s)
    f=Fraction(factorial(sum(p)))
    for i,a in enumerate(p):
        f/=factorial(a)
        for b in p[:i]:f*=Fraction(a-b,a+b)
    assert f.denominator==1
    return f.numerator


def distance(s):
    w=s.bit_length()
    return w*(w+1)//2-sum(parts(s))


def ratio(s,N):
    r=Fraction(1)
    for p in parts(s):r*=Fraction(N+p,N-p)
    return r


def finite_staircase(w):
    full=(1<<w)-1
    d={full:1}
    for s in range(full-1,-1,-1):
        d[s]=sum(d[t] for t in up(s,w))
    seen={}
    for s,f in d.items():
        assert f==g(full^s)==hook(full^s)
        if s.bit_length()!=w:continue
        ds=distance(s)
        cs=list(up(s))
        assert sum(distance(t)==ds+w for t in cs)==1
        assert all(distance(t)==ds-1 or distance(t)==ds+w for t in cs)
        lower=s^(1<<(w-1))
        sig=(w,ds)
        for N in range(w,2*w-1):
            mu=((1<<(N-1))-1)^lower
            mu2=mu|(1<<(N-1))
            M=sum(parts(mu))
            q=Fraction(hook(mu2)*factorial(M)*factorial(2*N-1),hook(mu)*factorial(M+N)*factorial(N-1))
            assert q==ratio(lower,N)
            sig+=(q,)
        assert sig not in seen,(s,seen.get(sig))
        seen[sig]=s
    return len(d),len(seen)


def census(max_rank=40,depth=12):
    levels=[[0]]
    for _ in range(max_rank+depth):
        levels.append(sorted({t for s in levels[-1] for t in up(s)}))
    last={s:(1,) for s in levels[-1]}
    residual=[]
    tested=0
    for n in range(len(levels)-2,-1,-1):
        d=min(depth,len(levels)-1-n)
        now={}
        for s in levels[n]:
            cs=[last[t] for t in up(s)]
            now[s]=(1,)+tuple(sum(v[i] for v in cs) for i in range(d))
        last=now
        if n<=max_rank:
            seen={};coll=[]
            for s,k in now.items():
                if k in seen:coll.append((parts(seen[k]),parts(s)))
                else:seen[k]=s
            tested+=len(now)
            if coll:residual.append((n,len(coll),coll[:3]))
    print('census finite diagnostic:',tested,'strict partitions up to rank',max_rank,'depth',depth,'collisions',residual)


if __name__=='__main__':
    total=unique=0
    for w in range(1,11):
        a,b=finite_staircase(w);total+=a;unique+=b
    print('staircase DP, hook, ratio, signatures PASS:',total,'bounded states;',unique,'exact-width signatures')
    census()
