#!/usr/bin/env python3
"""Exact diagnostics of the Director's ten-type short-cycle counterexample.
Analytic all-n theorem is in the companion manuscript; no brute-force claim for n=30.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement, product
from random import Random

CODES = list(combinations_with_replacement(range(4), 2))
ZIG = [0, 9, 1, 8, 2, 7, 3, 6, 4, 5]
WITNESS = [26,28,32,22,23,25,19,30,34,16,17,24,15,20,31,13,14,27,
           12,18,21,9,11,29,5,10,33,3,6,8,2,4,7,1]

def markers(w):
    return [i for i in range(1, len(w)-2)
            if max(w[i-1],w[i+2]) < min(w[i],w[i+1])]

def types(w, k, labels):
    m = set(markers(w)); out = {}
    for i in m:
        if all(i+3*h in m for h in range(k+1)):
            code = []
            for h in range(k):
                j = i+3*h; a = w[j-1:j+2]
                code.append(CODES.index(tuple(sum(y<x for y in a)
                                              for x in sorted(w[j+3:j+5]))))
            out[i] = labels[tuple(code)]
    return out

def zigzag(L):
    return [t for i in range((L+1)//2) for t in (i,L-1-i)][:L]

def graph(w, k, labels):
    ts=types(w,k,labels); L=len(labels); z=zigzag(L); p={t:i for i,t in enumerate(z)}
    e={}
    for i,t in ts.items():
        u=(t+1)%L; j=i+3*(p[u]-p[t]); a=min(i,j)-1; b=max(i,j)+3*k+2
        if ts.get(j)==u and w[a]>w[b]:
            assert abs(j-i) in (3,6)
            e[i]=j
    return e

def inv(w):
    return sum(x>y for i,x in enumerate(w) for y in w[i+1:])

def transform(w,e):
    u=list(w)
    for i,j in e.items():
        if w[j]>w[j+1]: u[i],u[i+1]=u[i+1],u[i]
    return u

def eval_local(w,k,labels):
    # This evaluates the explicit positive pattern expression by inversion-distance
    # partition and local-window coefficients (not by the global graph).
    W=3*k+10; val=0
    for a in range(len(w)):
        for b in range(a+1,len(w)):
            d=b-a; c=int(w[a]>w[b]);
            if d in (W-4,W-1):
                window=w[a:b+1]; j=1+(d-3*k-3)
                e=graph(window,k,labels)
                for i,l in e.items():
                    if (i,l) in {(1,j),(j,1)}:
                        c+=(1-2*int(window[i]>window[i+1]))*int(window[l]>window[l+1])
            assert 0<=c<=2
            val+=c
    return val

def realize(seq):
    g=[Fraction(0)]; a=[(Fraction(1),Fraction(2))]; seen=set([g[0],*a[0]])
    for t in seq:
        r,s=CODES[t]; v=[g[-1],*a[-1]]
        ng=min(seen)-1; seen.add(ng); vals=[]
        for h in range(4):
            lo=ng if h==0 else v[h-1]; hi=v[h] if h<3 else max(seen)+1
            for _ in range((r==h)+(s==h)):
                x=(lo+hi)/2
                while x in seen: x=(x+hi)/2
                seen.add(x); vals.append(x); lo=x
        g.append(ng); a.append(tuple(vals))
    g.append(min(seen)-1)
    w=[x for i,pair in enumerate(a) for x in (g[i],*pair)]+[g[-1]]
    rank={x:i+1 for i,x in enumerate(sorted(w))}; assert len(rank)==len(w)
    return [rank[x] for x in w]

def debruijn(k, a=10):
    # Standard Euler tour of the de Bruijn digraph, edges are length-k words.
    todo={v:list(reversed(range(a))) for v in product(range(a),repeat=k-1)}
    stack=[((0,)*(k-1),None)]; out=[]
    while stack:
        v,c=stack[-1]
        if todo[v]:
            x=todo[v].pop(); stack.append(((v+(x,))[1:],x) if k>1 else ((),x))
        else:
            stack.pop()
            if c is not None: out.append(c)
    seq=list(reversed(out)); return seq+seq[:k-1]

def main():
    labels={(i,):i for i in range(10)}
    assert realize(ZIG)==WITNESS and sorted(WITNESS)==list(range(1,35))
    m=markers(WITNESS); assert m==list(range(1,32,3)); e=graph(WITNESS,1,labels)
    cyc=[1,7,13,19,25,28,22,16,10,4]
    assert e==dict(zip(cyc,cyc[1:]+cyc[:1]))
    old=Counter(); new=Counter()
    for bits in product(range(2),repeat=len(m)):
        w=list(WITNESS)
        for i,b in zip(m,bits):
            if b: w[i],w[i+1]=w[i+1],w[i]
        assert markers(w)==m and graph(w,1,labels)==e
        old[inv(w)]+=1; f=inv(transform(w,e)); new[f]+=1
        assert eval_local(w,1,labels)==f
    C=min(old)
    # At q=1/2, clear denominators by 2^(C+11); the exact gap is 3.
    assert sum((new[t]-old[t])*2**(C+11-t) for t in set(old)|set(new))==3
    rng=Random(261205763)
    for _ in range(500):
        n=rng.randrange(1,81); w=list(range(n)); rng.shuffle(w)
        e=graph(w,1,labels)
        assert eval_local(w,1,labels)==inv(transform(w,e))
    for k in (2,3):
        seq=debruijn(k); L=10**k; assert len(seq)==L+k-1
        words=[tuple(seq[i:i+k]) for i in range(L)]; assert len(set(words))==L
        labels=dict(zip(words,zigzag(L))); w=realize(seq); e=graph(w,k,labels)
        assert len(w)==3*(L+k)+1 and len(e)==L
        i=1; visited=set()
        for _ in range(L): visited.add(i); i=e[i]
        assert i==1 and len(visited)==L
        # Literal expression comparison at k=2, with a nontrivial orientation.
        if k==2:
            for j in markers(w):
                if rng.randrange(2): w[j],w[j+1]=w[j+1],w[j]
            assert graph(w,k,labels)==e
            assert eval_local(w,k,labels)==inv(transform(w,e))
    print('PASS: 2048 complete witness-fiber orientations; exact scaled polynomial gap 3; 500 random permutations; 100- and 1000-cycle de Bruijn witnesses')

if __name__=='__main__': main()
