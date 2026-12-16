#!/usr/bin/env python3
"""Exact arithmetic replay of permutation packing at KG(13,5)."""
from fractions import Fraction as Q
from math import comb
from itertools import combinations

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def harmonics(n,k):
    w=[C(k,j)*C(n-k,k-j) for j in range(k+1)]
    ps=[]
    for i in range(k+1):
        p=[Q(C(j,i)) for j in range(k+1)]
        for v in ps:
            h=sum(x*a*b for x,a,b in zip(w,p,v))/sum(x*a*a for x,a in zip(w,v))
            p=[a-h*b for a,b in zip(p,v)]
        ps.append(p)
    return [[x/p[-1] for x in p] for p in ps]

N=1287
assert C(13,5)==N and C(12,4)==495
assert 36*23*(N-23)>792*N
assert all(56*u-2*(u*u//4)>792 for u in range(17,23))
h=harmonics(12,5)[5]
c=[0,0,1,5,15,0]
assert all(c[j]<=Q(15,2)-Q(105,2)*h[j]+45*(j==5) for j in range(6))
assert all(Q(400*t,t-1)-20>Q(15*t,2)+45 for t in range(21,46))
H=harmonics(13,5)
assert all((j==1)>=Q(7,33)+Q(400,33)*H[3][j]+4*H[4][j]+Q(56,3)*H[5][j]-35*(j==5) for j in range(1,6))
assert 13*C(12,4)*C(8,4)==3*150150
colex=sorted(sum(1<<j for j in S) for S in combinations(range(8),3))
for m in range(2,17):
    init=colex[:m-1]
    p=Q(0)
    for r in range(5,9):
        shadow=sum(any(s&a==s for a in init) for s in (sum(1<<j for j in S) for S in combinations(range(8),8-r)))
        p+=2*Q(C(12-r,4),N)*Q(shadow,C(8,r))
    assert p>=Q(925*m+2154,504504)
    print(m,p)
margin=[Q(925*(496-I)+2154*35,504504)+Q(2*I,N)+Q(I,150150)*max(Q(0),Q(7*(I-165),33))-1 for I in range(496)]
assert min(margin)==Q(11653,943800) and margin.index(min(margin))==181
print("PASS: near-star t>=46; star-forest exclusion margin",min(margin))
