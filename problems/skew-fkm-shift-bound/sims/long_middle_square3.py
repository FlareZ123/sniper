#!/usr/bin/env python3
"""Exact compact resolvent and endpoint checks for arbitrary middle lengths."""
from fractions import Fraction as Q
from math import comb, factorial, gcd, lcm
from pure_square_eventual3 import square_Q_numerators, mul
from general_separated_edges3 import count

def compact_check(D):
    allq=dict(square_Q_numerators(D+1));checks=0
    for m in (1,2,3,5,8):
        x=m+1
        R=[Q(x)]+[Q(x*(x*x-1)*sum(v*x**(2*j) for j,v in enumerate(allq[k])),factorial(2*k+1)) for k in range(1,D+2)]
        C=[1/R[0]]
        for k in range(1,D+2):
            C.append(((-1 if k==1 else 0)-sum(R[j]*C[k-j] for j in range(1,k+1)))/R[0])
        pure=[Q(x,4)**j*R[j] for j in range(D+2)]
        for d in range(3,D+1):
            for b in range(1,d-1):
                for a in range(1,(d-b)//2+1):
                    c=d-a-b
                    Z=Q(x,4)**d*sum(R[i]*R[j]*C[d+1-i-j] for i in range(a+1) for j in range(c+1))
                    M=pure[d]+pure[a]*pure[b+c]+pure[a+b]*pure[c]+pure[a]*pure[b]*pure[c]
                    for sign in (-1,1):
                        assert 4*count(m,a,b,c,sign)==M+sign*Z,(m,a,b,c,sign)
                        checks+=1
    print('compact identity exact independent transfer checks:',checks,flush=True)

def scaled_interp(values):
    """Return n! times the polynomial with the given values at 0..n."""
    n=len(values)-1;p=[0]*(n+1);basis=[1];fac=factorial(n)
    for k in range(n+1):
        w=values[0]*fac//factorial(k)
        for j,z in enumerate(basis):p[j]+=w*z
        values=[b-a for a,b in zip(values,values[1:])]
        if k<n:basis=mul(basis,[-k,1])
    return p

def endpoint_check(D):
    cases=signs=0
    for d in range(3,D+1):
        n=3*d+3
        den=4**(d+1)*factorial(2*d+3)*lcm(*range(1,2*d+4))
        g=factorial(n)//gcd(factorial(n),den)
        for b in range(1,d-1):
            for a in range(1,(d-b)//2+1):
                c=d-a-b
                for sign,L in ((1,4),(-1,3)):
                    p=scaled_interp([count(m,a,b,c,sign) for m in range(n+1)])
                    assert all(v%g==0 for v in p),(d,a,b,c,sign,g)
                    q=[sum(p[j]*L**j*comb(n-j,k-j)*(-1)**(k-j) for j in range(k+1)) for k in range(n+1)]
                    assert q[0]==0
                    if sign<0:assert q[-1]==0
                    positive=q[1:] if sign>0 else q[1:-1]
                    assert min(positive)>0,(a,b,c,sign)
                    cases+=1;signs+=len(positive)
    print('exact endpoint cases:',cases,'positive signs:',signs,'common content divisibility passed',flush=True)

if __name__=='__main__':
    import sys
    D=int(sys.argv[1]) if len(sys.argv)>1 else 20
    compact_check(D);endpoint_check(D)
