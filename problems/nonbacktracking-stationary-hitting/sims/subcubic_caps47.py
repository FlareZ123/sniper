#!/usr/bin/env python3
"""Exact terminal subcubic block bound for the b=2,4 residual kernels.
A kernel has root degree 2, b other degree-3 vertices, no loops, unit
resistances after a common scale. Each endpoint pair has at most one
direct edge; all additional paths must be subdivided. Further subdivision
only adds nonnegative rooted parent-choice charge. No external libraries.
"""
from fractions import Fraction as Q
from itertools import product

def kernels(degs):
    n=len(degs)
    def walk(i,remain,edges):
        if i==n:
            if not any(remain):yield tuple(edges)
            return
        k=remain[i]
        for ms in product(*(range(min(k,remain[j])+1) for j in range(i+1,n))):
            if sum(ms)!=k:continue
            r=remain[:];r[i]=0;es=edges[:]
            for j,m in enumerate(ms,i+1):
                r[j]-=m
                es.extend([(i,j)]*m)
            yield from walk(i+1,r,es)
    yield from walk(0,list(degs),[])

def connected(n,edges,omit=None):
    vs=set(range(n))-{omit}
    seen={min(vs)}
    while True:
        new=seen|{b for a,b in edges if a in seen and b in vs}|{a for a,b in edges if b in seen and a in vs}
        if new==seen:return seen==vs
        seen=new

def inverse(a):
    n=len(a)
    t=[[Q(x) for x in row]+[Q(i==j) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        k=next(k for k in range(i,n) if t[k][i])
        t[i],t[k]=t[k],t[i]
        c=t[i][i];t[i]=[x/c for x in t[i]]
        for k in range(n):
            if k!=i:
                c=t[k][i]
                t[k]=[x-c*y for x,y in zip(t[k],t[i])]
    return [row[n:] for row in t]

def charge(n,edges):
    # root 0 grounded; all kernel resistances 1, common scaling immaterial.
    a=[[0]*(n-1) for _ in range(n-1)]
    for u,v in edges:
        if u:a[u-1][u-1]+=1
        if v:a[v-1][v-1]+=1
        if u and v:a[u-1][v-1]-=1;a[v-1][u-1]-=1
    g=inverse(a)
    def voltage(target,vertex):
        if not target or not vertex:return Q(0)
        return -g[vertex-1][target-1]
    branch=Q(n-1);sub=Q(0);seen=set();incoming=[Q(0)]*n
    for u,v in edges:
        x=voltage(v,u)-voltage(v,v)
        y=voltage(u,v)-voltage(u,u)
        assert 0<=x and 0<=y and x+y<=1
        incoming[v]+=x;incoming[u]+=y
        branch-=x*x+y*y
        if (u,v) in seen:
            q=1-x-y;alpha=x+q/2;beta=y+q/2
            assert alpha+beta==1 and min(alpha,beta)>=0
            sub+=2*alpha*beta
        seen.add((u,v))
    assert incoming==[Q(0)]+[Q(1)]*(n-1)
    return branch+sub-Q(n-1,6)

def main():
    for b in (2,4):
        n=b+1;total=eligible=0;best=None;witness=None
        for es in kernels([2]+[3]*b):
            total+=1
            if not connected(n,es) or not all(connected(n,es,v) for v in range(n)):continue
            eligible+=1
            margin=charge(n,es)
            assert margin>=1,(b,es,margin)
            if best is None or margin<best:best,witness=margin,es
        print(f'b={b}: total={total}, biconnected={eligible}, min={best}, witness={witness}')
        assert eligible
    print('PASS: all labeled residual multigraph kernels')
if __name__=='__main__':main()
