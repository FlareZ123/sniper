#!/usr/bin/env python3
"""Exact polynomial certificate for clique / near-clique block theorem."""
import sympy as s
from math import comb
z=s.symbols('z');Z=s.Poly(z,z);one=s.Poly(1,z);K=[one,one]
for m in range(2,14):K.append(K[-1]+(m-1)*Z*K[-2])
for d in range(4,13,2):
    B=K[d];C=K[d-1];A=B+(d-1)*Z*C;L=K[d+1]
    assert min((B*B-A*C).all_coeffs())>=0
    assert all(min((K[m-1]*B-K[m]*C).all_coeffs())>=0 for m in range(1,d+1))
    S=sum((comb(d,k)*Z**k*C**k*B**(d-k)*K[d-k] for k in range(d+1)),s.Poly(0,z))
    P=S*(B*B+A*C+2*Z*C*C)**d*B**d*A**(d//2)
    Q=(B*B+A*C)**d*(B*B+Z*C*C)**d*L**(d//2)
    D=P**(d+1)-Q**(d+1)*L**d
    assert min(D.all_coeffs())>=0 and D!=0
    print(d,P.degree(),Q.degree(),D.degree(),flush=True)
