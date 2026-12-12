#!/usr/bin/env python3
"""Exact coefficient proof of the ordinary Jacobi kernel STP_m, 2 <= m <= 7.

Requires SymPy. All operations use ZZ polynomials; no floating-point data.
The determinant recurrence and interpretation of its coefficient certificate
are derived in jacobi-generating-kernel-finite-agent12.md.
"""
from sympy.polys.rings import ring
from sympy import ZZ
from math import comb
import sys

R, r, u, v, a, b = ring('r,u,v,a,b', ZZ)
W = u*v
A = a*u+b*v
H = [R.zero, R.one, 2*W+r*A]

def next_poly(n, p, prev):
    pr = p.diff(r)
    ps = p.diff(u)-p.diff(v)
    numer = ((2*(n+2*n*(n-1))*W+n*r*A)*p*p
             -r*(r*r+W)*p*pr
             -r**3*(u-v)*(p*(pr.diff(u)-pr.diff(v))-pr*ps)
             -r*r*(r*r-W)*(p*pr.diff(r)-pr*pr))
    q, rem = divmod(numer, prev)
    if rem or q*prev != numer:
        raise ArithmeticError('Nonexact division at order %d' % (n+1))
    return q

def shifted_coefficients(p, a0, b0, ashift, bshift):
    C = {}
    for (i,j,k,l,h), coef in p.items():
        for ll in (range(l+1) if ashift else [0]):
            c = comb(l,ll)*a0**(l-ll)*coef
            if not c:
                continue
            for hh in (range(h+1) if bshift else [0]):
                d = c*comb(h,hh)*b0**(h-hh)
                if d:
                    e = (i,j,k,ll,hh)
                    C[e] = C.get(e,0)+d
    return C

def certify(m, p):
    k = m*(m-1)//2
    cells = [(i, i==m-2) for i in range(m-1)]
    minimum = None
    positive_terms = None
    for a0, ashift in cells:
        for b0, bshift in cells:
            C = shifted_coefficients(p,a0,b0,ashift,bshift)
            if any(c<0 for c in C.values()):
                raise ArithmeticError('Negative coefficient at order %d, cell %r' %
                                      (m,(a0,ashift,b0,bshift)))
            constant = C.get((0,k,k,0,0),0)
            if constant<=0:
                raise ArithmeticError('Missing strictly positive monomial')
            minimum = constant if minimum is None else min(minimum,constant)
            count = sum(c>0 for c in C.values())
            positive_terms = count if positive_terms is None else min(positive_terms,count)
    print('order=%d terms=%d cells=%d min_positive_terms=%d fixed_positive_coeff=%d' %
          (m,len(p),len(cells)**2,positive_terms,minimum),flush=True)

if __name__ == '__main__':
    limit = int(sys.argv[1]) if len(sys.argv)>1 else 7
    if not 2 <= limit <= 7:
        raise ValueError('This proof certificate is scoped to orders 2 through 7')
    certify(2,H[2])
    for n in range(2,limit):
        H.append(next_poly(n,H[n],H[n-1]))
        certify(n+1,H[n+1])
