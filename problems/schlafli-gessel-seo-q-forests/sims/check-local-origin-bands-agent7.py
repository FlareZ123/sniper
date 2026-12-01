#!/usr/bin/env python3
"""Exact replay of leading two total-degree bands for mixed q-SGS."""
from fractions import Fraction as Q
from itertools import permutations
from math import comb, factorial, prod
from random import Random

def mul(a,b,N):
    z=[0]*(N+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:N-i+1]):
                if y: z[i+j]+=x*y
    return z

def moment(n,A,B,N):
    z=[1]+[0]*N
    for i in range(1,n):
        f=[comb(i,k) if k<=i else 0 for k in range(N+1)]
        for k in range(1,N+1):
            f[k] += A*sum(comb(j,k-1) for j in range(i) if j>=k-1)
            f[k] += B*sum(comb(j,k-1) for j in range(i,n) if j>=k-1)
        z=mul(z,f,N)
    return z

def direct(I,J,A,B,N):
    m=len(I)
    M={n:moment(n,A,B,N) for n in {i+j for i in I for j in J}}
    out=[0]*(N+1)
    for pi in permutations(range(m)):
        sign=(-1)**sum(pi[i]>pi[j] for i in range(m) for j in range(i+1,m))
        t=[sign]+[0]*N
        for i,j in enumerate(pi): t=mul(t,M[I[i]+J[j]],N)
        out=[x+y for x,y in zip(out,t)]
    return out

def vd(I):
    return prod(j-i for k,i in enumerate(I) for j in I[k+1:])

def predicted(I,J,A,B):
    m=len(I); c=comb(m,2); T=m*(m-1)*(m-2)//3
    C=1+A+B
    D=Q(A*A+A+B*B-B,2)
    E=-Q(A*A+A*B+A+B*B-B,2)
    F=Q(A**3+A*A*B+A*B*B+B**3,2)+Q(3*A*A-3*B*B+A+B,4)
    R=sum(comb(i,2) for i in (*I,*J)); u=sum(I); v=sum(J)
    L=Q(vd(I)*vd(J),prod(factorial(k) for k in range(m)))*C**c
    N=L*(C*R-Q(c,2)+Q(c)*D/C+Q(T)*F/C**2-Q(T)*E**2/C**3+Q(m-1)*E*(u+v)/C+Q(C*u*v,m))
    return L,N

def run():
    tests=0
    rng=Random(7120261201)
    for m in range(2,7):
        for z in range(20):
            I=tuple(sorted(rng.sample(range(0,m+5),m)))
            J=tuple(sorted(rng.sample(range(0,m+5),m)))
            A,B=rng.randint(-3,6),rng.randint(-3,6)
            if 1+A+B==0: A+=1
            c=comb(m,2); got=direct(I,J,A,B,c+1)
            L,N=predicted(I,J,A,B)
            assert got==[0]*c+[L,N], (I,J,A,B,got,L,N)
            tests+=1
    for m in range(2,6):
        for A,B in [(0,0),(1,0),(0,1),(1,1),(2,3)]:
            I=J=tuple(range(m)); c=comb(m,2)
            assert direct(I,J,A,B,c+1)==[0]*c+list(predicted(I,J,A,B))
            tests+=1
    print(f'PASS {tests} exact arbitrary-gap and consecutive cases')

if __name__=='__main__': run()
