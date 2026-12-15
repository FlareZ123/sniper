"""Exact finite checks of full categorical marks, including initial births.
Also verifies deterministic degree cancellation for all roots in small permutations.
"""
from itertools import permutations, product
from collections import Counter
from math import factorial

def marks_indicators(marks,K,N,deadline):
    out=[]
    for i in range(1,N+1):
        d=deadline[i-1]
        if i<=K:
            out.append(int(i not in marks[:max(0,d-K)]))
        else:
            c=marks[i-K-1]
            out.append(int(c!=0 and c not in marks[i-K:d-K]))
    return tuple(out)

histchecks=lipchecks=degreechecks=0
for N in range(2,8):
    for K in range(1,min(4,N-1)+1):
        deadlines=[tuple(min(2*i-sigma,N) for i in range(1,N+1)) for sigma in (0,1)]
        deadlines.append(tuple(min(N,i+(i%3)) for i in range(1,N+1)))
        for ds in deadlines:
            h1=Counter()
            for p in permutations(range(N)):
                z=tuple(int(sum(v<p[i-1] for v in p[:ds[i-1]])<K)
                        for i in range(1,N+1))
                h1[z]+=1
            h2=Counter()
            for marks in product(range(K+1),repeat=N-K):
                weight=factorial(K)
                for j,m in enumerate(marks,K+1):
                    if m==0:weight*=j-K
                val=marks_indicators(marks,K,N,ds)
                h2[val]+=weight
                for j,m in enumerate(marks):
                    for c in range(K+1):
                        altered=marks[:j]+(c,)+marks[j+1:]
                        val2=marks_indicators(altered,K,N,ds)
                        # Hamming bound implies every deterministic subset bound.
                        assert sum(a!=b for a,b in zip(val,val2))<=(2 if m==0 or c==0 else 3)
                        lipchecks+=1
            assert h1==h2,(N,K,ds,h1,h2)
            histchecks+=1
for n in range(2,8):
    for p in permutations(range(n)):
        for K in range(1,n):
            adj=[set() for _ in p]
            for v in range(n):
                old=sorted((u for u in range(n) if p[u]<p[v]),
                           key=lambda u:(abs(u-v),u))
                for u in old[:K]:
                    adj[u].add(v);adj[v].add(u)
            for v in range(n):
                E=A=0
                for side in (-1,1):
                    ray=list(range(v+side,n if side>0 else -1,side))
                    for i,u in enumerate(ray,1):
                        d=min(2*i-int(side>0),len(ray))
                        eligible=sum(p[w]<p[u] for w in ray[:d])<K
                        E+=eligible
                        A+=eligible and p[u]<p[v]
                assert A>=min(K,p[v])
                assert len(adj[v])==E-A+min(K,p[v])
                assert len(adj[v])<=E
                if p[v]<=K:assert len(adj[v])==E
                degreechecks+=1
print("PASS: full joint indicator histograms",histchecks)
print("PASS: full indicator-vector single-mark Hamming bounds",lipchecks)
print("PASS: exact degree cancellation",degreechecks)
