#!/usr/bin/env python3
"""Literal prefix-swap complement partition diagnostic; no dependencies."""
from itertools import combinations
from random import Random
from math import comb
import argparse

def complexity(A, r, k):
    m=r*k-1
    S=set(A)
    counts=[sum((i+j)%m in S for j in range(r)) for i in range(m)]
    return sum(max(c-1,0) for c in counts) if m in S else counts.count(0)

def balanced_witnesses(A, r, k):
    q=r-1; m=r*k-1; A=set(A)
    pts=[i for i in range(m) if i not in A]
    if m not in A: pts.append(m)
    assert len(pts)==q*k
    marks=[int(i!=m and all((i+j)%m not in A for j in range(r))) for i in pts]
    colors=[list(range(q)) for _ in range(k)]
    D=[sum(marks[j*q+i] for j in range(k)) for i in range(q)]
    h=(sum(D)+q-1)//q
    swaps=0
    while max(D)>h:
        a=next(i for i in range(q) if D[i]>h)
        b=next(i for i in range(q) if D[i]<h)
        d=min(D[a]-h,h-D[b])
        s=0
        for j in range(k):
            c=colors[j]; s+=marks[j*q+c.index(a)]-marks[j*q+c.index(b)]
            if s==d:
                for t in range(j+1):
                    c=colors[t]; u,v=c.index(a),c.index(b); c[u],c[v]=c[v],c[u]
                break
        else: raise AssertionError('no prefix')
        D[a]-=d; D[b]+=d; swaps+=1
    assert swaps<=q-1
    cuts=sum(colors[i]!=colors[i-1] for i in range(1,k))
    assert cuts<=swaps
    B=[set() for _ in range(q)]; d0=[0]*q
    for j in range(k):
        for i in range(q):
            c=colors[j][i]; B[c].add(pts[j*q+i]); d0[c]+=marks[j*q+i]
    assert D==d0 and max(D)<=h
    assert all(len(W)==k for W in B)
    assert set.union(*B)==set(range(m+1))-A
    assert sum(map(len,B))==len(set.union(*B))
    x=complexity(A,r,k)
    for i,W in enumerate(B):
        pos=sum(max(sum((t+j)%m in W for j in range(r))-1,0) for t in range(m))
        assert pos<=D[i]+q*(cuts+1),(r,k,A,W,pos,D[i],cuts)
        assert complexity(W,r,k)<=(x+q-1)//q+q*q,(r,k,A,W,x)
    return swaps,cuts

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--seed',type=int,default=8016); parser.add_argument('--samples',type=int,default=1000); args=parser.parse_args()
    rng=Random(args.seed); total=0; swaps=0; maxcuts=0; exhaustive=0
    for r in range(3,10):
        for k in range(2,10):
            n=r*k
            if comb(n,k)<=4000:
                tests=combinations(range(n),k); exhaustive+=1
            else:
                tests=(rng.sample(range(n),k) for _ in range(args.samples))
            for A in tests:
                s,c=balanced_witnesses(A,r,k);total+=1;swaps+=s;maxcuts=max(c,maxcuts)
    print(f'PASS {total} targets, {exhaustive} exhaustive parameter cases, {swaps} prefix swaps, maximum {maxcuts} cuts; seed={args.seed}')

if __name__=='__main__': main()
