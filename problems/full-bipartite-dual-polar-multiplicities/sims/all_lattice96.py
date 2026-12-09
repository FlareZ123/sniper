#!/usr/bin/env python3
"""Exact diagnostics for the all-negative physical-lattice construction.
The infinite coverage and probability construction are proved analytically.
"""
from fractions import Fraction as F
from math import prod
from moment_lattice96 import linprod,moment_poly,evaluate

def ray_poly(Q,a,s):
    G=[prod((1-Q**i for i in range(1,j+1)),start=F(1)) for j in range(s+1)]
    K=prod(1+a*Q**i for i in range(s))
    p={k:F(0) for k in range(-s,s+1)}
    for l in range(s+1):
        c=G[s]/(G[l]*G[s-l])*(-1)**l*Q**(l*(l-1)//2)/K
        t=linprod([-Q**i for i in range(1-l,1)]+[a*Q**i for i in range(s-l)])
        for i,v in enumerate(t):p[s-l-i]+=v*c
    return p

def main():
    shifts=rays=coefficients=0
    for q in (2,3,4,5,7,9):
        Q=F(1,q)
        for E in (F(3,2),F(2),F(3),F(7),F(q*q)):
            a=1/E
            pol=[moment_poly(Q,a,m) for m in range(11)]
            for m in range(1,11):
                d=[(-1)**i*(pol[m][i]-(q**(2*m-1)*pol[m-1][i] if i<m else 0)) for i in range(m+1)]
                e=[(-Q)**i*(pol[m][i]-(pol[m-1][i] if i<m else 0)) for i in range(m+1)]
                for i in range(m+2):
                    assert (q*d[i] if i<=m else 0)+(d[i-1] if i else 0)==q**m*((e[i-1] if i else 0)-(E*e[i] if i<=m else 0))
                    coefficients+=1
                for b in (E/2,E,E*F(3,2),E*q,E*q*q,F(123,7)):
                    t=(b-E)/(b+q)
                    assert evaluate(pol[m],-b)==q**(2*m-1)*evaluate(pol[m-1],-b)+t*q**m*(evaluate(pol[m],-b/q)-evaluate(pol[m-1],-b/q))
                    shifts+=1
            for s in range(9):
                p=ray_poly(Q,a,s)
                assert all(p[k]==p[-k] for k in p)
                assert sum(p.values())==1
                for m in range(11):
                    z=Q**(-m)
                    assert sum(v*z**k for k,v in p.items())*q**(m*m)==evaluate(pol[m],-E*q**s)
                    rays+=1
    print('parameter-shift polynomial coefficient checks:',coefficients)
    print('literal shift identities:',shifts)
    print('ray Laurent moment checks:',rays)
    print('PASS')
if __name__=='__main__':main()
