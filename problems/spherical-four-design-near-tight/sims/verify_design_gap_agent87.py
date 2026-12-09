#!/usr/bin/env python3
"""Exact arithmetic certificate for the finite dimensions of Agent87's
near-tight spherical 4-design determinant obstruction.

No numerical eigensolver, floating point, or search is used in verification.
The analytic implication from a hypothetical design to these inequalities is
proved in ../im-results/four-design-defect-determinant-agent87.md.
"""
from fractions import Fraction as F
from math import comb, gcd, isqrt

SCALE = 10**12


def floor_grid(x):
    return F(x.numerator*SCALE//x.denominator, SCALE)


def ceil_grid(x):
    return -floor_grid(-x)


def sqrt_interval(x):
    a = isqrt(x.numerator*SCALE*SCALE//x.denominator)
    lo, hi = F(a,SCALE), F(a+1,SCALE)
    assert lo*lo <= x < hi*hi
    return lo, hi


def parameters(d):
    n = d*(d+3)//2+2
    alpha2 = F(d*(d+3)**2, d*d-d-8)
    eps = F(4*(d+2), d*(d+3))
    assert 0 < eps < 1 and alpha2.denominator > 1
    return n, alpha2, eps


def c(j):
    return F(comb(2*j,j),4**j)


def coarse_tail(eps,L):
    # rho >= r = eps/(1+sqrt(1-eps^2))
    rho = eps/(2-eps*eps)
    assert 0 < rho < 1
    return min(F(1),2*c(L+1)*rho**(L+1)/(1-rho*rho))


def precise_tail(eps,L):
    lo, hi = sqrt_interval(1-eps*eps)
    rlo, rhi = floor_grid(eps/(1+hi)),ceil_grid(eps/(1+lo))
    assert 0 < rlo <= rhi < 1
    # (1-r) sum_{m<=L} (2-delta_{m0}) r^m sum_{j>=0} c(j+m)c(j)r^(2j)
    # is the exact normalized trace mass of the Fourier truncation.
    # Truncate its positive inner series and bound all factors below.
    lower = sum((1 if m==0 else 2)*rlo**m *
                sum(c(j+m)*c(j)*rlo**(2*j) for j in range(13))
                for m in range(L+1))*(1-rhi)
    assert 0 <= lower <= 1
    return min(coarse_tail(eps,L),ceil_grid(1-lower))


def raw_blocks(d,n):
    r=0; L=0
    while r<n:
        m=min(n-r,(1 if L==0 else 2)*(d+1))
        yield L,m,r+m==n
        r+=m; L+=1


def majorization(d,n,eps):
    blocks=[];prev=F(1)
    for L,m,last in raw_blocks(d,n):
        gamma=F(0) if last else min(prev,precise_tail(eps,L))
        avg=F(n,m)*(prev-gamma)
        blocks.append((m,avg)); prev=gamma
        # Concave envelope of prefix lower bounds; merge increasing averages.
        while len(blocks)>1 and blocks[-2][1]<blocks[-1][1]:
            b,x=blocks.pop(); a,y=blocks.pop()
            blocks.append((a+b,(a*y+b*x)/(a+b)))
    assert sum(m for m,v in blocks)==n
    assert sum(m*v for m,v in blocks)==n
    assert all(v>=0 for m,v in blocks)
    assert all(blocks[j][1]>=blocks[j+1][1] for j in range(len(blocks)-1))
    return blocks


def verify_shift(d,a,q):
    n,alpha2,eps=parameters(d)
    assert gcd(a,q)==1 and q>0
    assert q>1 or a*a>alpha2 # noninteger rational eigenvalue forbidden; integer shift strictly above alpha
    lo,hi=sqrt_interval(alpha2)
    delta=max(abs(a-q*lo),abs(a-q*hi))
    # det(qS+aI) is nonzero integer; if a,q odd then mod 2 it is J.
    lower=2**(n-1) if a%2 and q%2 else 1
    upper=F(1)
    for m,v in majorization(d,n,eps):
        upper *= ceil_grid(delta+q*hi*v)**m
    assert upper < lower, (d,a,q)


def verify_square(d):
    n,alpha2,eps=parameters(d)
    p,q=alpha2.numerator,alpha2.denominator
    assert q>1
    # Every eigenvalue of qS^2-pI is nonzero, and the determinant is integral.
    # AM-GM for |lambda-alpha| <= (lambda+alpha)+2alpha gives (3p)^n.
    upper=F(3*p)**n
    for L,m,last in raw_blocks(d,n):
        gamma=F(1) if L==0 else coarse_tail(eps,L-1)
        upper *= (F(n,m)*gamma)**m
    lower=2**(n-1) if p%2 and q%2 else 1
    assert upper < lower, d


SHIFTS={10:(5,1),11:(5,1),12:(5,1),13:(5,1),14:(5,1),15:(5,1),16:(5,1),
        18:(31,6),19:(21,4),20:(16,3),21:(27,5),22:(11,2),23:(95,17),
        24:(17,3),25:(23,4),26:(35,6),27:(71,12),28:(6,1),29:(79,13),
        30:(197,32),31:(399,64)}

if __name__=='__main__':
    for d,(a,q) in SHIFTS.items():
        verify_shift(d,a,q)
    for d in range(32,68):
        verify_square(d)
    # Uniform d>=68 bound: determinant root squared <= constant/d^3 <1.
    assert 36*F(9,8)**2*F(5,2)**9 < 68**3
    print('Exact rational PASS: shifts', sorted(SHIFTS))
    print('Exact rational PASS: square-polynomial blocks d=32..67; uniform d>=68 constant')
    print('Unexcluded by this proof: d=6,7,8,9,17 (d=4,5 already external SDP exclusions).')
