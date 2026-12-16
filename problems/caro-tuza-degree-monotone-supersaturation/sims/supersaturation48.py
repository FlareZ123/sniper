#!/usr/bin/env python3
"""Exact bounded-core supersaturation for r-colorable graphs.

No dependency on n in the enumeration of offset/core types. Polynomial
coefficients are in increasing order; path polynomials count twice the
number of unoriented simple weakly degree-monotone paths on r+1 vertices.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import comb,isqrt
import argparse,json


def canonical_budget(r,u):
    q,t=divmod(u-r*(r+1)//2,r)
    return sum((q+i+(i>r-t))**2 for i in range(1,r+1))


def offsets(r,u,budget):
    """All sorted integer offsets with sum u, squared sum <= budget."""
    L=isqrt(budget)
    def go(n,s,b,lo):
        if n==0:
            if s==0:yield ()
            return
        if b<0 or n*lo>s or n*L<s or s*s>n*b:return
        for x in range(max(lo,-isqrt(b)),min(L,isqrt(b),s//n)+1):
            for tail in go(n-1,s-x,b-x*x,x):yield (x,)+tail
    yield from go(r,u,budget,-L)


@lru_cache(None)
def cores(r,m):
    """All m-edge colored simple graphs, no isolates, up to redundant
    within-color labelings. Vertices of each color use an initial segment.
    Edge augmentation with the next unused label is exhaustive up to such
    relabeling, and the set removes duplicates."""
    if m==0:return ((),)
    out=set()
    for H in cores(r,m-1):
        h=[0]*r
        for edge in H:
            for i,j in edge:h[i]=max(h[i],j+1)
        E=set(H)
        for i,j in combinations(range(r),2):
            for a in range(h[i]+1):
                for b in range(h[j]+1):
                    edge=((i,a),(j,b))
                    if edge not in E:out.add(tuple(sorted(H+(edge,))))
    return tuple(sorted(out))


def mul(p,q):
    v=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):v[i+j]+=a*b
    return tuple(v)


@lru_cache(None)
def falling(c,j):
    if j==0:return (1,)
    return mul(falling(c,j-1),(c-j+1,1))


@lru_cache(None)
def weight(c,nu):
    p=(1,)
    for a,j in zip(c,nu):p=mul(p,falling(a,j))
    return p


def polynomials(x,H,paths=True):
    r=len(x);ell=r+1
    V=sorted(set(v for e in H for v in e));h=[sum(v[0]==i for v in V) for i in range(r)]
    deg=Counter(v for e in H for v in e);deleted={frozenset(e) for e in H}
    U=[(i,-1) for i in range(r)];S=U+V;c=tuple(x[i]-h[i] for i in range(r))
    z=[x[v[0]]+deg[v] for v in S]
    def adj(i,j):return S[i][0]!=S[j][0] and frozenset((S[i],S[j])) not in deleted
    A=[tuple(j for j in range(len(S)) if adj(i,j) and z[i]<=z[j]) for i in range(len(S))]
    # R: each unordered pair of symbols represents either one core edge,
    # one untouched-core family, or an untouched-untouched family.
    R=[0,0,0]
    for i,j in combinations(range(len(S)),2):
        if z[i]!=z[j] or not adj(i,j):continue
        p=mul((c[i],1) if i<r else (1,), (c[j],1) if j<r else (1,))
        for k,v in enumerate(p):R[k]+=v
    if not paths:return -min(c),tuple(R),None
    # Count monotone words with unique core vertices.  A nonconstant word
    # has a unique nondecreasing orientation; a constant one has two.
    hist=Counter();nu=[0]*r
    def go(last,depth,mask,first):
        if depth==ell:
            hist[tuple(nu)]+=1 if z[last]==first else 2
            return
        for j in A[last]:
            if j<r:
                nu[j]+=1;go(j,depth+1,mask,first);nu[j]-=1
            elif not (mask>>(j-r))&1:go(j,depth+1,mask|(1<<(j-r)),first)
    for i in range(len(S)):
        if i<r:nu[i]=1;go(i,1,0,z[i]);nu[i]=0
        else:go(i,1,1<<(i-r),z[i])
    P=[0]*(ell+1)
    for counts,mult in hist.items():
        for k,v in enumerate(weight(c,counts)):P[k]+=mult*v
    return -min(c),tuple(R),tuple(P)


def types(r,u,k,paths=True):
    B=canonical_budget(r,u)-2*k
    for x in offsets(r,u,B):
        m=(B-sum(v*v for v in x))//2
        for H in cores(r,m):
            threshold,R,P=polynomials(x,H,paths)
            yield (threshold,R,P,x,H)


def evaluate(p,M):
    v=0
    for a in reversed(p):v=v*M+a
    return v


def lexmin(poly):return min(poly,key=lambda p:tuple(reversed(p)))


def shift_nonnegative(p,M):
    return all(sum(p[j]*comb(j,i)*M**(j-i) for j in range(i,len(p)))>=0 for i in range(len(p)))


def eventual(T,index,Mmin):
    """Exact eventual polynomial and explicit threshold for dominance.
    index=1 repeated edges; index=2 twice the number of paths."""
    p=lexmin(t[index] for t in T)
    M=max(Mmin,min(t[0] for t in T if t[index]==p))
    diffs={tuple(a-b for a,b in zip(t[index],p)) for t in T}
    while not all(shift_nonnegative(d,M) for d in diffs):M=max(M+1,2*M)
    lo=max(Mmin,min(t[0] for t in T if t[index]==p));hi=M
    while lo<hi:
        mid=(lo+hi)//2
        if all(shift_nonnegative(d,mid) for d in diffs):hi=mid
        else:lo=mid+1
    M=lo
    exceptions={}
    intervals=[]
    for j in range(Mmin,M+1):
        if j==M:best_poly=p
        else:best_poly=min((t[index] for t in T if t[0]<=j),
                           key=lambda v:(evaluate(v,j),tuple(reversed(v))))
        best=evaluate(best_poly,j)
        if best!=evaluate(p,j):exceptions[j]=best
        if intervals and intervals[-1][2]==best_poly:
            intervals[-1]=(intervals[-1][0],j,best_poly)
        else:intervals.append((j,j,best_poly))
    intervals[-1]=(intervals[-1][0],None,intervals[-1][2])
    return dict(poly=p,cutoff=M,exceptions=exceptions,intervals=intervals)


def solve(r,u,k,paths=True):
    T=list(types(r,u,k,paths));Mmin=(r*(r+1)//2-u+r-1)//r
    R=eventual(T,1,Mmin)
    P=eventual(T,2,Mmin) if paths else None
    return dict(r=r,u=u,k=k,types=len(T),R=R,P2=P)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('r',type=int);p.add_argument('--no-paths',action='store_true');p.add_argument('--u',type=int);p.add_argument('--k',type=int);a=p.parse_args()
    for u in range(a.r) if a.u is None else [a.u]:
        for k in range(1,(canonical_budget(a.r,u)-u)//2+1) if a.k is None else [a.k]:
            print(json.dumps(solve(a.r,u,k,not a.no_paths)),flush=True)
