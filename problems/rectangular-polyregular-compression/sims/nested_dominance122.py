#!/usr/bin/env python3
"""Exact regression checks for recursively typed population moment shifts.

All coefficients are integers. In a common shift by L, an entry from V to U
is stored with its unique power L**(weight(V)-weight(U)) suppressed.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import comb
from random import Random
from fractions import Fraction

# Schema = (number of scalar slots, tuple(child schemas)).
# Monomial = (scalar exponents, tuple(sorted tuples of child monomials)).
@lru_cache(None)
def unit(s):
    return ((0,)*s[0], ((),)*len(s[1]))

@lru_cache(None)
def weight(m):
    return sum(m[0])+sum(1+weight(x) for g in m[1] for x in g)

def mul(a,b):
    return (tuple(x+y for x,y in zip(a[0],b[0])),
            tuple(tuple(sorted(x+y)) for x,y in zip(a[1],b[1])))

def scalar(s,j,n=1):
    return (tuple(n if i==j else 0 for i in range(s[0])),unit(s)[1])

def moment(s,g,child):
    return (unit(s)[0],tuple((child,) if i==g else () for i in range(len(s[1]))))

def pmul(p,q):
    r=defaultdict(int)
    for a,c in p.items():
        for b,d in q.items():
            r[mul(a,b)]+=c*d
    return {m:c for m,c in r.items() if c}

@lru_cache(None)
def shift(s,m):
    """Monomial shift, positive integer multipliers of the forced L-power."""
    ans={unit(s):1}
    for j,e in enumerate(m[0]):
        ans=pmul(ans,{scalar(s,j,k):comb(e,k) for k in range(e+1)})
    for g,ms in enumerate(m[1]):
        cs=s[1][g]
        for child in ms:
            part=defaultdict(int)
            for v,c in shift(cs,child).items():
                part[moment(s,g,v)]+=c
                if v==unit(cs):
                    # Sum of 1 = L+z; q_1 denotes the increment z.
                    part[unit(s)]+=c
            ans=pmul(ans,part)
    return ans

@lru_cache(None)
def leq(a,b):
    if any(x>y for x,y in zip(a[0],b[0])):
        return False
    for left,right in zip(a[1],b[1]):
        # Independent injective matching of factors (not a shift-based test).
        if len(left)>len(right): return False
        cand=[tuple(j for j,y in enumerate(right) if leq(x,y)) for x in left]
        cand.sort(key=len)
        def dfs(i,used):
            return i==len(cand) or any(not (used>>j)&1 and dfs(i+1,used|(1<<j)) for j in cand[i])
        if not dfs(0,0): return False
    return True

@lru_cache(None)
def all_monos(s,W):
    if W<0: return ()
    opts=[(tuple(es),sum(es)) for es in product(range(W+1),repeat=s[0]) if sum(es)<=W]
    groups=[]
    for cs in s[1]:
        items=sorted(all_monos(cs,W-1))
        def rec(start,left,acc):
            yield tuple(acc),W-left
            for i in range(start,len(items)):
                c=1+weight(items[i])
                if c<=left: yield from rec(i,left-c,acc+[items[i]])
        groups.append(tuple(rec(0,W,[])))
    ans=[]
    for (e,w),*gs in product(opts,*groups):
        if w+sum(v for _,v in gs)<=W: ans.append((e,tuple(g for g,_ in gs)))
    return tuple(sorted(ans))

# Tree is (scalar increments, tuple(tuple(children))).  All children present.
# With shifted=True, the zero moment is |children|-L rather than |children|.
@lru_cache(None)
def ev(s,m,tree,L,shifted):
    es,gs=m
    vals,kids=tree
    z=1
    for x,e in zip(vals,es): z*= (x if shifted else x+L)**e
    for g,ms in enumerate(gs):
        for t in ms:
            if t==unit(s[1][g]): z*=len(kids[g])-(L if shifted else 0)
            else: z*=sum(ev(s[1][g],t,k,L,shifted) for k in kids[g])
    return z

def random_tree(s,L,rng):
    return (tuple(rng.randrange(4) for _ in range(s[0])),
            tuple(tuple(random_tree(cs,L,rng) for _ in range(L+rng.randrange(3))) for cs in s[1]))

# Exact symbolic evaluation on a fixed sparse grid, with independent variables
# for each scalar slot and population increment. A polynomial is a mapping
# from a sorted tuple of variable IDs (with repetition) to integer coefficients.
def flat_mul(p,q):
    r=defaultdict(int)
    for a,c in p.items():
        for b,d in q.items(): r[tuple(sorted(a+b))]+=c*d
    return {k:v for k,v in r.items() if v}

@lru_cache(None)
def sparse_exp(s,m,n,path=()):
    flat=[]
    for i,e in enumerate(m[0]): flat += [(path,0,i)]*e
    p={tuple(sorted(flat)):1}
    for g,ms in enumerate(m[1]):
        cs=s[1][g]
        for child in ms:
            if child==unit(cs):
                part={((path,1,g),):1}
            else:
                part=defaultdict(int)
                for i in range(n):
                    for v,c in sparse_exp(cs,child,n,path+((g,i),)).items(): part[v]+=c
            p=flat_mul(p,part)
    return p

def modular_rank(polys,prime=1000000007):
    pivots={}
    for p in polys:
        p={k:v%prime for k,v in p.items() if v%prime}
        while p:
            k=min(p)
            if k not in pivots:
                inv=pow(p[k],-1,prime)
                pivots[k]={x:y*inv%prime for x,y in p.items()}
                break
            c=p[k]
            for x,y in pivots[k].items():
                v=(p.get(x,0)-c*y)%prime
                if v:p[x]=v
                else:p.pop(x,None)
    return len(pivots)

def test():
    rng=Random(12220261214)
    A=(1,()); B=(2,()); C=(0,(A,)); D=(1,(A,B)); E=(0,(C,)); F=(1,(C,B)); G=(1,(E,)); H=(0,(D,C))
    schemas=[(A,7),(B,5),(C,6),(D,4),(E,6),(F,4),(G,5),(H,4)]
    np=ne=nr=0
    for s,W in schemas:
        ms=all_monos(s,W)
        assert len(set(ms))==len(ms)
        for v in ms:
            sh=shift(s,v)
            assert all(c>0 for c in sh.values()) and sh[v]==1
            for u in ms:
                expected=leq(u,v)
                assert (u in sh)==expected,(s,u,v)
                if expected:
                    assert weight(u)<=weight(v)
                    assert (weight(u)==weight(v))==(u==v)
                np+=1
        for _ in range(8):
            L=rng.randrange(1,4); tr=random_tree(s,L,rng)
            for v in ms:
                lhs=ev(s,v,tr,L,False)
                rhs=sum(c*L**(weight(v)-weight(u))*ev(s,u,tr,L,True) for u,c in shift(s,v).items())
                assert lhs==rhs,(s,v,L,lhs,rhs)
                ne+=1
        # All shifted moment coordinates, including population increments, are
        # independent on a sufficiently large sparse grid. Check finite basis.
        reduced=tuple(v for v in ms if weight(v)<=min(W,4))
        polys=[sparse_exp(s,v,4) for v in reduced]
        rank=modular_rank(polys)
        assert rank==len(reduced),(s,rank,len(reduced))
        nr+=rank
        print('schema',s,'weight',W,'monomials',len(ms),'rank',rank)
    print('dominance pairs',np,'exact tree shift evaluations',ne,'independent sparse basis vectors',nr,'PASS')

if __name__=='__main__': test()
