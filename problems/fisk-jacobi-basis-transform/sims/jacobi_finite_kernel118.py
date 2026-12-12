#!/usr/bin/env python3
"""Exact coefficient certificate for finite-order ordinary Jacobi TP, A118.

Usage: python jacobi_finite_kernel118.py [max_order=8]
Dependency: sympy 1.14.0 (exact ZZ polynomial ring; no floating point).
The proof in the companion manuscript derives the recurrence from contiguous
mixed-derivative determinants.  A nonnegative expansion in repeated Newton
basis with cutoff m-2 proves strict positivity at order m on the asserted
parameter set.  This program verifies polynomial divisibility and that
expansion, NOT just samples of the kernel or parameters.
"""
from collections import defaultdict
from hashlib import sha256
from math import comb
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
import sys


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def power_coefficients(d, cutoff):
    """a^d in B_j(a)=prod_{i<j}(a-min(i,cutoff))."""
    row = [1]
    for _ in range(d):
        nxt = [0] * (len(row) + 1)
        for j, c in enumerate(row):
            nxt[j] += min(j, cutoff) * c
            nxt[j + 1] += c
        row = nxt
    return row


def transform(poly, m):
    degree = max(max(mon[3:]) for mon in poly)
    W = [power_coefficients(k, m-2) for k in range(degree+1)]
    out = defaultdict(int)
    for (i,j,k,p,q), c in poly.items():
        for h, ch in enumerate(W[p]):
            if ch:
                for l, cl in enumerate(W[q]):
                    if cl:
                        out[i,j,k,h,l] += int(c) * ch * cl
    return {mon:c for mon,c in out.items() if c}


def negative_transform(poly,m):
    """(-1)^d Q_m/(uv)^d, X=1+H,Y>0,a=-2(m-1)-A,b=-2(m-1)-B."""
    d = m*(m-1)//2
    shift = 2*(m-1)
    out = defaultdict(int)
    for (i,j,k,p,q), c in poly.items():
        x,y = d-k,d-j
        require(x>=0 and y>=0 and x+y==i, 'bad X,Y exponents')
        sign = (-1)**(d+p+q)
        for h in range(x+1):
            for a in range(p+1):
                for b in range(q+1):
                    out[h,y,a,b] += sign*int(c)*comb(x,h)*comb(p,a)*comb(q,b)*shift**(p+q-a-b)
    return {mon:c for mon,c in out.items() if c}


def digest(poly):
    data = ''.join(','.join(map(str, (*mon, c)))+'\n'
                   for mon, c in sorted(poly.items()))
    return sha256(data.encode('ascii')).hexdigest()


def verify(max_order=8):
    require(max_order >= 2, 'order must be at least 2')
    R, r,u,v,a,b = ring('r,u,v,a,b',ZZ)
    A, C = a*u+b*v, u*v
    prev, p = R.one, 2*C+r*A  # Q_1,Q_2
    for m in range(2,max_order+1):
        # All coefficients are homogeneous in r,u,v of degree m(m-1).
        require(all(sum(mon[:3]) == m*(m-1) for mon in p), 'homogeneity')
        Z = transform(p,m)
        require(all(c >= 0 for c in Z.values()), f'negative Newton coefficient at {m}')
        d = m*(m-1)//2
        base = Z.get((0,d,d,0,0),0)
        require(base > 0, f'no positive parameter-independent term at {m}')
        W = negative_transform(p,m)
        require(all(c >= 0 for c in W.values()),f'negative-branch coefficient at {m}')
        negbase=W.get((0,1,0,0),0)
        require(negbase>0,f'no strict negative-branch term at {m}')
        print(f'{m}: monomials={len(p)} Newton={len(Z)} base={base} negative={len(W)} negbase={negbase} '
              f'Q_sha256={digest(p)} Newton_sha256={digest(Z)} negative_sha256={digest(W)}',flush=True)
        if m == max_order:
            break
        L = 2*m*(m-1)
        B = r*p.diff(r)-L*p
        B2 = r*B.diff(r)-(L+2)*B
        def delta(q):
            return q.diff(u)-q.diff(v)
        num = (m*(2*C+r*A)*p*p-2*r*r*p*B
               -(u-v)*r*r*(p*delta(B)-B*delta(p))
               -(r*r-C)*(p*B2-B*B))
        q, rem = num.div(prev)
        require(not rem, f'nonzero division remainder at {m+1}')
        # Verify the exact identity, independent of the division algorithm.
        require(q*prev == num, f'bad quotient at {m+1}')
        prev, p = p, q
    print('PASS: all exact coefficient certificates through',max_order)


if __name__ == '__main__':
    verify(int(sys.argv[1]) if len(sys.argv)>1 else 8)
