#!/usr/bin/env python3
"""Finite diagnostics for the alphabet domination lemma, no external dependencies."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement
import random


def det(a):
    n=len(a)
    if n==0: return Q(1)
    a=[list(map(Q,row)) for row in a]
    v=Q(1)
    for i in range(n):
        j=next((j for j in range(i,n) if a[j][i]),None)
        if j is None: return Q(0)
        if i!=j:
            a[i],a[j]=a[j],a[i]
            v=-v
        x=a[i][i]; v*=x
        for j in range(i+1,n):
            c=a[j][i]/x
            for k in range(i+1,n): a[j][k]-=c*a[i][k]
    return v


def hcoef(a,b,N):
    h=[Q(1)]+[Q(0)]*N
    for x in a:
        for k in range(1,N+1): h[k]+=x*h[k-1]
    for x in b:
        for k in range(N,0,-1): h[k]-=x*h[k-1]
    return h


def partitions(n,r,maxpart):
    if n==0:
        yield ()
    elif r:
        for a in range(min(n,maxpart),0,-1):
            for tail in partitions(n-a,r-1,a):yield (a,)+tail


def schur(a,b,p):
    h=hcoef(a,b,p[0]+len(p)-1)
    return det([[h[p[i]-i+j] if p[i]-i+j>=0 else 0 for j in range(len(p))]for i in range(len(p))])


def tableau(a,b,p):
    cells=[(i,j)for i,k in enumerate(p)for j in range(k)]
    filled={}
    def go(t):
        if t==len(cells):return Q(1)
        i,j=cells[t]
        lo=max(filled.get((i,j-1),1),filled.get((i-1,j),0)+1)
        ans=Q(0)
        for v in range(lo,len(a)+1):
            k=v+j-i
            assert k>=1
            x=a[v-1]-(b[k-1] if k<=len(b) else 0)
            assert x>=0
            filled[i,j]=v
            ans+=x*go(t+1)
        filled.pop((i,j),None)
        return ans
    return go(0)


def check(a,b,r,shapes):
    assert len(b)<=len(a)-r+1 and all(b[i]<=a[i+r-1] for i in range(len(b)))
    for p in shapes:
        x=schur(a,b,p);y=tableau(a,b,p)
        assert x==y and x>=0,(a,b,p,x,y)
    return len(shapes)


def main():
    rng=random.Random(13320261213)
    count=0; cases=0
    for N in range(1,5):
      for r in range(1,N+1):
        shapes=[p for n in range(1,7) for p in partitions(n,r,n)]
        for a0 in combinations_with_replacement(range(3),N):
          a=tuple(reversed(a0));M=N-r+1
          for b0 in combinations_with_replacement(range(3),M):
            b=tuple(reversed(b0))
            if any(b[i]>a[i+r-1]for i in range(M)):continue
            count+=check(a,b,r,shapes);cases+=1
    for _ in range(240):
        N=rng.randrange(1,7);r=rng.randrange(1,N+1);M=rng.randrange(N-r+2)
        a=sorted([Q(rng.randrange(0,11),rng.randrange(1,7))for _ in range(N)],reverse=True)
        b=sorted([a[i+r-1]*Q(rng.randrange(0,6),5)for i in range(M)],reverse=True)
        s=Q(rng.randrange(0,20),rng.randrange(1,7))
        a=[x/(1+s*x)for x in a];b=[x/(1+s*x)for x in b]
        shapes=[p for n in range(1,8) for p in partitions(n,r,n)]
        count+=check(a,b,r,shapes);cases+=1
    print(f'PASS: {cases} finite alphabet/tilt cases; {count} exact Schur/tableau comparisons')

if __name__=='__main__':main()
