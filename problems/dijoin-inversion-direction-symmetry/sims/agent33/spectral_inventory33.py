#!/usr/bin/env python3
"""Finite distinct-primary inventory with total chain-excess budget."""
from functools import lru_cache as cache
from spectral132 import nilmax, hermmax, allsub, hermiso
from spectral_tail33 import prime_types

@cache(None)
def group_options(e, selfpair, n, j, p):
    out=[]
    for d in range(1,n//e+1):
        dim=(2 if selfpair else 1)*d
        q=1<<(e//2 if selfpair else e)
        counter=hermmax if selfpair else nilmax
        for x in range(min(p,max(0,dim-j))+1):
            if x:
                k=j+x
                value=counter(q,dim,k)
            elif j>=dim:
                value=hermiso(q,dim,d) if selfpair else allsub(q,dim)
            else:
                value=max((counter(q,dim,k) for k in range(1,min(j,dim)+1)),default=0)
            if value:out.append((e*d,x,value))
    return tuple(out)

@cache(None)
def other_table(n,j,p):
    """Rows b, columns total excess upper budget, exact b occupancy."""
    assert n>=0 and j>=0 and p>=0
    E=n//2 if p else 0
    dp=[[0]*(E+1) for _ in range(n+1)];dp[0][0]=1
    for e in range(3,n+1):
        S,P=prime_types(e)
        for selfpair,num in ((True,S),(False,P)):
            if not num:continue
            opts=group_options(e,selfpair,n,j,p)
            for _ in range(min(num,n//e)):
                for b in range(n-e,-1,-1):
                    row=dp[b]
                    if not any(row):continue
                    for cost,x,val in opts:
                        if b+cost>n:break
                        dest=dp[b+cost]
                        for k,v in enumerate(row[:E+1-x]):
                            if v and v*val>dest[k+x]:dest[k+x]=v*val
    for row in dp:
        for k in range(1,E+1):row[k]=max(row[k],row[k-1])
    return tuple(tuple(row) for row in dp)

@cache(None)
def invbound(n,a,k,j,p,budget):
    if min(a,k)<0 or a+k>n:return 0
    other=other_table(n,j,p);best=0
    for b0 in (range(a,n-k+1) if a else (0,)):
        B0=nilmax(2,b0,a)
        if not B0:continue
        for b2 in (range(k+k%2,n-b0+1,2) if k else (0,)):
            B2=hermmax(2,b2,k)
            if B2:
                row=other[n-b0-b2]
                best=max(best,B0*B2*row[min(budget,len(row)-1)])
    return best

@cache(None)
def rowmax(n,a,klo,khi,j,p,budget):
    return max((invbound(n,a,k,j,p,budget) for k in range(klo,min(n-a,khi)+1)),default=0)

@cache(None)
def rectmax(n,alo,ahi,klo,khi,j,p,budget):
    return max((rowmax(n,a,klo,khi,j,p,budget) for a in range(alo,min(n-klo,ahi)+1)),default=0)
