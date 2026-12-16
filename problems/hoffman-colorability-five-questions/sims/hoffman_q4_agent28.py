#!/usr/bin/env python3
"""Independent exact standard-library check of Q4 and the minimum-eight claim."""
from itertools import combinations
from fractions import Fraction

def adj(n, edges):
    A=[[0]*n for _ in range(n)]
    for i,j in edges:
        A[i][j]=A[j][i]=1
    return A

def det(A):
    A=[list(map(Fraction,row)) for row in A]
    n=len(A); ans=Fraction(1)
    for i in range(n):
        p=next((j for j in range(i,n) if A[j][i]),None)
        if p is None: return 0
        if p!=i: A[p],A[i]=A[i],A[p]; ans=-ans
        v=A[i][i]; ans*=v
        for j in range(i+1,n):
            c=A[j][i]/v
            for k in range(i+1,n): A[j][k]-=c*A[i][k]
            A[j][i]=0
    assert ans.denominator==1
    return int(ans)

def shifted(A,c,d):
    return [[c*(i==j)+d*a for j,a in enumerate(row)] for i,row in enumerate(A)]

def is_pd(M):
    return all(det([r[:i] for r in M[:i]])>0 for i in range(1,len(M)+1))

def three_color(A,skip=-1):
    vs=[v for v in range(len(A)) if v!=skip]
    vs.sort(key=lambda i:-sum(A[i]))
    colors={}
    def go(t):
        if t==len(vs): return True
        v=vs[t]
        for c in range(3):
            if any(A[u][v] and a==c for u,a in colors.items()):continue
            colors[v]=c
            if go(t+1):return True
            del colors[v]
        return False
    return go(0)

def check_core(H,G,fold):
    assert not three_color(H)
    assert all(three_color(H,v) for v in range(len(H)))
    for i in range(len(G)):
        for j in range(len(G)):
            if G[i][j]: assert H[fold[i]][fold[j]]

# Author A43 nine-vertex graph.
E=[tuple(map(int,e)) for e in '03 04 13 14 34 05 06 25 26 56 12'.split()]
H=adj(7,E)
fold=[i for i,m in enumerate([1,1,1,2,2,1,1]) for _ in range(m)]
G=[[H[a][b] for b in fold] for a in fold]
check_core(H,G,fold)
assert is_pd(shifted(H,16,-5)) and det(shifted(H,9,5))<0
assert is_pd(shifted(G,7,3)) and det(shifted(G,21,-5))<0
assert Fraction(21,5)/Fraction(7,3)>Fraction(16,5)/Fraction(9,5)
print('Q4 author witness n=9 PASS')

# A48 eight-vertex witness (extension has H as literal induced subgraph).
E=[tuple(map(int,e)) for e in '03 04 06 13 15 16 24 25 26 34 35 45'.split()]
H=adj(7,E)
G=adj(8,E+[(7,i) for i in [2,3,4]])
check_core(H,G,list(range(7))+[5])
assert is_pd(shifted(H,18,-5)) and det(shifted(H,9,4))<0
assert is_pd(shifted(G,23,10)) and det(shifted(G,39,-10))<0
assert Fraction(39,10)/Fraction(23,10)>Fraction(18,5)/Fraction(9,4)
print('Q4 A48 witness n=8 PASS')

# For every retract extension of W5 by a single vertex, find a rational
# certificate h(G)<3 (lambda<2a, nu>a). Not reliant on orbit enumeration.
E=[(0,i) for i in range(1,6)]+[(i,i%5+1) for i in range(1,6)]
W=adj(6,E)
sets=set()
for row in W:
    ns=[i for i,v in enumerate(row) if v]
    for t in range(1,len(ns)+1):sets.update(combinations(ns,t))
assert len(sets)==42
certs=[]
for S in sorted(sets):
    G=adj(7,E+[(6,i) for i in S]); cert=None
    for a in range(165,250):
        if det(shifted(G,a,100))<0 and is_pd(shifted(G,2*a,-100)):
            cert=a;break
    assert cert is not None, S
    certs.append(cert)
print('W5: all',len(sets),'nonempty retract neighbor sets PASS, a*100 range',min(certs),max(certs))
