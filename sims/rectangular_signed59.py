#!/usr/bin/env python3
"""Exact reproducer for signed rectangular matrix aggregation (SymPy).

Given same-idempotent type matrices A with A-E in a nilpotent ideal J,
J**D=0 and commuting E-corner, verify the local bridge/log-sum formula.
The implementation manipulates rational matrices, not unary transducer encodings;
the latter are constructed in the proof. No finite test proves the theorem.
"""
from random import Random
import sympy as sp


def prod(xs, d):
    p = sp.eye(d)
    for x in xs:
        p = p*x
    return p


def power_poly(N, E, coeffs):
    result=sp.zeros(E.rows)
    p=E
    for c in coeffs:
        result += c*p
        p=p*N
    return result


def inverse_corner(a,E,D):
    inv=power_poly(a-E,E,[(-1)**j for j in range(D)])
    assert inv*a==a*inv==E
    return inv


def log_corner(a,E,D):
    return power_poly(a-E,E,[0]+[sp.Rational((-1)**(j+1),j) for j in range(1,D)])


def exp_corner(a,E,D):
    return power_poly(a,E,[1/sp.factorial(j) for j in range(D)])


def schur(A,E,D):
    F=sp.eye(E.rows)-E
    a=E*A*E
    return F*A*F-F*A*E*inverse_corner(a,E,D)*E*A*F


def aggregate(xs,E,D):
    """Fixed local polynomials, sums over blocks/adjacent blocks, bounded suffix."""
    d=E.rows
    m=len(xs)//D
    if not m:
        return prod(xs,d)
    if E==sp.zeros(d):
        return E
    B=[prod(xs[i*D:(i+1)*D],d) for i in range(m)]
    a=[E*b*E for b in B]
    inv=[inverse_corner(t,E,D) for t in a]
    assert all(b==b*E*v*E*b for b,v in zip(B,inv))
    L=[b*E*v for b,v in zip(B,inv)]
    R=[v*E*b for b,v in zip(B,inv)]
    H=[R[i]*L[i+1] for i in range(m-1)]
    factors=a+H
    assert all(x*y==y*x for i,x in enumerate(factors) for y in factors[:i])
    logs=sum((log_corner(t,E,D) for t in factors),sp.zeros(d))
    middle=exp_corner(logs,E,D)
    return L[0]*middle*R[-1]*prod(xs[m*D:],d)


def random_upper(rng,d):
    return sp.Matrix(d,d,lambda i,j: rng.randrange(-2,3) if i<j else 0)


def checks():
    rng=Random(59)
    count=0
    for d,ones in [(4,()),(4,(1,)),(5,(1,3)),(5,(0,4)),(3,(0,1))]:
        E=sp.diag(*[int(i in ones) for i in range(d)])
        for n in [0,1,d-1,d,d+1,2*d-1,2*d,3*d+2]:
            for _ in range(4):
                xs=[E+random_upper(rng,d) for _ in range(n)]
                exact=prod(xs,d)
                result=aggregate(xs,E,d)
                assert result==exact,(d,ones,n,xs,result,exact)
                if n>=d and ones:
                    assert schur(exact,E,d)==sp.zeros(d)
                    assert exact.rank()==len(ones)
                count+=1
    # Rank 3 commuting corner with nontrivial nilpotent logarithm terms.
    E0=sp.diag(0,1,0);I=sp.eye(3)
    N=sp.Matrix([[0,1,0],[0,0,1],[0,0,0]])
    E=sp.kronecker_product(E0,I)
    # Products of factors from J=(strict upper x upper)+(upper x strict upper)
    # vanish at power 5 for 3-by-3 tensor factors; use safe D=9.
    D=9
    for n in [0,1,8,9,10,18,20,28]:
        xs=[sp.kronecker_product(E0+random_upper(rng,3),I+rng.randrange(-2,3)*N+rng.randrange(-2,3)*N**2) for _ in range(n)]
        assert aggregate(xs,E,D)==prod(xs,9)
        count+=1
    print(f'{count} exact signed aggregation tests passed (seed 59)')

if __name__=='__main__':
    checks()
