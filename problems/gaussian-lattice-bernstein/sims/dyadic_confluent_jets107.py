#!/usr/bin/env python3
"""Exact rational finite-jet witness generator for dyadic Gaussian confluence.

The analytic disk-uniform convergence theorem is in the companion note.
The script checks its constructive finite-jet counterpart, not Hardy membership.
"""
from fractions import Fraction as Q
from math import factorial


def polyexp(a, r, D):
    """Taylor coefficients of exp(a*z+r*r*z*z/4) through D."""
    v = r * r / 4
    out = [Q(1)]
    for k in range(1, D + 1):
        out.append((a*out[-1] + (2*v*out[-2] if k >= 2 else 0))/k)
    return out


def mul(p, q, D):
    return [sum((p[j]*q[k-j] for j in range(max(0,k+1-len(q)),min(k+1,len(p)))), Q(0)) for k in range(D+1)]


def jets(atoms, D):
    out = [Q(0)]*(D+1)
    for c, a, r in atoms:
        out = [u+c*v for u,v in zip(out,polyexp(a,r,D))]
    return out


def maxerr(a,b):
    return max(abs(u-v) for u,v in zip(a,b))


def build(P,m,D,tol,cap):
    """P rational Taylor coefficients, degree <=2m-2; widths <= dyadic cap.

    Returns exactly m nonzero atoms (mass, center, width) on unit dyadic
    lattice, with consecutive width ratios >=16, |center|<=cap, and
    coefficientwise error <=tol through D.  D>=2m-2, 0<cap<=1 dyadic.
    """
    P = list(P)+[Q(0)]*(D+1-len(P))
    J=2*m-2
    if not P[J]:
        P[J] = tol/4
    target=list(P)
    if m == 1:
        r=cap
        while maxerr(jets([(P[0],Q(0),r)],D),P)>tol/2:
            r/=2
        return [(P[0],Q(0),r)]
    theta=-P[J-1]/(4*(m-1)*P[J])
    C=4**(m-1)*factorial(m-1)*P[J]
    r=cap/2
    while True:
        a=(theta/r).__floor__()*r**3  # dyadic mesh r^3: a=theta*r^2+O(r^3)
        A=C/r**J
        rel=mul(P,polyexp(-a,Q(0),D),D)
        broad=polyexp(-a,r,D)
        resid=[u-A*v for u,v in zip(rel,broad)]
        if abs(a)<=cap/2 and abs(a)<=1 and max(map(abs,resid[J-1:]))<=tol/16 and resid[J-2]:
            break
        r/=2
    inner_cap=min(cap/2,r/16,r**3)
    inner=build(resid[:J-1],m-1,D,tol/16,inner_cap)
    atoms=[(A,Q(0),r)]+[(c,b+a,s) for c,b,s in inner]
    assert maxerr(jets(atoms,D),target)<=tol/2
    return atoms


def check(P,m):
    D=2*m+4
    P=[Q(x) for x in P]
    target=P+[Q(0)]*(D+1-len(P))
    tol=Q(1,2**20)
    atoms=build(P,m,D,tol,Q(1,32))
    assert len(atoms)==m and all(c and (a/r).denominator==1 and abs(a)<=Q(1,32) and r<=Q(1,32) and r.numerator==1 and not(r.denominator & (r.denominator-1)) for c,a,r in atoms)
    assert all(r>=16*s for (_,_,r),(_,_,s) in zip(atoms,atoms[1:]))
    assert maxerr(jets(atoms,D),target)<=tol
    return [r.denominator.bit_length()-1 for _,_,r in atoms]


if __name__=='__main__':
    for m in range(1,7):
        cases=[[Q(((-1)**j)*(j+1),j+2) for j in range(2*m-1)]]
        if m>=2:
            cases.append([Q(0)]*(2*m-3)+[Q(1)])  # pure odd top-order jet
        for i,P in enumerate(cases):
            print('m',m,'case',i,'dyadic exponents',check(P,m))
    print('PASS: 11 exact rational finite-jet constructions')
