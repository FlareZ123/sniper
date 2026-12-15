#!/usr/bin/env python3
"""Exact independent pair-extension diagnostic (not a proof of the rank bound)."""
from collections import Counter
from itertools import combinations, combinations_with_replacement
import random, sys

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def neg(a): return tuple(-x for x in a)
def key(a): return min(a,neg(a))
def loss(A): return len(A)*(len(A)-1)//2-len({key(sub(a,b)) for a,b in combinations(A,2)})
def sums(A): return Counter(add(a,b) for a,b in combinations_with_replacement(A,2))
def stats(A,S):
    p=sum(add(a,b)==S for a,b in combinations(A,2))
    d=sum(add(a,a)==S for a in A)
    assert d<=1
    return p,d

def regular(A,v):
    S=add(A[0],A[v]); p,d=stats(A,S); L=loss(A)
    B=[a+(0,) for a in A]; u=(0,)*len(S)+(1,); w=S+(-1,)
    B += [u,w]
    assert len(set(B))==len(B)
    assert loss(B)-L==2*p+d
    old=Counter({s+(0,):c for s,c in sums(A).items()})
    new=sums(B)
    for k,c in new.items():
        if c>1: assert c==old[k]+(k==S+(0,))
    return B

def midpoint(A,v):
    S=add(A[0],A[v]); p,d=stats(A,S); assert d==0
    assert any(z%2 for z in S)
    B=[add(a,a) for a in A]+[S]
    assert len(set(B))==len(B)
    assert loss(B)-loss(A)==p
    return B

def overlap(A,v,s):
    t=sub(add(A[0],A[v]),A[s])
    if t in A: return None
    return A+[t]

def check(A,counts,v_exception,kind,q,pre_loss=None,pre_rank=None):
    r=q-1; assert sum(counts.values())==r
    L=loss(A); base=sum(n*(n+1) for n in counts.values())
    if kind=='loop':
        assert L==base+1+counts[v_exception]
    else:
        assert L<=base+2*r+1
        if len(counts)==1: assert L<=base+3
    if q>=4 and L>q*q-q+3:
        assert kind=='loop' and counts[v_exception]==r and L==q*q
    return L

def random_case(q,rng):
    base=rng.randint(2,5)
    A=[tuple(int(i==j) for j in range(base)) for i in range(base)]
    a=rng.randrange(q); kind=rng.choice(['loop','overlap']) if a else 'loop'
    counts=Counter(); labels=[]
    for i in range(q-1):
        if i==a: break
        v=rng.randrange(1,len(A)); labels.append(v); counts[v]+=1
        A=regular(A,v)
    before=len(A)
    v=rng.randrange(1,len(A)); L=loss(A)
    if kind=='loop':
        A=midpoint(A,v)
    else:
        s=rng.randrange(base,len(A))
        if s==v: return None
        B=overlap(A,v,s)
        if B is None: return None
        assert loss(B)-L<=2*a+1
        if len(counts)==1: assert loss(B)-L<=3
        A=B
    for i in range(a,q-1):
        w=rng.randrange(1,len(A)); counts[w]+=1
        A=regular(A,w)
    return check(A,counts,v,kind,q)

def exhaustive(q,base=3):
    A=[tuple(int(i==j) for j in range(base)) for i in range(base)]
    hits=Counter(); total=0
    def rec(A,counts,exception,kind,steps):
        nonlocal total
        if steps==q:
            if exception is not None:
                L=check(A,counts,exception,kind,q); hits[kind,L]+=1; total+=1
            return
        if sum(counts.values())<q-1:
            for v in range(1,len(A)):
                B=regular(A,v); c=counts.copy(); c[v]+=1
                rec(B,c,exception,kind,steps+1)
        if exception is None:
            for v in range(1,len(A)):
                rec(midpoint(A,v),counts,v,'loop',steps+1)
                for s in range(base,len(A)):
                    if v==s: continue
                    B=overlap(A,v,s)
                    if B is None: continue
                    a=sum(counts.values()); delta=loss(B)-loss(A)
                    assert delta<=2*a+1
                    if len(counts)==1: assert delta<=3
                    rec(B,counts,v,'overlap',steps+1)
    rec(A,Counter(),None,None,0)
    assert total
    print('exhaustive',q,total,sorted(hits.items()),flush=True)


def witness(q):
    # q symmetric pairs and one private extra; add w+e1+e2.
    d=q+1; E=[tuple(int(i==j) for j in range(d)) for i in range(d)]
    A=[e for i in range(q) for e in (E[i],neg(E[i]))]+[E[-1]]
    B=A+[add(add(E[-1],E[0]),E[1])]
    assert loss(A)==q*(q-1)
    assert loss(B)==q*(q-1)+3
    # independent AP adds one loss and uses three points.
    C=[a+(0,0) for a in B]+[(0,)*d+(1,i) for i in (-1,0,1)]
    assert loss(C)==loss(B)+1

if __name__=='__main__':
    for q in range(1,5): exhaustive(q)
    rng=random.Random(10120261215); counts=Counter()
    N=int(sys.argv[1]) if len(sys.argv)>1 else 600
    for q in range(4,13):
        witness(q)
        for _ in range(N):
            v=random_case(q,rng)
            if v is not None: counts[q]+=1
    print('seeded exact networks',dict(counts),'witnesses q=4..12 PASS')
