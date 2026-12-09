"""Exact Newton-basis regressions; c=1 is sufficient by homogeneity.
No external dependencies. The proofs are all-order; this is a finite check.
"""
from itertools import combinations, permutations
from collections import defaultdict
from fractions import Fraction
from math import factorial

ONE={(0,0):1}
ZERO={}

def mul(p,q):
    z=defaultdict(int)
    for (i,j),v in p.items():
        for (u,w),t in q.items():
            z[i+u,j+w]+=v*t
    return {k:v for k,v in z.items() if v}

def add(p,q,sgn=1):
    z=p.copy()
    for k,v in q.items():
        z[k]=z.get(k,0)+sgn*v
        if not z[k]: del z[k]
    return z

def det(M):
    d=len(M); z={}
    for p in permutations(range(d)):
        t=ONE
        for i,j in enumerate(p): t=mul(t,M[i][j])
        z=add(z,t,(-1)**sum(p[i]>p[j] for i in range(d) for j in range(i+1,d)))
    return z

def row(n,k,d):
    if n==0: return ONE
    p={(1,0):1}
    for i in range(1,n): p=mul(p,{(1,0):1,(0,1):1,(0,0):k*n+d*i})
    return p

def newton(values):
    for i in range(len(values)):
        assert all(v>=0 for v in values[0].values()), ('negative Newton coefficient',i,values[0])
        values=[add(values[j+1],values[j],-1) for j in range(len(values)-1)]

def hankel_minor(I,J,k,normalized=False):
    if normalized:
        def connected(n):
            return {(0,0):Fraction(row(n+1,k,1).get((1,0),0),factorial(n))}
        return det([[connected(i+j) for j in J] for i in I])
    return det([[row(i+j,k,1) for j in J] for i in I])

def triangle_minor(I,J,k,d):
    def ent(n,j):
        return {(0,v):a for (u,v),a in row(n,k,d).items() if u==j}
    return det([[ent(i,j) for j in J] for i in I])

if __name__=='__main__':
    h=t=0
    for s in (1,2,3):
        for I in combinations(range(4),s):
            for J in combinations(range(4),s):
                degree=sum(I)+sum(J)
                for normalized in (False,True):
                    newton([hankel_minor(I,J,k,normalized) for k in range(degree+1)])
                    h+=1
    for d in (1,2):
        for s in (1,2,3,4):
            for I in combinations(range(5),s):
                for J in combinations(range(5),s):
                    degree=sum(I)-sum(J)
                    if degree<0: continue
                    newton([triangle_minor(I,J,k,d) for k in range(degree+1)])
                    t+=1
    print('Hankel minors (raw and normalized connected):',h)
    print('Triangle minors (two differences):',t)
