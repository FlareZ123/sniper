#!/usr/bin/env python3
"""Exact rank certificates for deficit 2; partial-fraction check by direct DP."""
import random
from collections import Counter
from math import comb

def rank(A,p):
    A=[list(row) for row in A]; k=0
    for j in range(len(A[0])):
        pivot=next((i for i in range(k,len(A)) if A[i][j]%p),None)
        if pivot is None: continue
        A[k],A[pivot]=A[pivot],A[k]
        A[k]=[x*pow(A[k][j],-1,p)%p for x in A[k]]
        for i in range(k+1,len(A)):
            c=A[i][j]; A[i]=[(a-c*b)%p for a,b in zip(A[i],A[k])]
        k+=1
    return k
p=47; w=25
W=lambda a:pow(w,a%23,p)
A=lambda a:W(a)*pow((1-W(a))%p,-1,p)%p
lg={pow(5,k,p):k for k in range(p-1)}
assert len(lg)==46 and W(1)!=1 and W(23)==1
assert rank([[((1+W(t*a))*pow((1-W(t*a))%p,-1,p))%p
              for a in range(1,12)] for t in range(1,12)],47)==11
assert rank([[lg[(1-W(t*a))*(1-W(-t*a))%p]%23
              for a in range(1,12)] for t in range(1,12)],23)==11

def partial(n):
    D={x:3-c for x,c in enumerate(n) if c<3}
    E={x:c-3 for x,c in enumerate(n) if c>3}
    result=0
    for x,d in D.items():
        C=1; L=Q=0
        for a,k in list(E.items())+[(a,-k) for a,k in D.items() if a!=x]:
            C=C*pow((1-W(a-x))%p,k,p)%p
            t=A(a-x); L=(L+k*t)%p; Q=(Q+k*t*t)%p
        h={1:2,2:11+2*L,3:-361+11*L+L*L-Q}[d]
        result=(result+W(16*x)*C*h)%p
    return result

def direct(n):
    dp=[1]+[0]*39
    for x,c in enumerate(n):
        for _ in range(c):
            for j in range(39,0,-1): dp[j]=(dp[j]+W(x)*dp[j-1])%p
    return dp[39]

rng=random.Random(25)
for d in range(1,9):
    for _ in range(100):
        D=Counter()
        while sum(D.values())<d:
            x=rng.randrange(23)
            if D[x]<3: D[x]+=1
        L=[x for x in range(23) if x not in D]
        E=Counter(rng.choice(L) for _ in range(9+d))
        n=[3-D[x]+E[x] for x in range(23)]
        assert sum(n)==78 and partial(n)==direct(n)
print("both rank-11 certificates and 800 exact coefficient comparisons PASS")
