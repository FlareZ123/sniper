#!/usr/bin/env python3
"""Exact large odd-period certificate for level 643, modulus r=524287.
Dependencies: numpy, scipy, sympy, and the level-2145 Manin-symbol checker.
No cached matrices, precomputed traces, numeric eigenvalues or network.
"""
from math import comb,isqrt,prod
import numpy as np
import sympy as sp
import check_level2145_agent40 as L

LEVEL=643
R=524287
G=3
P=2*R
START=12


def trace_sequence(level,limit):
    L.PRIMES=(level,)
    s=L.Symbols(level);H=s.matrix;n=H.shape[0];d=2*n
    assert s.cusps==2 and s.genus==53 and n==107
    raw=sp.Matrix(H.toarray()).charpoly().all_coeffs()
    assert all(a.is_Integer for a in raw)
    coeffs=list(map(int,raw))
    # det(X I-C)=X^n det((X+2/X) I-H), C=[[H,-2I],[I,0]].
    # Modulo8 only the first three binomial terms can contribute.
    c=np.zeros(d+1,dtype=np.int64)
    for j,a in enumerate(coeffs):
        for k in range(min(2,n-j)+1):
            c[j+2*k]=(int(c[j+2*k])+a*comb(n-j,k)*2**k)%8
    assert c[0]==1 and 49*d+7*d<2**63
    S=np.zeros(limit,dtype=np.int64);S[0]=d%8
    # Newton identities for the first d powers, then Cayley-Hamilton.
    for t in range(1,d+1):
        S[t]=(-np.dot(c[1:t],S[t-1:0:-1])-t*c[t])%8
    rc=c[1:][::-1].copy()
    for t in range(d+1,limit):
        S[t]=-np.dot(rc,S[t-d:t])%8
    # Cross-check first 2d terms by direct matrix recurrence (no charpoly).
    x=2*np.eye(n,dtype=np.int64)%8;y=H.toarray()%8
    for t in range(2*d):
        assert S[t]==int(x.trace())%8,(t,S[t],int(x.trace())%8)
        x,y=y,(H@y-2*x)%8
    V=(S-1)%8;V[:3]=(S[:3]-np.array([2,3,5]))%8
    assert np.all(V%2==0)
    return n,V//2


def project(f,r,g):
    m=(r-1)//2;n=r-1;mask=(1<<n)-1
    qs=(3,7,19,73)
    assert m==3**3*7*19*73 and all(q>1 and all(q%d for d in range(2,isqrt(q)+1)) for q in qs)
    # Coefficient order g^j, bit j is the coefficient of X^j.
    a=1;seen=bytearray(r);bs=bytearray((n+7)//8)
    for j in range(n):
        assert not seen[a];seen[a]=1
        if f[a]:bs[j//8]|=1<<(j%8)
        a=a*g%r
    assert a==1 and sum(seen)==n and not seen[0]
    F=int.from_bytes(bs,'little')
    def delta(x,k):
        return x^(((x<<k)&mask)|(x>>(n-k)))
    # W=(1+X^m)F * product_{q|m}(1+X^(2m/q)) in F2[X]/(X^(2m)-1).
    # For each proper d|m a factor is divisible by Phi_d^2. The remaining
    # factors are units modulo Phi_m^2. Nonzero W therefore certifies the
    # sign component in the primitive quotient, by CRT.
    W=delta(F,m)
    for q in qs:W=delta(W,2*m//q)
    assert W.bit_count()==262864 and F.bit_count()==262143
    print('primitive sign projection weight',W.bit_count(),'F weight',F.bit_count())


def main():
    assert R%4==3 and all(R%d for d in range(2,isqrt(R)+1))
    assert LEVEL%8 in (3,5) and all(LEVEL%d for d in range(2,isqrt(LEVEL)+1))
    n,T=trace_sequence(LEVEL,START+P+2*107+1)
    # Equality of 2n consecutive full trace residues modulo8 at t>=START
    # implies equality forever by the degree-2n monic recurrence.
    assert np.array_equal(T[START:START+2*n],T[P+START:P+START+2*n])
    f=np.zeros(R,dtype=np.uint8);seen=bytearray(R)
    for t in range(START+1,START+1+P,2):
        z=(-2+int(T[1])-int(T[t])+2*int(pow(-7%LEVEL,(LEVEL-1)//2,LEVEL)==1))%4
        assert z%2==0 and not seen[t%R]
        f[t%R]=z//2;seen[t%R]=1
    assert sum(seen)==R
    project(f,R,G)
    print('PASS: level',LEVEL,'relative dimension',n,'exact trace period',P,'odd modulus',R,'full primitive sign component nonzero')

if __name__=='__main__':main()
