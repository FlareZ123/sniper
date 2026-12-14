#!/usr/bin/env python3
"""Exact certificates for four-frequency Laurent support with shortest return 3.

Python 3.9+, standard library only. Run with no arguments to construct and
verify the 29 integer Nullstellensatz identities. --output saves identities.
The algorithm is only a certificate finder: correctness is certified by
multiplying the returned polynomials, never by trusting a Groebner claim.
"""
import argparse
from collections import defaultdict, Counter
from fractions import Fraction
from itertools import combinations
from math import gcd, lcm
import json
from pathlib import Path

ZERO = (0, 0, 0, 0)
ONE = {ZERO: 1}

def rows(n, d=4):
    if d == 1:
        yield (n,)
        return
    for i in range(n+1):
        for r in rows(n-i,d-1):
            yield (i,)+r

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def det3(a,b,c):
    return (a[0]*(b[1]*c[2]-b[2]*c[1])
            - a[1]*(b[0]*c[2]-b[2]*c[0])
            + a[2]*(b[0]*c[1]-b[1]*c[0]))

def cross3(u,v,w):
    return tuple((-1)**i*det3(*[r[:i]+r[i+1:] for r in (u,v,w)]) for i in range(4))

def canon(S):
    g=gcd(*S)
    if (g==0 or len(set(S))!=4 or 0 in S or min(S)>=0 or max(S)<=0
            or any(-s in S for s in S)):
        return None
    S=tuple(sorted(s//g for s in S))
    return min(S,tuple(-s for s in S[::-1]))

def cases():
    """All rank-three exceptional supports, without a frequency cutoff."""
    r3=[r for r in rows(3) if max(r)<3]
    r4=list(rows(4))
    out=set()
    for u,v in combinations(r3,2):
        for w in r3+r4:
            S=canon(cross3(u,v,w))
            if S is not None:
                out.add(S)
    return sorted(out)

def add(p,q,c=1):
    r=p.copy()
    for t,v in q.items():
        r[t]=r.get(t,0)+c*v
        if not r[t]:del r[t]
    return r

def shift(p,t,c=1):
    return {tuple(x+y for x,y in zip(s,t)):c*v for s,v in p.items() if c*v}

def mul(p,q):
    r=defaultdict(int)
    for s,x in p.items():
        for t,y in q.items():
            r[tuple(i+j for i,j in zip(s,t))]+=x*y
    return {t:v for t,v in r.items() if v}

def means(S,N):
    """w_1=-V, w_(j+1)=-delta(w_j)-sum_{a+b=j}w_a w_b."""
    e=[tuple(int(i==j) for i in range(4)) for j in range(4)]
    W=[{},dict.fromkeys(e,-1)]; H=[{},{}]
    for j in range(1,N):
        p={t:-dot(S,t)*v for t,v in W[j].items() if dot(S,t)}
        for a in range(1,j//2+1):
            b=j-a
            p=add(p,mul(W[a],W[b]),-1 if a==b else -2)
        W.append(p); H.append({t:v for t,v in p.items() if dot(S,t)==0})
    return H

def inputs(S,N):
    # Fourth Fourier coefficient normalized to 1; fourth polynomial variable
    # now denotes (abc)^(-1). Strip monomial and positive integer content.
    F=[{(1,1,1,1):1,ZERO:-1}]
    for h in means(S,N):
        if not h:continue
        assert len({t[:3] for t in h})==len(h)  # S[3]!=0, frequency zero
        m=tuple(min(t[i] for t in h) for i in range(3))
        d=gcd(*h.values())
        F.append({tuple(t[i]-m[i] for i in range(3))+(0,):v//d for t,v in h.items()})
    return F

def key(t):return (sum(t),tuple(-x for x in t[::-1]))

def lead(p):return max(p,key=key)

def diff(t,s):return tuple(x-y for x,y in zip(t,s))

def divides(t,s):return all(x<=y for x,y in zip(t,s))

def find_certificate(F):
    """Tracked Buchberger reduction over Q; every vector is a representation."""
    n=len(F); G=[]; R=[]; L=[]; pairs=[]
    def enter(p,r):
        q={}
        while p:
            t=lead(p)
            i=next((i for i,s in enumerate(L) if divides(s,t)),None)
            if i is None:
                q[t]=p.pop(t)
            else:
                v=p[t];d=diff(t,L[i]);p=add(p,shift(G[i],d),-v)
                r=[add(x,shift(y,d),-v) for x,y in zip(r,R[i])]
        p=q
        if not p:return None
        t=lead(p); c=Fraction(1,p[t]);p=shift(p,ZERO,c);r=[shift(x,ZERO,c) for x in r]
        if p==ONE:return r
        j=len(G)
        for i,s in enumerate(L):
            l=tuple(max(x,y) for x,y in zip(s,t))
            if sum(l)<sum(s)+sum(t):pairs.append((sum(l),i,j,l))
        G.append(p);R.append(r);L.append(t)
        return None
    for i,f in enumerate(F):
        v=[ONE.copy() if j==i else {} for j in range(n)]
        r=enter(f.copy(),v)
        if r is not None:return r
    while pairs:
        pair=min(pairs);pairs.remove(pair);_,i,j,l=pair
        a=diff(l,L[i]);b=diff(l,L[j])
        p=add(shift(G[i],a),shift(G[j],b),-1)
        r=[add(shift(x,a),shift(y,b),-1) for x,y in zip(R[i],R[j])]
        v=enter(p,r)
        if v is not None:return v
    return None

def check(F,C,D):
    """Integer identity verification, independent of certificate search."""
    if D<=0 or len(F)!=len(C):return False
    p={}
    for f,c in zip(F,C):
        if any(not isinstance(v,int) or any(t<0 for t in k) for k,v in c.items()):return False
        p=add(p,mul(f,c))
    return p=={ZERO:D}

def generate(S):
    for N in (5,7,9,11):
        F=inputs(S,N); c=find_certificate(F)
        if c is None:continue
        D=lcm(*(Fraction(v).denominator for p in c for v in p.values()))
        C=[{k:int(v*D) for k,v in p.items()} for p in c]
        assert check(F,C,D),S
        return dict(S=list(S),N=N,den=D,multipliers=[[[*k,v] for k,v in sorted(p.items())] for p in C])
    raise RuntimeError(f'No certificate by H_11: {S}')

def verify(data):
    assert [tuple(x['S']) for x in data]==cases()
    for x in data:
        assert x['N'] in (5,7,9,11)
        C=[{tuple(t[:4]):t[4] for t in p} for p in x['multipliers']]
        assert all(len(p)==len(c) for p,c in zip(x['multipliers'],C))
        assert check(inputs(x['S'],x['N']),C,x['den']),x['S']
    return Counter(x['N'] for x in data)

def main():
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path);p.add_argument('--verify',type=Path)
    a=p.parse_args(); S=cases(); assert len(S)==29
    data=json.loads(a.verify.read_text()) if a.verify else [generate(s) for s in S]
    count=verify(data)
    print('All',len(data),'integer identities verified. Cutoffs:',dict(sorted(count.items())))
    if a.output:a.output.write_text(json.dumps(data,separators=(',',':'))+'\n')

if __name__=='__main__':main()
