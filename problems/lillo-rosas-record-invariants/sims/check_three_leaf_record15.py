#!/usr/bin/env python3
"""Independent exact checks of the all-order three-leaf reconstruction theorem."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from math import factorial, lcm
import argparse

def shapes(n):
    yield ("path", n)
    for s in range(1,n):
        for a in range(1,(n-s)//2+1):
            yield ("spider",s,a,n-s-a)
        for a in range(1,(n-s)//3+1):
            for b in range(a,(n-s-a)//2+1):
                yield ("spider",s,a,b,n-s-a-b)
        for q in range(1,n-s-2):
            for a in range(1,n-s-q-1):
                rest=n-s-q-a
                for b in range(1,rest//2+1):
                    yield ("fork",s,a,q,b,rest-b)

def tree_from_shape(sh):
    def stem(s, children=()):
        for _ in range(s-1):
            children=(tuple(sorted(children)),)
        return tuple(sorted(children))
    if sh[0]=="path": return stem(sh[1])
    if sh[0]=="spider": return stem(sh[1],tuple(stem(a) for a in sh[2:]))
    _,s,a,q,b,c=sh
    return stem(s,(stem(a),stem(q,(stem(b),stem(c)))))

@lru_cache(None)
def size(t): return 1+sum(map(size,t))

def statistics(t,den):
    hist=[0]*(size(t)+1)
    def visit(t,d):
        hist[size(t)]+=1
        return den//d+sum(visit(c,d+1) for c in t)
    return tuple(hist),visit(t,1)

def classify_collision(x,y):
    # Check the classification independently of the exact mean comparison.
    if x[0]==y[0]=="fork":
        _,s,a,q,b,c=x
        _,S,A,Q,B,C=y
        assert (s,b,c)==(S,B,C)
        assert a>b+c and A>b+c
        assert A==b+c+q and Q==a-b-c
        return "swap"
    if x[0]=="spider": x,y=y,x
    assert x[0]=="fork" and y[0]=="spider"
    _,s,a,q,b,c=x
    assert a==b+c
    assert y==("spider",s,*sorted((a+q,b,c)))
    return "hidden"

def profile_census(bound):
    den=lcm(*range(1,bound+1)); total=0; collisions=Counter()
    for n in range(1,bound+1):
        # The cache is useful within an order but avoid retaining all prior trees.
        size.cache_clear()
        seen={}
        for sh in shapes(n):
            t=tree_from_shape(sh)
            assert size(t)==n
            p,m=statistics(t,den)
            total+=1
            if p in seen:
                other,oldmean,already=seen[p]
                assert not already and sh!=other
                collisions[classify_collision(other,sh)]+=1
                assert oldmean!=m, (n,other,sh)
                seen[p]=(other,oldmean,True)
            else:
                seen[p]=(sh,m,False)
    print("three-leaf profile/mean census:",total,"types;",dict(collisions),"ambiguous profiles; all separated")

@lru_cache(None)
def rooted_trees(n):
    if n==1: return ((),)
    pool=sorted((k,t) for k in range(1,n) for t in rooted_trees(k))
    def forests(rem,i):
        if rem==0:
            yield ()
        else:
            for j in range(i,len(pool)):
                k,t=pool[j]
                if k>rem: break
                for rest in forests(rem-k,j):
                    yield (t,)+rest
    return tuple(tuple(sorted(cs)) for cs in forests(n-1,0))

@lru_cache(None)
def prunes(t):
    out=[(size(t),None)]
    for i,c in enumerate(t):
        for k,r in prunes(c):
            children=t[:i]+t[i+1:]+(() if r is None else (r,))
            out.append((k,tuple(sorted(children))))
    return tuple(out)

@lru_cache(None)
def records(t):
    if t is None: return {():1}
    n=size(t); out=Counter()
    for k,r in prunes(t):
        f=factorial(n-1)//factorial(n-k)
        for part,count in records(r).items():
            out[tuple(sorted(part+(k,)))]+=f*count
    assert sum(out.values())==factorial(n)
    return dict(out)

def recover(n,counts):
    p=lambda part:Fraction(counts.get(tuple(sorted(part)),0),factorial(n))
    out=[0]*(n+1);out[n]=1
    for k in range(1,(n+1)//2):
        c=p((k,n-k))
        val=c*n*k*(n-k)
        candidates=[]
        for large in (0,1):
            small=(val-(n-k)*large)/k
            if small.denominator==1 and int(k==1)<=small<=(n-1)//k:
                candidates.append((int(small),large))
        if len(candidates)>1:
            assert n%k==0
            positive=p((k,)*(n//k))>0
            candidates=[(a,b) for a,b in candidates if (a>0)==positive]
        assert len(candidates)==1,(n,k,candidates)
        out[k],out[n-k]=candidates[0]
    if n%2==0:
        k=n//2
        val=p((k,k))*n*k
        assert val.denominator==1
        out[k]=int(val)
    return tuple(out)

def independent_pruning(bound):
    den=lcm(*range(1,bound+1)); total=0
    for n in range(1,bound+1):
        for t in rooted_trees(n):
            p,m=statistics(t,den); r=records(t)
            assert recover(n,r)==p
            assert Fraction(sum(len(part)*count for part,count in r.items()),factorial(n))==Fraction(m,den)
            total+=1
    print("literal maximum-pruning formula:",total,"rooted trees; recovered every fringe profile and mean")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--max-order",type=int,default=42)
    parser.add_argument("--prune-order",type=int,default=10)
    args=parser.parse_args()
    profile_census(args.max_order)
    independent_pruning(args.prune_order)
