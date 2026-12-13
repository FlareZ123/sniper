#!/usr/bin/env python3
"""Independent tiny-instance all-P-pairs crosscheck and exact rank-54 replay."""
from itertools import combinations
from math import comb
from random import Random
import subprocess, sys
from pathlib import Path
exe=sys.argv[1] if len(sys.argv)>1 else './extend'

def paths(r):
    n=3*r+1
    for e in combinations(range(n),r):
        E=set(e);s=[0]
        for t in range(n):s.append(s[-1]+(t in E))
        yield s

def count_brute(r,u,q):
    X=list(paths(r)); n=3*r+1
    A=[i for i,s in enumerate(X) if any(3*k>t for t,k in enumerate(s))]
    H={i for i in A if all(2*u[t]+k>t for t,k in enumerate(X[i])) and any(k>=u[t] for t,k in enumerate(X[i]))}
    def p(i,j):return all(2*k+l<=t for t,(k,l) in enumerate(zip(X[i],X[j])))
    def neighbors(H):return {i for i in A if any(p(i,j) or p(j,i) for j in H)}
    N=neighbors(H);H1=H|{i for i in A if i not in N and 3*X[i][q]>q};N1=neighbors(H1)
    assert not (H&N or H1&N1)
    return [len(X),len(A),len(H),len(N),len(H1),len(N1)]

def replay(r,u,q):
    p=subprocess.run([exe,str(r),str(q),'exact'],input=' '.join(map(str,u)),text=True,check=True,capture_output=True)
    return list(map(int,p.stdout.split()))

rng=Random(93)
for r in range(1,5):
    n=3*r+1
    for _ in range(4):
        u=[min(r+1,t//3+1+rng.randrange(3)) for t in range(n+1)]
        u[0]=1;u[n]=r+1;q=rng.randrange(1,n)
        assert replay(r,u,q)==count_brute(r,u,q),(r,u,q)
print('16 literal all-pairs checks passed')
r=54;n=163;u=list(map(int,Path(__file__).with_name('extended_support_agent93_r54.txt').read_text().split()))
assert len(u)==n+1 and all(3*k>t for t,k in enumerate(u))
V,A,H,N,H1,N1=replay(r,u,5);U=V-comb(n-2,r)
assert V==comb(n,r) and A==V-V//(r+1)
assert 3*A+H1-N1-6*U==11037886538113995770256878518214558998961
print('V,A,H,N,H1,N1,U=',V,A,H,N,H1,N1,U)
print('strict gap6=',3*A+H1-N1-6*U)
