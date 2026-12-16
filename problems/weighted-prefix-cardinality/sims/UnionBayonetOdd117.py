#!/usr/bin/env python3
"""Exact symbolic diagnostics; finite tests, not proofs."""
from collections import Counter
from fractions import Fraction as Q
from math import comb
import random

def expand(s):
    out=[0]*(len(s)+1)
    for i,c in enumerate(s):out[i]+=c;out[i+1]+=c
    return out

def select(s,W):
    out=[0]*len(s)
    for r in range(len(s)-1,-1,-1):
        c=min(s[r],W>>r);s[r]-=c;out[r]=c;W-=c<<r
    assert W==0,(W,s,out)
    return out

def greedy_profile(W):
    s=[1];stocks=[s[:]];leaves=[[]]
    for w in W[1:]:
        s=expand(s);leaves.append(select(s,w));stocks.append(s[:])
    return stocks,leaves

def mass(s,k):return Q(sum(c<<r for r,c in enumerate(s)),3**k)

def fixed(c,m,h,H=20,T=None):
    K=max(set(c)|set(m)|{h});assert H<K
    assert all(0<=v<=k for k,v in c.items()) and all(0<=v<=k for k,v in m.items())
    assert sum(m.values())+c.get(2,0)<=h
    W=[0]+[c.get(k,0)*(1<<(k-1))+2*m.get(k,0)+(k==h) for k in range(1,K+1)]
    stocks,leaves=greedy_profile(W)
    R=(2*H+2).bit_length()+2
    V=[v if r>R else 0 for r,v in enumerate(stocks[H])]
    U=[v if r<=R else 0 for r,v in enumerate(stocks[H])]
    u=max(r for r,v in enumerate(V) if v);d=H-u
    V[u]-=1
    if V[H]:V[H]=0
    if T is None:T=max(2*H+2,48*(1<<(H+1)))
    S=sum(x-x%2 for k,x in m.items() if k>H)
    small=S<=H
    out=[row[:] for row in leaves[:H+1]];pairs=0;late_count=0
    for k in range(H+1,K+1):
        cheap=2*m.get(k,0)+(k==h)
        V=expand(V)
        hi=select(V,c.get(k,0)*(1<<(k-1))) if k<=T else [0]*(k+1)
        if k>T:
            nr=c.get(k,0)*(1<<(d+1));pairs+=nr;late_count+=nr
            assert pairs<=comb(k-H,2)
            hi[k-d-2]=nr
        if small:
            assert cheap<=2*H+3 and cheap<(1<<(k-1))
            lo=select(leaves[k][:],cheap)
            assert all(not x or r<=R for r,x in enumerate(lo))
        else:
            assert h>H
            U=expand(U);lo=[0]*(k+1)
            for r in range(k+1):
                lo[r]=(cheap>>r)&1
                U[r]-=lo[r];assert U[r]>=0
            positive=[r for r,x in enumerate(U) if x]
            assert positive==list(range(positive[0],positive[-1]+1))
            assert U[1]>0
        out.append([a+b for a,b in zip(hi,lo)])
    s=[1]
    for k,row in enumerate(out[1:],1):
        s=expand(s);assert sum(v<<r for r,v in enumerate(row))==W[k]
        for r,v in enumerate(row):s[r]-=v;assert s[r]>=0
    return small,sum(sum(row) for row in out),1<<(d+1),late_count

def ud(C):
    C=set(C);U={v[len(u):] for u in C for v in C if u!=v and v.startswith(u)};seen=set()
    while U:
        if '' in U:return False
        todo=U-seen
        if not todo:return True
        seen|=todo;U=set()
        for r in todo:
            for w in C:
                if r.startswith(w):U.add(r[len(w):])
                if w.startswith(r):U.add(w[len(r):])
    return True

def literal(n=200):
    rng=random.Random(117);count=Counter();late=0
    for _ in range(n):
        h=rng.randint(2,70);C={'b'*h};V=[]
        for k in rng.sample(range(3,121),30):
            for _ in range(2):
                i=rng.randrange(k);x,y=rng.choice([('a','b'),('b','a')]);V.append(x*i+y+x*(k-1-i))
        rng.shuffle(V)
        for w in V[:50]:
            if ud(C|{w}):C.add(w)
        c=Counter();m=Counter()
        for w in C:
            a=w.count('a');b=w.count('b')
            if a:(c if b==1 else m)[a+b]+=1
        r=fixed(c,m,h,H=20,T=60)
        count[r[0]]+=1;late+=r[3]
    print('literal UD constructions',n,'small/large',count[True],count[False],'late pair leaves',late)

def synthetic(n=200):
    rng=random.Random(118);count=Counter();late=0
    for it in range(n):
        h=rng.randint(150,300);c=Counter();m=Counter()
        for k in rng.sample(range(25,301),20):c[k]=rng.randint(1,3)
        for k in rng.sample(range(25,301),20):m[k]=1 if it%2 else rng.randint(2,5)
        r=fixed(c,m,h,H=20,T=70);count[r[0]]+=1;late+=r[3]
    print('synthetic constructions',n,'small/large',count[True],count[False],'late pair leaves',late)

def complete_head(n=200):
    rng=random.Random(119)
    for _ in range(n):
        h=rng.randint(3,50);H=h+8;e=H+rng.randint(0,50)
        c={k:1 for k in range(2,e+1)};c[2]=2
        m={k:1 for k in range(3,h+1)}
        W=[0]+[c.get(k,0)*(1<<(k-1))+2*m.get(k,0)+(k==h) for k in range(1,H+1)]
        stocks,leaves=greedy_profile(W);s=stocks[H]
        assert mass(s,H)==Q(2,3)**H
        M=sum(s)
        for k in range(H+1,e+1):
            assert sum(v<<r for r,v in enumerate(s))==1<<(k-1)
            s=[0]+s
            assert sum(s)==M
        assert mass(s,e)==Q(2,3)**e
    print('complete-head forest extensions',n)

if __name__=='__main__':
    literal();synthetic();complete_head();print('PASS')
