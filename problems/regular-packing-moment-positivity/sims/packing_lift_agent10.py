#!/usr/bin/env python3
"""Exact recurrence and diagonal-to-row Laplace lifting checks (not the proof)."""
from fractions import Fraction as F
from math import factorial as fac
from functools import reduce
from operator import mul

def rising(a,n):
    return reduce(mul,(a+k for k in range(n)),F(1))

def triangle(N,A=F(2),B=F(1),C=F(1)):
    rows=[[F(1)]]
    for n in range(1,N+1):
        prev=rows[-1]; row=[]; z=F(0)
        for k in range(n+1):
            if k<n:z+=(A*n+B*k+C)*prev[k]
            row.append(z)
        rows.append(row)
    return rows

def diagonal_integrals(N):
    b={(0,0):F(1,2)}
    for n in range(1,N+1):
        for k in range(n+1):
            b[n,k]=(b.get((n-1,k),F(0))+b.get((n,k-1),F(0)))/(2*n+k+2)
    return b

def check_polynomial_lift(rows,A,B,C):
    for m in range(len(rows)-1):
        a=rows[m];b=rows[m+1]
        e=lambda j:A*m+B*j+A+C
        d=sum(e(k)*v for k,v in enumerate(a))
        assert d==b[-1]
        lhs={};rhs={}
        def add(dct,k,v):dct[k]=dct.get(k,F(0))+v
        for k,v in enumerate(b):
            ee=A*(m+1)+B*k+A+C
            add(lhs,ee,v);add(lhs,ee+B,-v)
        for k,v in enumerate(a):add(rhs,e(k)+A,e(k)*v)
        add(rhs,(A+B)*m+2*A+C+2*B,-d)
        assert {k:v for k,v in lhs.items() if v}=={k:v for k,v in rhs.items() if v}

def main():
    N=45;rows=triangle(N);b=diagonal_integrals(N)
    for n in range(N+1):
        for k in range(n+1):
            assert rows[n][k]==fac(2*n+k+2)*b[n,k]
        lhs=F(fac(3*n+2),2*fac(2*n))*rising(F(1,2),n)/rising(F(2),n)
        rhs=F(27,4)**n*rising(F(4,3),n)*rising(F(5,3),n)/rising(F(2),n)
        assert lhs==rhs
    check_polynomial_lift(rows,F(2),F(1),F(1))
    for A,B,C in [(F(0),F(2),F(1)),(F(3,2),F(1,3),F(-1)),(F(5),F(7),F(2))]:
        check_polynomial_lift(triangle(30,A,B,C),A,B,C)
    assert [sum(a) for a in rows[:6]]==[1,6,81,1806,57447,2399058]
    print('Exact triangular coefficient identities: 1081')
    print('Sphere/Beta/Gamma factorization: 46 indices')
    print('Polynomial lifting identities: 135 indices, four parameter triples')
    print('Source sequence initial six terms reproduced exactly')
if __name__=='__main__':main()
