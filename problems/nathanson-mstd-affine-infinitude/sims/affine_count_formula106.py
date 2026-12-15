#!/usr/bin/env python3
"""Exact all-k Freiman-flat / rational-cone counting, no coordinate cutoff.
Reference implementation: deliberately exponential in fixed k. Uses only Python stdlib.
For practical k=9,10 use the symmetric-seed C++ specialization instead.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from functools import lru_cache
from math import gcd, lcm, isqrt, comb, factorial, prod
from collections import Counter
import argparse


def rref(rows, m):
    a = [list(map(Q, r)) for r in rows if any(r)]
    i = 0
    for j in range(m):
        p = next((p for p in range(i, len(a)) if a[p][j]), None)
        if p is None: continue
        a[i], a[p] = a[p], a[i]
        v = a[i][j]; a[i] = [x/v for x in a[i]]
        for p in range(len(a)):
            if p != i and a[p][j]:
                v = a[p][j]; a[p] = [x-v*y for x,y in zip(a[p],a[i])]
        i += 1
    return tuple(tuple(r) for r in a[:i])


def normal_form(v, rows):
    v = list(map(Q,v))
    for r in rows:
        p = next(i for i,x in enumerate(r) if x)
        z = v[p]; v = [x-z*y for x,y in zip(v,r)]
    return tuple(v)


def primitive(v):
    den = lcm(*(x.denominator for x in v)); a = [int(x*den) for x in v]
    g = gcd(*a)
    return tuple(x//g for x in a)


@lru_cache(None)
def rays(rows, m):
    # In gap coordinates, an extreme ray is a strictly positive null vector
    # on its support, where the restricted kernel has dimension exactly one.
    out = []
    for r in range(1, min(m,len(rows)+1)+1):
        for I in combinations(range(m),r):
            b = rref(tuple(tuple(row[j] for j in I) for row in rows),r)
            if len(b) != r-1: continue
            piv = [next(j for j,x in enumerate(row) if x) for row in b]
            free = next(j for j in range(r) if j not in piv)
            v = [Q(0)]*r; v[free] = Q(1)
            for p,row in zip(piv,b): v[p] = -row[free]
            if not all(x>0 for x in v): continue
            v = primitive(v); a = [0]*m
            for j,x in zip(I,v): a[j] = x
            out.append(tuple(a))
    return tuple(sorted(set(out)))


def full_positive(R,m):
    return all(any(v[j]>0 for v in R) for j in range(m))


def pair_data(k):
    m=k-1
    a=[tuple(int(j<i) for j in range(m)) for i in range(k)]
    s=tuple(tuple(x+y for x,y in zip(a[i],a[j])) for i in range(k) for j in range(i,k))
    d=tuple(tuple(x-y for x,y in zip(a[i],a[j])) for i in range(k) for j in range(k))
    h=set()
    for u,v in combinations(s,2):
        w=tuple(x-y for x,y in zip(u,v))
        if any(w):
            g=gcd(*w); w=tuple(x//g for x in w)
            if next(x for x in w if x)<0:w=tuple(-x for x in w)
            h.add(w)
    return s,d,tuple(sorted(h))


def feasible_flats(k,predicate=lambda s,d:s>d):
    m=k-1;s,d,H=pair_data(k)
    todo=[()];seen={()};flats=[]
    for rows in todo:
        R=rays(rows,m)
        if not full_positive(R,m):continue
        sig=len({normal_form(v,rows) for v in s}); delt=len({normal_form(v,rows) for v in d})
        flats.append((rows,predicate(sig,delt),R))
        for h in H:
            v=normal_form(h,rows)
            if not any(v):continue
            child=rref(rows+(v,),m)
            if child not in seen:seen.add(child);todo.append(child)
    return sorted(flats,key=lambda t:(-len(t[0]),t[0]))


def rank(R,m):return len(rref(R,m))


@lru_cache(None)
def pulling(R,m):
    """Maximal simplicial cones: global lexicographic pulling triangulation.
    Facets of a coordinate-section cone arise by setting a coordinate to 0.
    """
    if not R:return ((),)
    d=rank(R,m)
    if len(R)==d:return (R,)
    apex=R[0]; facets=set()
    for j in range(m):
        if apex[j]==0:continue
        F=tuple(v for v in R if v[j]==0)
        if F and rank(F,m)==d-1:facets.add(F)
    out=set()
    for F in facets:
        for T in pulling(F,m):out.add(tuple(sorted((apex,)+T)))
    assert out and all(len(T)==d and rank(T,m)==d for T in out)
    return tuple(sorted(out))


def all_faces(R,m):
    faces={()}
    for T in pulling(R,m):
        for j in range(1,len(T)+1):faces.update(combinations(T,j))
    return faces


def inv_matrix(A):
    n=len(A)
    r=rref(tuple(tuple(a)+tuple(int(i==j) for j in range(n)) for i,a in enumerate(A)),2*n)
    assert len(r)==n and all(r[i][j]==int(i==j) for i in range(n) for j in range(n))
    return tuple(x[n:] for x in r)


@lru_cache(None)
def numerator(T,m):
    """Grades of lattice points in (0,1]^d fundamental parallelepiped."""
    d=len(T)
    if not d:return ((0,1),)
    I=next(I for I in combinations(range(m),d) if rank(tuple(tuple(v[i] for v in T) for i in I),d)==d)
    B=tuple(tuple(v[i] for v in T) for i in I);Bi=inv_matrix(B)
    count=Counter()
    for w in product(*(range(1,sum(row)+1) for row in B)):
        theta=tuple(sum(a*b for a,b in zip(row,w)) for row in Bi)
        if not all(0<x<=1 for x in theta):continue
        p=tuple(sum(v[i]*t for v,t in zip(T,theta)) for i in range(m))
        if all(x.denominator==1 for x in p):count[int(sum(p))]+=1
    assert count
    return tuple(sorted(count.items()))


def cone_terms(R,m,strict=True):
    # A relative-interior simplicial cone meets the strictly positive orthant
    # iff the union of its rays' supports covers all coordinates.
    for T in sorted(all_faces(R,m)):
        if strict and not full_positive(T,m):continue
        yield tuple(sorted(sum(v) for v in T)),numerator(T,m)


def formula(k,predicate=lambda s,d:s>d):
    """Return exact rational series as {(height denominator tuple, exponent): weight}.
    Each term means weight*z^exponent/((1-z)*prod(1-z^h)).
    The arithmetic Möbius transform /2 yields H(k,n).
    """
    m=k-1;F=feasible_flats(k,predicate);weights=[int(good) for _,good,_ in F]
    # A_L = sum_{M subset L} B_M. Invert on feasible flats by processing
    # large flats first, thereby accumulating weights of A_L directly.
    for i in range(len(F)-1,-1,-1):
        rows,_,_=F[i]
        if not weights[i]:continue
        for j in range(i):
            sub=F[j][0]
            if len(sub)>len(rows) and all(not any(normal_form(r,sub)) for r in rows):
                weights[j]-=weights[i]
    out=Counter(); D=max((m-len(r) for r,good,_ in F if good),default=0)
    for (rows,_,R),w in zip(F,weights):
        if not w:continue
        for h,num in cone_terms(R,m):
            for e,c in num:out[h,e]+=w*c
    return {key:v for key,v in out.items() if v},D,len(F)


def coeff(terms,n):
    out=0; dp={}
    for (hs,e),w in terms.items():
        if e>n:continue
        if hs not in dp:
            a=[1]*(n+1)  # factor 1/(1-z)
            for h in hs:
                for j in range(h,n+1):a[j]+=a[j-h]
            dp[hs]=a
        out+=w*dp[hs][n-e]
    return out


def mobius_sieve(n):
    mu=[1]*(n+1);p=[True]*(n+1)
    for i in range(2,n+1):
        if p[i]:
            for j in range(i,n+1,i):p[j]=False;mu[j]=-mu[j]
            for j in range(i*i,n+1,i*i):mu[j]=0
    return mu


def H(terms,n):
    mu=mobius_sieve(n);z=sum(mu[j]*coeff(terms,n//j) for j in range(1,n+1))
    assert z%2==0
    return z//2


def brute(k,n,predicate=lambda s,d:s>d):
    out=0
    for a in combinations(range(1,n+1),k-1):
        a=(0,)+a
        if predicate(len({x+y for x in a for y in a}),len({x-y for x in a for y in a})):out+=1
    return out


def leading(terms,D):
    if not D:return Q(0)
    return sum((Q(w,factorial(D)*prod(hs)) for (hs,e),w in terms.items() if len(hs)==D),Q(0))


def selftest():
    # All small k give zero; tests also exercise nontrivial cone counting
    # (including a non-simplicial cone) independently of the MSTD indicator.
    for k in range(2,5):
        T,D,N=formula(k)
        for n in range(1,12):assert coeff(T,n)==brute(k,n)==0
        print('formula',k,'flats',N,'D',D,'terms',len(T))
    # Nonzero indicator weights exercise the flat Mobius inversion.
    for k in range(3,6):
        for predicate in (lambda s,d:s==d,lambda s,d:s<d,lambda s,d:True):
            T,D,N=formula(k,predicate)
            for n in range(1,11):assert coeff(T,n)==brute(k,n,predicate),(k,n,coeff(T,n),brute(k,n,predicate))
            if D:assert leading(T,D)>0
        print('weighted flat inversion',k,'PASS')
    # x1+x2=x3+x4: four extreme rays, 3D cone over a square.
    R=rays(rref(((1,1,-1,-1),),4),4)
    assert len(R)==4 and len(pulling(R,4))==2
    T=Counter()
    for h,num in cone_terms(R,4):
        for e,c in num:T[h,e]+=c
    for n in range(1,21):
        expect=sum((s-1)**2 for s in range(2,n//2+1))
        assert coeff(T,n)==expect,(n,coeff(T,n),expect)
    print('non-simplicial cone PASS')
    # Conway 8-set has exact rank-one equality flat, height 14.
    a=(0,2,3,4,7,11,12,14);g=tuple(a[i]-a[i-1] for i in range(1,len(a)))
    s,d,Hs=pair_data(8);rows=rref(tuple(h for h in Hs if sum(x*y for x,y in zip(h,g))==0),7)
    assert len(rows)==6 and rays(rows,7)==(g,)
    T=Counter()
    for hs,num in cone_terms((g,),7):
        for e,c in num:T[hs,e]+=c
    for n in range(1,80):assert coeff(T,n)==n//14
    print('Conway exact flat PASS')


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--k',type=int);p.add_argument('--n',type=int,default=10);a=p.parse_args()
    if a.k is None:selftest()
    else:
        assert a.k>=2
        T,D,N=formula(a.k);print('k',a.k,'flats',N,'D',D,'terms',len(T),'leading F',leading(T,D),'F',coeff(T,a.n),'H',H(T,a.n))
