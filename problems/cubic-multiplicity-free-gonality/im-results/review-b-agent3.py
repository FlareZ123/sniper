#!/usr/bin/env python3
"""Exact independent reduced-Laplacian lattice verifier (no firing search)."""
from itertools import combinations_with_replacement
from collections import defaultdict, Counter
from fractions import Fraction
from math import lcm
EDGES=[(0,3),(0,4),(0,8),(1,6),(1,7),(1,9),(2,5),(2,10),(2,11),(3,7),(3,8),(4,5),(4,6),(5,10),(6,8),(7,9),(9,11),(10,11)]
def inverse(M):
    n=len(M)
    T=[[Fraction(x) for x in row]+[Fraction(i==j) for j in range(n)] for i,row in enumerate(M)]
    det=Fraction(1)
    for i in range(n):
        k=next(k for k in range(i,n) if T[k][i])
        if k!=i: T[i],T[k]=T[k],T[i];det=-det
        a=T[i][i];det*=a;T[i]=[x/a for x in T[i]]
        for k in range(n):
            if k!=i:
                a=T[k][i];T[k]=[x-a*y for x,y in zip(T[k],T[i])]
    return det,[row[n:] for row in T]
def group(n,edges,d):
    assert len(set(tuple(sorted(e)) for e in edges))==len(edges)
    A=[[0]*n for _ in range(n)]
    for u,v in edges:
        assert 0<=u<n and 0<=v<n and u!=v
        A[u][u]+=1;A[v][v]+=1;A[u][v]-=1;A[v][u]-=1
    assert all(A[i][i]==3 for i in range(n))
    det,inv=inverse([row[:-1] for row in A[:-1]])
    assert det.denominator==1 and det>0
    assert all(sum(A[i][k]*inv[k][j] for k in range(n-1))==(i==j) for i in range(n-1) for j in range(n-1))
    mod=lcm(*(x.denominator for row in inv for x in row))
    K=[tuple(int(inv[i][j]*mod)%mod for i in range(n-1)) for j in range(n-1)]+[(0,)*(n-1)]
    classes=defaultdict(list)
    for D in combinations_with_replacement(range(n),d):
        key=tuple(sum(K[v][i] for v in D)%mod for i in range(n-1))
        classes[key].append(D)
    winning=[C for C in classes.values() if len(set(v for D in C for v in D))==n]
    binary=sum(len(set(D))==d for C in winning for D in C)
    print("degree",d,"det",det,"mod",mod,"divisors",sum(map(len,classes.values())),"classes",len(classes),"sizes",sorted(Counter(map(len,classes.values())).items()),"positive classes",len(winning),"binary winners",binary)
    return winning,binary
if __name__=="__main__":
    W3,b3=group(12,EDGES,3)
    W4,b4=group(12,EDGES,4)
    W5,b5=group(12,EDGES,5)
    assert not W3
    assert len(W4)==1 and not b4
    assert sorted(W4[0])==sorted([(6,8,8,8),(0,3,6,6),(1,4,4,7),(4,5,9,9),(5,5,9,11),(2,10,11,11)])
    assert len(W5)==44 and b5==48
    assert any((0,1,2,7,10) in C for C in W5)
