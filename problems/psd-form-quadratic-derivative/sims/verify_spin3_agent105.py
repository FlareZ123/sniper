#!/usr/bin/env python3
"""Exact standard-library replay of the spin-3 positive sixth-moment lift."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product, combinations_with_replacement
N = 7
zero = (0,)*N

def add(*ps):
    z = defaultdict(F)
    for p in ps:
        for k, v in p.items(): z[k] += v
    return {k:v for k,v in z.items() if v}

def scale(p,c): return {k:c*v for k,v in p.items() if c*v}

def mul(p,q):
    z = defaultdict(F)
    for k,v in p.items():
        for l,w in q.items(): z[tuple(a+b for a,b in zip(k,l))] += v*w
    return {k:v for k,v in z.items() if v}

def power(p,n):
    q={zero:F(1)}
    for _ in range(n): q=mul(p,q)
    return q

def diff(p,i):
    z={}
    for k,v in p.items():
        if k[i]:
            l=list(k); l[i]-=1; z[tuple(l)]=k[i]*v
    return z

def evaluate(p,x):
    from math import prod
    return sum(v*prod(a**b for a,b in zip(x,k)) for k,v in p.items())

a,b,c,d,e,f,g = X = [{tuple(int(i==j) for j in range(N)):F(1)} for i in range(N)]
T0={(0,0,0):a,(1,1,1):b,(2,2,2):c,(0,0,1):d,(0,0,2):e,(0,1,1):f,(0,1,2):g,
    (0,2,2):scale(add(a,f),-1),(1,2,2):scale(add(b,d),-1),(1,1,2):scale(add(c,e),-1)}
T={(i,j,k):T0[tuple(sorted((i,j,k)))] for i,j,k in product(range(3),repeat=3)}
for i in range(3): assert not add(*(T[i,j,j] for j in range(3)))
Q={(i,j):add(*(mul(T[i,k,l],T[j,k,l]) for k,l in product(range(3),repeat=2))) for i,j in product(range(3),repeat=2)}
R=add(*(Q[i,i] for i in range(3)))
A=add(*(mul(Q[i,j],Q[j,i]) for i,j in product(range(3),repeat=2)))
B=add(*(mul(mul(Q[i,j],Q[j,k]),Q[k,i]) for i,j,k in product(range(3),repeat=3)))
G=[[diff(diff(R,i),j).get(zero,0)/2 for j in range(N)] for i in range(N)]
H=[[F(0) for _ in range(N)] for _ in range(N)]
for i,c0 in enumerate([F(2,5)]*3+[F(4,15)]*3+[F(1,6)]): H[i][i]=c0
for i,j in [(0,5),(1,3),(2,4)]: H[i][j]=H[j][i]=F(-1,5)
assert all(sum(G[i][k]*H[k][j] for k in range(N))==int(i==j) for i,j in product(range(N),repeat=2))

def lap(p): return add(*(scale(diff(diff(p,i),j),H[i][j]) for i,j in product(range(N),repeat=2) if H[i][j]))
R2=power(R,2)
assert lap(A)==scale(R,F(76,5))
assert lap(B)==add(scale(R2,2),scale(A,F(128,5)))
assert lap(mul(R,A))==add(scale(R2,F(76,5)),scale(A,30))
assert lap(power(R,3))==scale(R2,66)
assert scale(add(scale(R,3),scale(Q[2,2],-5)),2)==add(power(add(scale(a,2),scale(f,-1)),2),scale(power(f,2),15),power(add(scale(b,2),scale(d,-1)),2),scale(power(d,2),15),scale(power(add(c,scale(e,2)),2),4),scale(power(g,2),16))
D=[sum(sum(w)==0 for w in combinations_with_replacement(range(-3,4),d0))-sum(sum(w)==1 for w in combinations_with_replacement(range(-3,4),d0)) for d0 in range(7)]
assert D==[1,0,1,0,2,0,3]
seeds=[(0,0,0,0,0,0,1),(1,0,0,0,0,-1,0),(0,0,2,0,-1,0,0)]
M=[(F(1),evaluate(A,x)/evaluate(R,x)**2,evaluate(B,x)/evaluate(R,x)**3) for x in seeds]
assert M==[(1,F(1,3),F(1,9)),(1,F(1,2),F(1,4)),(1,F(11,25),F(29,125))]
det=(M[1][1]-M[0][1])*(M[2][2]-M[0][2])-(M[2][1]-M[0][1])*(M[1][2]-M[0][2])
assert det==F(2,375)
for t in [F(1,3),F(13,25)]:
    w=[3*(229-415*t)/440,4*(315*t-89)/495,25*(9*t+5)/792]
    assert all(v>0 for v in w)
    assert [sum(w[i]*M[i][j] for i in range(3)) for j in range(3)]==[1,(F(76,5)+30*t)/66,(2+F(128,5)*t)/66]
    print('endpoint',t,'weights',w)
print('PASS: trace-free tensor, inverse metric, 4 Laplacian identities, contraction SOS, 7 weight multiplicities, 3 independent seed moments, 6 endpoint equations and strict positivity')
