#!/usr/bin/env python3
"""Exact aggregate minimal rho-Naples counts, threshold factorization and ranks.
Agent79, 2026-12-07. Standard-library reference and independent diagnostics.
"""
from itertools import product, accumulate
from math import comb
from collections import Counter
import argparse

def scalar_counts(N, q=1):
    """C[m]=classical words; E[m]=aggregate threshold jump at 1;
    M[m]=aggregate minimal pair count, weighted by q per positive budget.
    O(N^2) arithmetic, O(N) integer cells.
    """
    C = [1] + [(m+1)**(m-1) for m in range(1, N+1)]
    E, M = [0], [1]
    for m in range(1, N+1):
        E.append(q*(m-1)*C[m-1] + sum(
            comb(m-1,j)*j*E[j]*(C[m-1-j]+q*M[m-1-j])
            for j in range(1,m)))
        M.append(C[m]+sum(comb(m,j)*E[j]*M[m-j]
                          for j in range(1,m+1)))
    return C,E,M

def threshold_counts(N, q=1):
    C,E,M = scalar_counts(N,q)
    F=[]
    for m in range(N+1):
        row=[C[m],C[m]]
        for v in range(1,m+1):
            row.append(row[-1]+comb(m,v-1)*M[v-1]*E[m-v+1])
        assert row[-1]==M[m]
        F.append(row)
    return F

def literal_threshold_tree_counts(N,q=1):
    """Unfactored recurrence; no scalar or jump formula is used."""
    F=[[1,1]]
    for m in range(1,N+1):
        row=[]
        for v in range(m+2):
            s=0
            for p in range(1,m+1):
                for a in range(1,m+1):
                    if a>p and v<=p:
                        continue
                    t=min(a,p,v)
                    w=max(v,a+1)-p if v>p else 0
                    s+=comb(m-1,p-1)*q**int(a>p)*F[p-1][t]*F[m-p][w]
            row.append(s)
        F.append(row)
    return F

def literal_minima(a):
    """Enumerate nearest-free canonical outcomes and Pareto filter.
    No interval tree, threshold scan or count recurrence is used.
    """
    n=len(a)
    out=[]
    def visit(i,H,c):
        if i==n:
            out.append(c)
            return
        x=a[i]
        p=min((h for h in H if h>=x),default=None)
        r=max((h for h in H if h<x),default=None)
        if p is not None:
            visit(i+1,H-{p},c+(0,))
        if x not in H and r is not None:
            visit(i+1,H-{r},c+(x-r,))
    visit(0,set(range(1,n+1)),())
    return [c for c in out if not any(d!=c and all(x<=y for x,y in zip(d,c))
                                      for d in out)]

def combination_unrank(items,k,rank):
    L,R=[],[]
    for i,x in enumerate(items):
        remaining=len(items)-i-1
        block=comb(remaining,k-1) if 0<k<=remaining+1 else 0
        if rank<block:
            L.append(x); k-=1
        else:
            rank-=block; R.append(x)
    assert k==rank==0
    return L,R

class AggregateRanker:
    def __init__(self,N):
        self.N=N
        self.F=threshold_counts(N)
        self.P=[[0]+list(accumulate(row)) for row in self.F]
        self.binom=[[comb(m,k) for k in range(m+1)] for m in range(N+1)]
    def pivot_count(self,m,v,p):
        F,P=self.F,self.P
        l,r=p-1,m-p
        L,R=F[l],F[r]
        if v==0:
            s=p*L[0]*R[0]
        elif v<=p:
            s=(P[l][v]-L[0]+(p-v+1)*L[v])*R[0]
        else:
            k=v-p
            s=(P[l][p+1]-L[0]+(k-1)*L[p])*R[k]+L[p]*(P[r][-1]-P[r][k+1])
        return self.binom[m-1][l]*s
    def unrank(self,rank):
        n=self.N
        assert 0<=rank<self.F[n][-1]
        a,c=[0]*n,[0]*n
        def rec(cars,offset,v,rank):
            m=len(cars)
            if not m:
                assert rank==0
                return
            for p in range(1,m+1):
                block=self.pivot_count(m,v,p)
                if rank<block: break
                rank-=block
            else: raise AssertionError("pivot overflow")
            l,r=p-1,m-p
            interleavings=self.binom[m-1][l]
            for pref in range(1,(p if v<=p else m)+1):
                t=min(pref,p,v)
                w=max(v,pref+1)-p if v>p else 0
                x,y=self.F[l][t],self.F[r][w]
                block=interleavings*x*y
                if rank<block: break
                rank-=block
            else: raise AssertionError("preference overflow")
            ir,pr=divmod(rank,x*y)
            lr,rr=divmod(pr,y)
            j=cars[-1]
            a[j]=offset+pref
            c[j]=max(pref-p,0)
            L,R=combination_unrank(cars[:-1],l,ir)
            rec(L,offset,t,lr)
            rec(R,offset+p,w,rr)
        rec(list(range(n)),0,n+1,rank)
        return tuple(a),tuple(c)

def check(max_literal=6, max_rank=5):
    direct=0
    for q in (0,1,2,3,7):
        a=threshold_counts(22,q)
        b=literal_threshold_tree_counts(22,q)
        assert a==b
        direct+=sum(map(len,a))
    words=minima=ranks=0
    for n in range(1,max_literal+1):
        hist=Counter()
        expected=set() if n<=max_rank else None
        for a in product(range(1,n+1),repeat=n):
            cs=literal_minima(a)
            hist.update(sum(x>0 for x in c) for c in cs)
            if expected is not None:
                expected.update((a,c) for c in cs)
        for q in range(n+1):
            assert sum(v*q**k for k,v in hist.items())==scalar_counts(n,q)[2][-1]
        words+=n**n
        minima+=sum(hist.values())
        if expected is not None:
            ranker=AggregateRanker(n)
            actual={ranker.unrank(r) for r in range(ranker.F[n][-1])}
            assert len(actual)==ranker.F[n][-1] and actual==expected
            ranks+=len(actual)
        print(n,dict(sorted(hist.items())))
    print("PASS threshold states",direct,"literal words",words,
          "minimal pairs",minima,"all exact ranks",ranks)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--literal",type=int,default=6)
    p.add_argument("--ranks",type=int,default=5)
    a=p.parse_args()
    check(a.literal,a.ranks)
