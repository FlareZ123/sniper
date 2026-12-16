#!/usr/bin/env python3
"""Literal finite replay of the conductor <=2m interval classification.
The proofs of the universal cutoffs and catenary chains are in the manuscript.
The small-parameter regression is diagnostic, not used as a proof premise.
"""
from collections import defaultdict
from itertools import combinations_with_replacement
import argparse


def prediction(m,k,s):
    if k==m-1 or s>=m or s>k:return 1,2,3
    h,r=divmod(k,s);g=m-k-1
    if (h+1)*s>=m:return 1,2,3
    if s<=g:return 2,3,4
    i=m-(h+1)*s
    assert 1<=i<=r
    if h>=2:return 1,2,3
    A=2*r-s-i
    return (2 if 3*r<=s+2*i-2 else 1,3 if A<i-1 else 2,4 if A<0 else 3)


def literal(m,k,s,X,N):
    # Membership by ordinary additive closure of the given generator list.
    G=[False]*(X+N*s+2*m+1);G[0]=True
    for p in range(1,len(G)):
        G[p]=any(G[p-a] for a in range(m,min(m+k,p)+1))
    S=[[False]*(X+1) for _ in range(N+1)];S[0][0]=True
    atoms=[[] for _ in range(N+1)]
    for x in range(1,X+1):
        yes=G[x]
        for n in range(1,N+1):
            yes=yes and G[x+n*s];S[n][x]=yes
            if yes and not any(S[i][y] and S[n-i][x-y]
                for i in range(1,n) for y in range(m,x-m+1)):
                atoms[n].append(x)
    L=[[0]*(X+1) for _ in range(N+1)];L[0][0]=1
    for n in range(1,N+1):
        for j in range(1,n+1):
            for p in atoms[j]:
                for x in range(p,X+1):
                    L[n][x]|=L[n-j][x-p]<<1
    delta=set();mu=0
    for row in L[1:]:
        for v in row:
            if not v:continue
            ks=[i for i in range(1,N+1) if v>>i&1]
            mu=max(mu,min(ks));delta.update(b-a for a,b in zip(ks,ks[1:]))
    return max(delta,default=0),mu,atoms,L


def catenary_height4(X,atoms):
    # Literal all unordered factorizations of targets of height 4.
    # Edges of distance <=3: both lengths <=3, or shared atom.
    words=defaultdict(list)
    for t in range(2,5):
        for a in combinations_with_replacement(range(1,5),t):
            if sum(a)!=4:continue
            def rec(j,word,x,lower):
                if j==t:
                    words[x].append(tuple(word));return
                for p in atoms[a[j]]:
                    if j and a[j]==a[j-1] and p<lower:continue
                    if x+p>X:break
                    rec(j+1,word+[(p,a[j])],x+p,p)
            rec(0,[],0,0)
    maxc=3
    for x,W in words.items():
        if len(W)<2:continue
        par=list(range(len(W)))
        def root(i):
            while i!=par[i]:par[i]=par[par[i]];i=par[i]
            return i
        def join(i,j):par[root(i)]=root(j)
        seen={};short=None
        for i,w in enumerate(W):
            if len(w)<=3:
                if short is not None:join(i,short)
                short=i
            for a in set(w):
                if a in seen:join(i,seen[a])
                seen[a]=i
        if len({root(i) for i in range(len(W))})>1:maxc=4
    return maxc,len(words)


def main():
    arg=argparse.ArgumentParser();arg.add_argument('--max-m',type=int,default=12);args=arg.parse_args()
    count=0;directc=0;targets=0;regimes=defaultdict(int)
    for m in range(2,args.max_m+1):
        for k in range(m//2,m):
            C=m*((m-2)//k+1)
            if C>2*m:continue
            for s in range(1,C):
                if s%m<=(s//m)*k:continue
                M,mu,c=prediction(m,k,s)
                # Explicit gap and min-length witnesses are below 4m+i and
                # height <=2 floor(k/s)+2; include height 4 for c checks.
                X=6*m;N=max(4,2*(k//s)+2)
                d0,mu0,atoms,L=literal(m,k,s,X,N)
                assert (M,mu)==(d0,mu0),(m,k,s,M,mu,d0,mu0)
                h,r=divmod(k,s);i=m-(h+1)*s
                if h==1 and 1<=i<=r and k<m-1:
                    c0,num=catenary_height4(X,atoms)
                    assert c==c0,(m,k,s,c,c0)
                    directc+=1;targets+=num
                count+=1;regimes[(M,mu,c)]+=1
    print('PASS',count,'literal parameter cases;',directc,'exact height-4 catenary replays;',targets,'targets; regimes',dict(regimes))

if __name__=='__main__':main()
