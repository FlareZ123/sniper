#!/usr/bin/env python3
"""Exact scaled Taylor residual diagnostics for arbitrary weighted degree two."""
from functools import lru_cache
from math import comb

H=36
C=tuple(2**h for h in range(H+1))
B=(0,)+C[1:]
A=(0,0)+C[2:]
ONE=(1,)+(0,)*H

def mul(x,y):
    return tuple(sum(comb(h,k)*x[k]*y[h-k] for k in range(h+1)) for h in range(H+1))

@lru_cache(None)
def power(which,k):
    if k==0: return ONE
    return mul(which,power(which,k-1))

@lru_cache(None)
def G(n,m,r):
    assert 0<=r<=min(m,n-m) and (m-r)%2==0
    return mul(mul(power(A,(m-r)//2),power(B,r)),power(C,(n-m-r)//2))

@lru_cache(None)
def W2(n,m):
    # Twice the factorial-scaled coefficients of Q(m,0), m odd.
    assert m%2==1 and min(m,n-m)>=3
    X,Y=G(n,m-1,0),G(n,m-1,2)
    W=[0]
    for h in range(H): W.append((n-m)*W[-1]+m*(X[h]+Y[h]))
    M,Z=G(n,m,1),G(n,m,3)
    # D0 = G(n,m+1,2)-G(n,m+1,0).
    F0,F2=G(n,m+1,0),G(n,m+1,2)
    for h in range(H+1):
        assert 0<=W[h]<=2*M[h]
        assert 5*M[h]-Z[h]-(F2[h]-F0[h])<=2*W[h]<=5*M[h]-Z[h]
    return tuple(W)

def feasible(n,m,k,D):
    if m in (0,n): return k==0
    if min(m,n-m)==1: return k==D
    return 0<=k<=D*min(m,n-m)

@lru_cache(None)
def Q4D(n,m,k,D):
    assert feasible(n,m,k,D),(n,m,k,D)
    if m%2==1 and k<D:
        W=W2(n,m); M=G(n,m,1)
        return tuple(2*((D-k)*x+2*k*y) for x,y in zip(W,M))
    lower=m%2+2*((k-(m%2)*D)//(2*D))
    j=k-lower*D
    X=G(n,m,lower)
    if j==0: return tuple(4*D*x for x in X)
    Y=G(n,m,lower+2)
    return tuple(2*((2*D-j)*x+j*y) for x,y in zip(X,Y))

def histograms(m,D):
    def go(left,i,counts):
        if i==D: yield counts+(left,); return
        for c in range(left+1): yield from go(left-c,i+1,counts+(c,))
    yield from go(m,0,())

def main():
    cases=coeffs=0
    for n in range(4,13,2):
        for D in (2,3,4,6):
            for m in range(1,n+1):
                for counts in histograms(m,D):
                    k=sum(i*c for i,c in enumerate(counts))
                    if not feasible(n,m,k,D): continue
                    if any(c and not feasible(n,m-1,k+D-2*i,D) for i,c in enumerate(counts)): continue
                    Q=Q4D(n,m,k,D)
                    child=[(c*(D+i),Q4D(n,m-1,k+D-2*i,D)) for i,c in enumerate(counts) if c]
                    I=D*(n-m)-k
                    for h in range(H):
                        R=I*Q[h]+sum(w*S[h] for w,S in child)-D*Q[h+1]
                        assert R>=0,(n,m,D,counts,k,h,R)
                        coeffs+=1
                    cases+=1
    print(f'PASS: {cases} feasible rational boundary-weight histograms, {coeffs} exact scaled Taylor residual inequalities through degree {H-1}.')

if __name__=='__main__': main()
