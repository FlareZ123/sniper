#!/usr/bin/env python3
"""Exact polynomial replay of affine gamma leading Hankel determinants.
No external libraries. Unnormalized discrete mixing weights are allowed.
"""
from fractions import Fraction as F
from itertools import permutations, product, combinations
from math import comb, factorial

def rising(a,n):
    p=F(1)
    for i in range(n): p*=a+i
    return p

def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def det(A):
    n=len(A)
    out=[F(0)]
    for p in permutations(range(n)):
        f=[(-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))]
        for i,j in enumerate(p): f=mul(f,A[i][j])
        if len(out)<len(f):out.extend([0]*(len(f)-len(out)))
        for i,x in enumerate(f):out[i]+=x
    return out

def scalar_det(A): return det([[[x] for x in row] for row in A])[0]

def moment(alpha,law,n):
    return [rising(alpha,n)*comb(n,j)*sum(w*v**j for v,w in law) for j in range(n+1)]

def gram(alpha,law,m,s):
    beta=alpha+s
    D=[F(0)]*(m*s+m*(m-1)+1)
    columns=list(product(range(m),range(len(law))))
    for selected in combinations(columns,m):
        kk=[k for k,_ in selected]
        power=m*(m-1)-2*sum(kk)
        if power<0:continue
        vv=[law[v][0] for _,v in selected]
        A=[[0 if k>i else rising(beta+k,i-k)*v**(i-k)/factorial(i-k) for k,v in zip(kk,vv)] for i in range(m)]
        a=scalar_det(A)
        if a==0:continue
        f=[a*a]
        for (k,vindex),v in zip(selected,vv):
            c=law[vindex][1]*rising(alpha,s)*rising(beta,k)/factorial(k)
            f=mul(f,[c*comb(s+2*k,j)*v**j for j in range(s+2*k+1)])
        for j,x in enumerate(f):D[power+j]+=x
    c=1
    for i in range(m):c*=factorial(i)**2
    return [x*c for x in D]

count=0
for alpha in [F(1,3),F(1),F(5,2)]:
 for law in [[(F(0),F(9,10)),(F(1),F(1,10))],[(F(0),F(1)),(F(2),F(3)),(F(7),F(1,2))]]:
  for m in range(1,5):
   for s in range(3):
    M=[moment(alpha,law,n) for n in range(2*m+s-1)]
    d=det([[M[s+i+j] for j in range(m)] for i in range(m)])
    assert d==gram(alpha,law,m,s),(alpha,law,m,s)
    assert min(d)>=0
    count+=1
print('PASS',count,'exact gamma-Laguerre Gram identities')
assert det([[[0,1],[0,0,1]],[[10,2,2],[0,2,4,3]]])==[0,0,-8,2,1]
print('PASS exact basis minor obstruction -8 b^2 + 2 b^3 + b^4')
