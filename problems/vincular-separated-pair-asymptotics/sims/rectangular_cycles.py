#!/usr/bin/env python3
"""Exhaustive rectangular avoidance checks, including the mutual pair class."""
from itertools import permutations
from collections import Counter
from math import comb
from separated_cycles import sign, edges, canonical, functional_cycles
from check_vincular import egf_counts

SIGNS=('+','-','+-')

def avoids(w,S,T):
    return not any(sign(w[i],w[i+1]) in S and sign(w[j],w[j+1]) in T
                   and max(w[i],w[i+1])<min(w[j],w[j+1])
                   for i in range(len(w)-3) for j in range(i+2,len(w)-1))
def pivot(w,T,cyclic=False):
    return max(([w[0]] if not cyclic or len(w)==1 else [])+
               [min(x,y) for x,y in edges(w,cyclic) if x!=y and sign(x,y) in T])
def valid(c,S,T):
    return len(c)==1 or all(max(x,y)>=pivot(c,T,True) for x,y in edges(c,True) if sign(x,y) in S)
def decompose(w,T):
    out=[]
    while w:
        v=pivot(w,T);k=w.index(v)+1
        while k<len(w) and w[k]>v:k+=1
        out.append(canonical(w[:k]));w=w[k:]
    return tuple(sorted(out))
def assemble(cs,T):
    out=[]
    for c in sorted(cs,key=lambda c:pivot(c,T,True),reverse=True):
        v=pivot(c,T,True);j=c.index(v);w=c[j:]+c[:j];k=1
        while k<len(w) and w[k]>v:k+=1
        out.extend(w[k:]+w[:k])
    return tuple(out)

def ordered(N):
    a=[[0]*(N+2) for _ in range(N+1)];a[0][0]=1
    for n in range(1,N+1):
        for k in range(1,n+1):a[n][k]=k*(a[n-1][k-1]+a[n-1][k])
    return a

def expected(N,S,T):
    O=ordered(N); c=[0]*(N+1);a=[1]+[0]*N
    for n in range(1,N+1):
        for i in range(n):
            j=n-1-i
            for k in range(n):
                low=O[i][k] if len(S)==1 else (1 if i==k else 0)*O[i][k]
                hi=O[j][k] if len(T)==1 else (1 if j==k else 0)*O[j][k]
                extra=O[j][k+1] if len(T)==1 else (1 if j==k+1 else 0)*O[j][k+1]
                c[n]+=low*(hi*(2 if len(T)==2 and k>0 else 1)+extra)
        a[n]=sum(comb(n-1,k-1)*c[k]*a[n-k] for k in range(1,n+1))
    return a

def mutual_expected(N):
    _,c=egf_counts(N+1)
    nums=[sum(comb(n,j)*c[j+1] for j in range(n+1))+1-2*c[n]+(n==1) for n in range(N+1)]
    assert all(x%2==0 for x in nums)
    return [x//2 for x in nums]
def mutual(w):
    return max((min(x,y) for x,y in edges(w) if x<y),default=-1)<=min((max(x,y) for x,y in edges(w) if x>y),default=len(w)+1)

def check(N=8):
    E={(S,T):expected(N,S,T) for S in SIGNS for T in SIGNS};B=mutual_expected(N)
    for n in range(N+1):
        counts=Counter();cycs=Counter();m=0
        for w in permutations(range(1,n+1)):
            cs=functional_cycles(w)
            b=mutual(w)
            assert b==(avoids(w,'-','+') and not any(w[i]<w[i+1] and w[j]>w[j+1] and w[i]>w[j] for i in range(n-3) for j in range(i+2,n-1)))
            m+=b
            for S in SIGNS:
                for T in SIGNS:
                    if avoids(w,S,T):
                        counts[S,T]+=1;ds=decompose(w,T)
                        assert all(valid(c,S,T) for c in ds),(w,S,T,ds)
                        assert assemble(ds,T)==w
                    if all(valid(c,S,T) for c in cs):
                        cycs[S,T]+=1;q=assemble(cs,T)
                        assert avoids(q,S,T)
                        assert decompose(q,T)==cs
        assert counts==cycs
        assert all(counts[k]==v[n] for k,v in E.items()),(n,counts,E)
        assert m==B[n],(n,m,B)
        print(n, [counts[S,T] for S in SIGNS for T in SIGNS],m,flush=True)
if __name__=='__main__':check()
