#!/usr/bin/env python3
"""Literal finite diagnostics for three unbounded fixed-half constructions."""
from itertools import product
from math import gcd
from collections import Counter, deque
import argparse

def compositions(n,m):
    if m == 1: yield (n,); return
    for k in range(n+1):
        for v in compositions(n-k,m-1): yield (k,)+v

def canon(v):
    return min(v[i:]+v[:i] for i in range(len(v)))

def encode(z):
    return tuple(x for j in range(len(z)) for x in (1,)+(0,)*z[-j%len(z)])

def successors(z):
    for i,k in enumerate(z):
        if k:
            y=list(z); y[i]-=1; y[(i+1)%len(y)]+=1
            yield tuple(y)

def word_successors(w):
    for i,v in enumerate(w):
        j=(i+1)%len(w)
        if v==1 and w[j]==0:
            y=list(w); y[i]=0; y[j]=1
            yield tuple(y)

def perfect(edges):
    N=len(edges); l=[-1]*N; r=[-1]*N
    while True:
        dist=[-1]*N; Q=deque()
        for i in range(N):
            if l[i]<0: dist[i]=0; Q.append(i)
        reach=False
        while Q:
            i=Q.popleft()
            for j in edges[i]:
                k=r[j]
                if k<0: reach=True
                elif dist[k]<0: dist[k]=dist[i]+1; Q.append(k)
        if not reach: break
        def dfs(i):
            for j in edges[i]:
                k=r[j]
                if k<0 or (dist[k]==dist[i]+1 and dfs(k)):
                    l[i]=j; r[j]=i; return True
            dist[i]=-1; return False
        for i in range(N):
            if l[i]<0: dfs(i)
    return all(x>=0 for x in l)

def necklace_tests(Lmax):
    pairs=orbits=edges_checked=0
    for L in range(5,Lmax+1):
        for m in range(2,L//2+1):
            n=L-m
            if gcd(m,n)!=1: continue
            V=[z for z in compositions(n,m) if sum(i*x for i,x in enumerate(z))%m==0]
            ids={canon(z):i for i,z in enumerate(V)}
            W={canon(encode(z)):i for i,z in enumerate(V)}
            assert len(ids)==len(V)==len(W)
            E=[]
            for z in V:
                c={ids[canon(y)] for y in successors(z)}
                w=encode(z)
                b={W[canon(y)] for y in word_successors(w)}
                assert c==b, (m,n,z,c,b)
                E.append(tuple(c)); edges_checked+=len(c)
                assert len({sum(i*x for i,x in enumerate(z[j:]+z[:j]))%m for j in range(m)})==m
                assert len({sum(i*x for i,x in enumerate(w[j:]+w[:j]))%L for j in range(L)})==L
            assert perfect(E),(m,n)
            pairs+=1; orbits+=len(V)
    print('necklaces PASS',pairs,'pairs,',orbits,'rotation classes,',edges_checked,'directed edges',flush=True)

def capped_tests(mmax,amax):
    cases=states=images=0
    for m in range(2,mmax+1):
        for c in range(m,amax*m+1):
            h=c//2; d=m-1
            K=tuple((c-i+m-1)//m for i in range(1,m))
            seen=set()
            def isS(x): return x%m==0 or x>=c
            def valid(t,x):
                if t>=h:return True
                r=(2*t+1)//m
                return (2*t+1)%m==0 and all(v>=max(0,k-r) for v,k in zip(x,K))
            for x in product(*(range(k+1) for k in K)):
                I=[0]+[v for v in range(1,c) if v%m==0 or v//m>=x[v%m-1]]
                for t in range(h+2):
                    actual=all(isS(2*t+1+i+j) for i in I for j in I if 2*t+1+i+j<c)
                    assert actual==valid(t,x),(m,c,t,x)
                    if not actual:continue
                    states+=1
                    q=t+sum(x)
                    if t>=h: t1=t+1;y=x
                    else:
                        r=(2*t+1)//m
                        if (r+2)*m<c:
                            t1=t+m;y=tuple(v-1 for v in x)
                        else:
                            t1=h;k=h-t-1
                            assert 0<=k<=d
                            y=tuple(v-(i<k) for i,v in enumerate(x))
                    assert all(0<=v<=k for v,k in zip(y,K)) and valid(t1,y)
                    assert t1+sum(y)==q+1
                    assert (t1,y) not in seen,(m,c,t,x,t1,y)
                    seen.add((t1,y));images+=1
            cases+=1
    print('capped multiples PASS',cases,'families,',states,'literal admissible states,',images,'distinct images',flush=True)

def one_high_tests(mmax):
    families=states=0
    for m in range(2,mmax+1):
        U=set(range(1,m))
        for b in range(1,m):
            G=U|{m+b};seen=set();families+=1
            def valid(t,J,delta):
                if delta and not set(range(1,b+1))<=J:return False
                I={0}|(set(range(1,m+b+1))-J-({m+b} if delta else set()))
                return all(2*t+1+i+j not in G for i in I for j in I)
            def blocks(d):
                single=[d]+([d//2] if d%2==0 else [])
                pairs=[(i,d-i) for i in range(1,(d+1)//2)]
                return single,pairs
            def perm(d):
                s0,p0=blocks(d);s1,p1=blocks(d-2)
                A=s0+[v for pair in p0[:len(p1)] for v in pair];B=s1+[v for pair in p1 for v in pair]
                return dict(zip(A+sorted(U-set(A)),B+sorted(U-set(B))))
            for mask in range(1<<(m-1)):
                J={i+1 for i in range(m-1) if mask>>i&1}
                for delta in (0,1):
                    for t in range(m//2,(m+b)//2+3):
                        if not valid(t,J,delta):continue
                        d=m+b-(2*t+1);j=J.copy();e=delta;tt=t+1
                        assert d!=0
                        if d>=3 and not delta:j={perm(d)[v] for v in J}
                        if d==2:
                            tt=t+2;e=0
                            if not delta:j.remove(1)
                        assert valid(tt,j,e),(m,b,t,J,delta,tt,j,e)
                        assert tt+len(j)+e==t+len(J)+delta+1
                        image=(tt,frozenset(j),e)
                        assert image not in seen,(m,b,t,J,delta,image)
                        seen.add(image);states+=1
    print('one high gap PASS',families,'families,',states,'distinct admissible images',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--length',type=int,default=17)
    p.add_argument('--multiplicity',type=int,default=6)
    p.add_argument('--depth',type=int,default=4)
    p.add_argument('--one-high',type=int,default=9)
    a=p.parse_args()
    necklace_tests(a.length)
    capped_tests(a.multiplicity,a.depth)
    one_high_tests(a.one_high)
