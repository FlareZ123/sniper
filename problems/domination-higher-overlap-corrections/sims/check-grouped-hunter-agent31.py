"""Exact replay of grouped false-twin overlap inequalities.
All counts are integers; no approximations.
"""
from itertools import combinations
from math import comb
from random import Random

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def mst(w):
    n=len(w)
    if n==0:return 0
    used={0}; best=[w[0][j] for j in range(n)]; s=0
    for _ in range(n-1):
        j=max((j for j in range(n) if j not in used),key=best.__getitem__)
        s+=best[j]; used.add(j)
        for k in range(n):best[k]=max(best[k],w[j][k])
    return s

def makeN(n,mask):
    N=[1<<i for i in range(n)]
    for i,(u,v) in enumerate(combinations(range(n),2)):
        if mask>>i&1:N[u]|=1<<v;N[v]|=1<<u
    return N

def verify(N):
    n=len(N)
    inds=[i for i,a in enumerate(N) if i==N.index(a) and not any(b!=a and a&b==b for b in N)]
    groups={}
    for i in inds:groups.setdefault(N[i]^(1<<i),[]).append(i)
    cylinders=[]
    for K,vs in groups.items():
        L=sum(1<<i for i in vs)
        assert K&L==0
        cylinders.append([(1,K,0),(-1,K,L)])
    failures=[0]*(n+1)
    for O in range(1<<n):
        if any(O&a==a for a in N):failures[O.bit_count()]+=1
        direct=any(O&a==a for a in N)
        group=any(O&K==K and O&L for K,vs in groups.items() for L in [sum(1<<i for i in vs)])
        assert direct==group
    for t in range(n+1):
        def F(K,L):return 0 if K&L else C(n-(K|L).bit_count(),t-K.bit_count())
        def hunter(ns):return sum(F(a,0) for a in ns)-mst([[F(a|b,0) for b in ns] for a in ns])
        grouped=sum(sum(s*F(K,L) for s,K,L in a) for a in cylinders)
        grouped-=mst([[sum(s*r*F(K|J,L|M) for s,K,L in a for r,J,M in b) for b in cylinders] for a in cylinders])
        assert failures[t]<=grouped<=hunter([N[i] for i in inds])<=hunter(N), (N,t,failures[t],grouped)
    return n+1

def main():
    rng=Random(3112026); count=tests=0
    for n in range(1,10):
        e=n*(n-1)//2
        masks=range(1<<e) if n<=5 else [rng.getrandbits(e) for _ in range(100)]
        for mask in masks:tests+=verify(makeN(n,mask));count+=1
    print(f'{count} graphs; {tests} exact omitted-cardinality checks of grouped <= reduced <= original Hunter and exact failure')
if __name__=='__main__':main()
