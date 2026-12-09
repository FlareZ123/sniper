#!/usr/bin/env python3
"""Exact certificate for the three-element one-hole Frobenius obstruction.
Python 3 + SymPy. Run in batches, e.g. python file.py 5 7 11 13 17.
For each q, exact moment resultants give a finite set of possible primes p;
then cyclic-path DP verifies every action at these p. The gcd factorization
is independently checked against the exact resultants, not assumed.
"""
from collections import Counter
from itertools import combinations
from math import comb, gcd, isqrt
import sympy as sp
import sys

X = sp.Symbol('x')
FACTORS = {
    5:{5:4,11:2}, 7:{2:6,7:6,29:2}, 11:{11:10,67:2},
    13:{3:6,13:12}, 17:{17:16}, 19:{19:18},
    23:{23:22,829:2}, 29:{29:28}, 31:{2:30,5:6,31:30},
    37:{37:36}, 41:{41:40,83:2}, 43:{43:42,173:2},
    47:{47:46}, 53:{53:52,107:2}, 59:{59:58}, 61:{61:60},
}

def shifted_sum(M,i,q,B):
    # jth signed moment after adding x^i to every subset sum.
    out=[]
    for j in range(len(M)):
        y=[0]*q
        for r in range(j+1):
            v=M[r];c=B[j][r];sh=i*(j-r)%q
            for h in range(q):
                y[(h+sh)%q]+=c*v[h]
        out.append(y)
    return out

def moments(q,D):
    B=[[comb(j,r) for r in range(j+1)] for j in range(D+1)]
    empty=[[0]*q for _ in range(D+1)];empty[0][0]=1
    def path(a,b):
        P=Q=empty
        for i in range(a,b+1):
            R=shifted_sum(P,i,q,B)
            P,Q=Q,[[u-v for u,v in zip(y,z)]for y,z in zip(Q,R)]
        return Q
    M=path(1,q-1);N=shifted_sum(path(2,q-2),0,q,B)
    return [[u-v for u,v in zip(y,z)]for y,z in zip(M,N)]

def norm(poly,q):
    f=sum(c*X**i for i,c in enumerate(poly))
    return abs(int(sp.resultant(sp.cyclotomic_poly(q,X),f,X)))

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def coeffs(q,p,a):
    z=[pow(a,i,p) for i in range(q)]
    def path(lo,hi):
        P=Q=[1]+[0]*(p-1)
        for i in range(lo,hi+1):
            P,Q=Q,[Q[j]-P[(j-z[i])%p] for j in range(p)]
        return Q
    M=path(1,q-1);N=path(2,q-2)
    D=[M[j]-N[(j-1)%p] for j in range(p)]
    D[0]+=2
    assert sum(D)==3
    return D

def explicit_coeffs(q,p,a):
    D=Counter({0:2});z=[pow(a,i,p)for i in range(q)]
    for k in range((q-1)//2+1):
        for I in combinations(range(q),k):
            if all((i+1)%q not in I for i in I):
                D[sum(z[i]for i in I)%p]+=(-1)**k
    return [D[i]for i in range(p)]

def check_q(q):
    assert prime(q) and q>=5
    M=moments(q,3*q)
    g=gcd(norm(M[q],q),norm(M[3*q],q))
    assert g>0
    fac=FACTORS[q]
    h=1
    for p,e in fac.items():
        assert prime(p) and e>0
        h*=p**e
    assert g==h
    P=sorted(p for p in fac if p%q==1)
    print('q=%d gcd=%s candidate primes=%s'%(q,fac,P),flush=True)
    for p in P:
        a=next(pow(g,(p-1)//q,p) for g in range(2,p) if pow(g,(p-1)//q,p)!=1)
        real=[]
        for j in range(1,q):
            l=pow(a,j,p)
            D=coeffs(q,p,l)
            if q<=13:assert D==explicit_coeffs(q,p,l)
            # Independently compare both moments with the determinant coefficients.
            for k in (q,3*q):
                assert sum(c*pow(i,k,p)for i,c in enumerate(D))%p==sum(c*pow(l,i,p)for i,c in enumerate(M[k]))%p
            if any(c!=D[(-i)%p]for i,c in enumerate(D)):continue
            phi=sp.cyclotomic_poly(p,X)
            f=sum(c*X**i for i,c in enumerate(D) if c)
            cert=[]
            for ell in (2,3,5,7,11,13,17,19,23,29,31):
                d=sp.gcd(sp.Poly(phi,X,modulus=ell),sp.Poly(f,X,modulus=ell)).degree()
                if d>0:
                    cert=[ell,d];break
            assert cert, (q,p,l,'no nonunit certificate')
            real.append((l,*cert))
        print('  p=%d actions=%d real (action, divisor prime, gcd degree)=%s'%(p,q-1,real),flush=True)
    print('  PASS',flush=True)

if __name__=='__main__':
    for q in map(int,sys.argv[1:] or FACTORS):
        check_q(q)
