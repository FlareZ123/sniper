#!/usr/bin/env python3
"""Exact rational diagnostics for copositive source-tree comparison."""
from fractions import Fraction as F
from itertools import combinations, product
from math import prod
import random


def forest_components(n, edges):
    p=list(range(n))
    def root(i):
        while p[i]!=i:i=p[i]
        return i
    for i,j in edges:
        a,b=root(i),root(j)
        if a!=b:p[a]=b
    return [root(i) for i in range(n)]


def maximum_tree(n, edges):
    out=[]
    for i,j,t in sorted(edges,key=lambda e:e[2],reverse=True):
        c=forest_components(n,[(u,v) for u,v,_ in out])
        if c[i]!=c[j]:out.append((i,j,t))
    assert len(out)==n-1
    return out


def path(n,tree,i,j):
    adj=[[] for _ in range(n)]
    for u,v,t in tree:adj[u].append((v,t));adj[v].append((u,t))
    stack=[(i,-1,[])]
    while stack:
        u,prev,ts=stack.pop()
        if u==j:return ts
        for v,t in adj[u]:
            if v!=prev:stack.append((v,u,ts+[t]))
    raise AssertionError('not connected')


def horn():
    return [[F(1) if i==j or (i-j)%5 not in (1,4) else F(-1) for j in range(5)] for i in range(5)]


def qform(H,v):return sum(H[i][j]*v[i]*v[j] for i in range(len(v)) for j in range(len(v)))


def run():
    rng=random.Random(222204); pairs=mixtures=losses=horns=0
    for n in range(2,9):
        for trial in range(35):
            v=[F(rng.randrange(1,21),rng.randrange(1,8)) for _ in range(n)]
            if n==5 and trial%2==0:
                H=horn();horns+=1
            else:
                a=[[rng.randrange(-5,6) for _ in range(3)] for i in range(n)]
                H=[[F(sum(x*y for x,y in zip(a[i],a[j]))) for j in range(n)] for i in range(n)]
            B={(i,j):F(rng.randrange(1,11),rng.randrange(1,11)) for i,j in combinations(range(n),2)
               if H[i][j]<0 or j==i+1 or rng.randrange(3)==0}
            edges=[(i,j,b*v[i]*v[j]) for (i,j),b in B.items()]
            T=maximum_tree(n,edges);c=F(n+1,2)
            keep=[max(F(0),1-c/t) for i,j,t in T]
            M=[[F(1) if i==j else prod(max(F(0),1-c/t) for t in path(n,T,i,j)) for j in range(n)] for i in range(n)]
            for i,j,t in edges:
                assert min(path(n,T,i,j))>=t
                assert 1-M[i][j]<=F(n-1)*c/t;pairs+=1
            mean=F(0);total=F(0);corr=[[F(0) for j in range(n)] for i in range(n)]
            for mask in product((0,1),repeat=n-1):
                w=prod(keep[k] if bit else 1-keep[k] for k,bit in enumerate(mask))
                if not w:continue
                cc=forest_components(n,[(T[k][0],T[k][1]) for k,bit in enumerate(mask) if bit])
                val=sum(qform(H,[v[i] if cc[i]==r else 0 for i in range(n)]) for r in set(cc))
                assert val>=0
                mean+=w*val;total+=w
                for i,j in product(range(n),repeat=2):
                    if cc[i]==cc[j]:corr[i][j]+=w
                mixtures+=1
            assert total==1 and corr==M
            assert mean==sum(H[i][j]*v[i]*v[j]*M[i][j] for i,j in product(range(n),repeat=2))>=0
            # Worst admissible pair derivatives: lower comparison on positives,
            # upper current bound on negatives.  Check the uniform constant.
            q=sum(H[i][i]*v[i]**2 for i in range(n))
            cost=F(0)
            for i,j in combinations(range(n),2):
                if H[i][j]<0:
                    b=B[i,j];q+=H[i][j]*(2*v[i]*v[j]+F(n,b));cost-=H[i][j]/b
                else:q+=2*H[i][j]*v[i]*v[j]*M[i][j]
            assert q>=-(n*n+n-1)*cost;losses+=1
    H=horn(); witness=[F(1),F(1),F(-1),F(-1),F(0)]
    # Horn is copositive by the triangle-free Motzkin-Straus argument;
    # find an explicit signed vector proving non-PSD.
    bad=next(v for v in product(range(-2,3),repeat=5) if qform(H,v)<0)
    print('tree bottleneck checks, positive block partitions, global losses, Horn trials:',pairs,mixtures,losses,horns)
    print('Horn non-PSD witness:',bad,'quadratic:',qform(H,bad))
    print('PASS')

if __name__=='__main__':run()
