#!/usr/bin/env python3
"""Exact r=3 threshold-core invariant census for the standard t=1 rule."""
import argparse
from collections import defaultdict

def compositions(n, k=3):
    if k == 1:
        yield (n,)
        return
    for a in range(1, n-k+2):
        for rest in compositions(n-a, k-1):
            yield (a,) + rest

def direct_traces(runs):
    word=[]
    for s,d in runs: word += [0]*s+[1]*d
    q=len(word); E=[[0]*(q+1) for _ in range(q+1)]
    for j,b in enumerate(word):
        if b:
            for i in range(j): E[i][j]=E[j][i]=2
        E[j][q]=E[q][j]=1
    P=[[int(i==j) for j in range(q+1)] for i in range(q+1)]
    out=[]
    for _ in range(5):
        P=[[sum(P[i][k]*E[k][j] for k in range(q+1)) for j in range(q+1)] for i in range(q+1)]
        out.append(sum(P[i][i] for i in range(q+1)))
    return out

def fifth(runs):
    word=[]
    for s,d in runs: word += [0]*s+[1]*d
    q=len(word); adj=[[] for _ in range(q)]
    for j,b in enumerate(word):
        if b:
            for i in range(j): adj[i].append(j); adj[j].append(i)
    def mul(v):
        out=[0]*q
        for i,ns in enumerate(adj):
            if v[i]:
                for j in ns: out[j]+=v[i]
        return out
    one=[1]*q
    a1=mul(one); a2=mul(a1); a3=mul(a2)
    m1=2*sum(a1); m3=8*sum(a3)
    tr5=0
    for start in range(q):
        v=[0]*q; v[start]=1
        for _ in range(5): v=mul(v)
        tr5 += v[start]
    return 32*tr5+5*m3+5*q*m1

def sig(S,D,u,v,w,x,y,z):
    delta=int(u==1); eps=0
    M1=v*x+w*(x+y); M2=v*x*x+w*(x+y)*(x+y)
    T1=v*v*x+w*w*(x+y)+2*v*w*x
    T2=v*v*x*x+w*w*(x+y)*(x+y)+2*v*w*x*x
    W=(4*D+1)*T1-2*T2
    R=(x+1)*v*y*w*z if delta else (u-1)*x*v*w*y*z
    return S,D,delta,eps,M1,M2,W,R

def main(N):
    groups=defaultdict(list); total=0
    for S in range(3,N+1):
        for D in range(3,N+1):
            for u,v,w in compositions(S):
                for x,y,z in compositions(D):
                    total+=1
                    runs=((u,x),(v,y),(w,z))
                    groups[sig(S,D,u,v,w,x,y,z)].append((runs,fifth(runs)))
    classes=[g for g in groups.values() if len(g)>1]
    pairs=sum(len(g)*(len(g)-1)//2 for g in classes)
    equal=0; separated=0
    for g in classes:
        for i in range(len(g)):
            for j in range(i+1,len(g)):
                if g[i][1]==g[j][1]: equal+=1
                else: separated+=1
    a=((2,2),(6,6),(3,2)); b=((3,3),(6,6),(2,1))
    ta=[0,994,19716,612818,16284860]
    tb=[0,994,19716,612818,16250300]
    assert direct_traces(a)==ta and direct_traces(b)==tb
    print(f"compositions={total}; collision classes={len(classes)}; pairs={pairs}; separated={separated}; equal_fifth={equal}")
    print("example traces:",ta,tb)

if __name__=="__main__":
    p=argparse.ArgumentParser(); p.add_argument("--max",type=int,default=18); main(p.parse_args().max)
