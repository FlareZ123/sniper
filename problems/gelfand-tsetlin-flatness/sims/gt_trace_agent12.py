#!/usr/bin/env python3
"""Exact rational diagnostics; no modular rank assertion."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import permutations, product, combinations
from math import factorial, prod
import sys

@lru_cache(None)
def partitions(n, cap=None):
    if n==0: return ((),)
    cap=n if cap is None else min(n,cap)
    return tuple((a,)+b for a in range(cap,0,-1) for b in partitions(n-a,a))

@lru_cache(None)
def dim(lam):
    hooks=(r-j+sum(s>j for s in lam[i+1:]) for i,r in enumerate(lam) for j in range(r))
    return factorial(sum(lam))//prod(hooks)

@lru_cache(None)
def adds(lam):
    ret={}
    for i in range(len(lam)+1):
        c=lam[i] if i<len(lam) else 0
        if i and lam[i-1]<=c: continue
        x=list(lam)
        if i==len(x): x.append(1)
        else: x[i]+=1
        ret[c-i]=tuple(x)
    return ret

def rems(lam):
    return [r-i-1 for i,r in enumerate(lam) if i+1==len(lam) or lam[i+1]<r]

def val(x,p):
    x=Q(x)
    if x==0: return float('inf')
    a,b=abs(x.numerator),x.denominator
    k=0
    while a%p==0: a//=p;k+=1
    while b%p==0: b//=p;k-=1
    return k

def det(A):
    A=[list(map(Q,row)) for row in A]
    r=Q(1)
    for i in range(len(A)):
        k=next((k for k in range(i,len(A)) if A[k][i]),None)
        if k is None: return Q(0)
        if k!=i: A[i],A[k]=A[k],A[i];r=-r
        d=A[i][i];r*=d
        for k in range(i+1,len(A)):
            if A[k][i]:
                f=A[k][i]/d
                for l in range(i+1,len(A)): A[k][l]-=f*A[i][l]
    return r

def weights(lam):
    n=sum(lam)
    C=adds(lam); R=rems(lam)
    W={c:Q(dim(mu),(n+1)*dim(lam)) for c,mu in C.items()}
    for c,w in W.items():
        assert w==Q(prod(c-r for r in R),prod(c-a for a in C if a!=c))
    assert sum(W.values())==1
    return W

def test(maxn):
    moment_count=string_count=string_rows=0
    for n in range(maxn+1):
        for lam in partitions(n):
            W=weights(lam); R=rems(lam); C=adds(lam)
            for p in (2,3,5,7):
                for i in range(p):
                    local=[c for c in C if c%p==i]
                    r=sum(c%p==i for c in R)
                    d=len(local)-r
                    if d>0:
                        U=[sum((W[c]*(c-i)**k for c in local),Q(0)) for k in range(2*d-1)]
                        assert all(val(u,p)>=0 for u in U)
                        assert val(U[d-1],p)==0
                        assert all(val(u,p)>=1 for u in U[d:])
                        assert val(det([[U[a+b] for b in range(d)] for a in range(d)]),p)==0
                        moment_count+=1
                    if r or d<2: continue
                    for m in range(2,min(d,3)+1):
                        paths=list(permutations(local,m))
                        exps=list(product(*(range(d-j) for j in range(m))))
                        assert len(paths)==len(exps)
                        E=[]; v=[]
                        for path in paths:
                            cur=lam
                            for c in path: cur=adds(cur)[c]
                            w=Q(dim(cur),prod(range(n+1,n+m+1))*dim(lam))
                            pred=prod(W[c] for c in path)*prod(Q((b-a)**2,(b-a)**2-1) for a,b in combinations(path,2))
                            assert w==pred
                            v.append(w/prod(b-a for a,b in combinations(path,2)))
                            E.append([prod((c-i)**a for c,a in zip(path,e)) for e in exps])
                        V=det(E)
                        D=V*V*prod(v)
                        assert val(D,p)==0
                        if len(E)<=6:
                            G=[[sum((v[k]*E[k][a]*E[k][b] for k in range(len(E))),Q(0)) for b in range(len(E))] for a in range(len(E))]
                            assert all(val(x,p)>=0 for row in G for x in row)
                            assert det(G)==D
                        A=m*prod(range(d-m+1,d))
                        B=m*(m-1)*prod(range(d-m+1,d-1))
                        assert V*V==prod((b-a)**(2*A-B) for a,b in combinations(local,2))
                        string_count+=1;string_rows+=len(E)
    print(f'PASS n=0..{maxn}, p=2,3,5,7; {moment_count} positive-charge moment matrices, {string_count} crossed string matrices, {string_rows} string rows')

if __name__=='__main__': test(int(sys.argv[1]) if len(sys.argv)>1 else 12)
