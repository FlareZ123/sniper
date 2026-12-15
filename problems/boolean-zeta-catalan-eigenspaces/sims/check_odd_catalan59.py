#!/usr/bin/env python3
"""Exact rational diagnostics for the all-degree odd Catalan proof.
No numerical eigenvalues, external packages, or finite-degree extrapolation.
The manuscript proves the unbounded theorem; these are finite cross-checks.
"""
import argparse
from fractions import Fraction as F
from math import comb, factorial as fac

def moments(n):
    """2 tan(sqrt(z)/2)/sqrt(z), by dividing the sine and cosine series."""
    c = [F((-1)**r, 4**r * fac(2*r)) for r in range(n+1)]
    s = [F((-1)**r, 4**r * fac(2*r+1)) for r in range(n+1)]
    t = []
    for r in range(n+1):
        t.append(s[r] - sum(c[h] * t[r-h] for h in range(1, r+1)))
    return t

def a(j, r):
    """2**r times the r-th derivative of Legendre P_j at 1."""
    return F(fac(j+r), fac(j-r)*fac(r)) if 0 <= r <= j else F(0)

def pade_p(j, h):
    return (-1)**(j-h) * F(fac(2*j), fac(4*j)) * a(2*j, 2*h) if 0 <= h <= j else F(0)

def pade_q(j, l):
    return 2 * (-1)**(j-l) * F(fac(2*j), fac(4*j)) * a(2*j, 2*l-1) if 1 <= l <= j else F(0)

def norm(j):
    return F(fac(2*j)**2, (4*j+1)*fac(4*j)**2)

def product(A, B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]

def check_racah(n):
    w = [F(fac(n-r), fac(n+r+1)) for r in range(n+1)]
    C = [[sum((-1)**r*w[r]*a(i,r)*a(j,r) for r in range(min(i,j)+1))
          for j in range(n+1)] for i in range(n+1)]
    # C W C = W^{-1}, W=diag(2i+1). Exactly the isometry of the proof.
    CW = [[C[i][j]*(2*j+1) for j in range(n+1)] for i in range(n+1)]
    assert product(CW,C) == [[F(i==j,2*i+1) for j in range(n+1)] for i in range(n+1)]
    # Independent check of the weighted tridiagonal eigenfunction identity.
    for x in range(n+1):
        b = F((x+1)*(n-x)*(n+x+2),2*(2*x+1))
        d = F(x*((n+1)**2-x*x),2*(2*x+1))
        for i in range(n+1):
            v = C[i][x]
            L = (b*(C[i][x+1]-v) if x<n else 0)+(d*(C[i][x-1]-v) if x>0 else 0)
            assert L == -i*(i+1)*v
    return C

def positive_block_odd_coordinates(m):
    """One odd coefficient from every reversal pair; no square roots."""
    powers = list(range(1,m+1,2))
    def H(i,j):
        return (comb(j,i) if i<=j else 0)+(comb(m-j,m-i) if i>=j else 0)
    return [[F(H(i,j)+H(i,m-j)) for j in powers] for i in powers]

def check_degree(k, tau, C):
    m=4*k+1; n=2*k; d=n+1
    A=positive_block_odd_coordinates(m)
    T=[[(-1)**(i+j-n)*tau[i+j-n]*F(fac(2*j+1),fac(m-2*i-1))
        if i+j>=n else F(0) for j in range(d)] for i in range(d)]
    # Exact operator relation on the literal Pascal positive block.
    assert product(T,[[A[i][j]+(i==j) for j in range(d)] for i in range(d)]) == [
        [2*(A[i][j]-(i==j)) for j in range(d)] for i in range(d)]
    aa=[F(fac(n-2*l+1),fac(n+2*l)) for l in range(1,k+1)]
    bb=[F(fac(n-2*h),fac(n+2*h+1)) for h in range(k+1)]
    S=[[tau[h+j]+sum(aa[l-1]*tau[h-l]*tau[j-l] for l in range(1,min(h,j)+1))
        -(bb[h] if h==j else 0) for j in range(k+1)] for h in range(k+1)]
    P=[[pade_p(j,h) for j in range(k+1)] for h in range(k+1)]
    G=product(list(map(list,zip(*P))),product(S,P))
    for i in range(k+1):
        for j in range(k+1):
            scale=(-1)**(i+j)*F(fac(2*i)*fac(2*j),fac(4*i)*fac(4*j))
            odd=sum(F(fac(n-r),fac(n+r+1))*a(2*i,r)*a(2*j,r)
                    for r in range(1,min(2*i,2*j)+1,2))
            assert G[i][j] == (norm(i) if i==j else 0)+scale*(-C[2*i][2*j]+3*odd)
    # Direct exact LDL positivity for this finite dimension, independent of the inequality.
    R=[row[:] for row in S]
    for i in range(k+1):
        assert R[i][i]>0, (m,i,R[i][i])
        for j in range(i+1,k+1):
            for h in range(i+1,k+1):
                R[j][h]-=R[j][i]*R[i][h]/R[i][i]
    print('positive block',m,'exact Schur/Legendre/LDL PASS',flush=True)

def main(kmax):
    tau=moments(2*kmax)
    for j in range(kmax+1):
        for r in range(j+1):
            assert sum(pade_p(j,h)*tau[h+r] for h in range(j+1)) == (norm(j) if r==j else 0)
        for l in range(1,j+1):
            assert sum(pade_p(j,h)*tau[h-l] for h in range(l,j+1)) == pade_q(j,l)
    print('exact Padé moment orthogonality and second-kind coefficients PASS')
    for n in range(2*kmax+1):
        C=check_racah(n)
        if n>0 and n%2==0:
            check_degree(n//2,tau,C)
    print('all Racah isometries through n =',2*kmax,'PASS')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-k',type=int,default=10)
    main(ap.parse_args().max_k)
