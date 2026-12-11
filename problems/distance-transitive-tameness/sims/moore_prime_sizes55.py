#!/usr/bin/env python3
"""Exact certificate for all prime local sizes s>50, 4<=d<=13.
Requires SymPy 1.14. All operations are rational/integer polynomial operations.
No bound on t=ell-1. See moore-prime-size-agent55.md for the reduction.
"""
import itertools
import math
from collections import defaultdict
import sympy as S

T = S.symbols('T')
SMALL = tuple(p for p in range(2, 51) if all(p % q for q in range(2, math.isqrt(p)+1)))


def strip(n):
    assert n > 0
    for p in SMALL:
        while n % p == 0:
            n //= p
    return n


def prime_factors(n):
    """Exhaustive trial division, not a probabilistic primality test."""
    out = []
    p = 2
    while p*p <= n:
        if n % p == 0:
            out.append(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        out.append(n)
    return out


def unit_t_constant(d, m):
    # U_(d-1)(z;1)/z^((d-1)%2), evaluated at z^2=(16-(2d+3)m)/4.
    n = d-1
    q = S.Rational(16-(2*d+3)*m, 4)
    e = sum((-1)**i*S.binomial(n-i, i)*q**((n-2*i)//2)
            for i in range(n//2+1))
    return abs(int(S.together(e).p))


def cross_constant(d, m):
    # Q_(d-1)(-m; ((2d-1)m-2(d-1))/(2d)).
    T0 = S.Rational((2*d-1)*m-2*(d-1), 2*d)
    q0, q1 = S.Integer(1), S.Integer(1-m)
    for _ in range(2, d):
        q0, q1 = q1, -m*q1-T0*q0
    return abs(int(q1.p))


def near_remainders(d, m):
    # L^i times the remainder of Q_i modulo z^2+m*z+P/L.
    L = 2*d-1
    P = m*(2*d*T+2*(d-1))-4*L*T
    u0, v0, u1, v1 = S.Integer(0), S.Integer(1), S.Integer(L), S.Integer(L)
    for _ in range(2, d):
        u2 = S.expand(L*(v1-m*u1)-T*L*L*u0)
        v2 = S.expand(-P*u1-T*L*L*v0)
        u0, v0, u1, v1 = u1, v1, u2, v2
    return S.Poly(u1, T), S.Poly(v1, T)


def near_constant(d, m):
    a, b = near_remainders(d, m)
    if S.gcd(a,b).degree() > 0:
        assert (d,m)==(4,3)
        return None
    u, v, g = S.gcdex(a,b)
    assert g.as_expr() == 1 and (u*a+v*b).as_expr() == 1
    # Clear all denominators in the verified Bezout identity.
    den = math.lcm(*(int(x.q) for x in u.all_coeffs()+v.all_coeffs()))
    assert den > 0
    return den


def full_remainders(s, d, j, t=T):
    a = s-1
    ell = t+1
    k, B = s*ell, s*t
    L = a*((2*d+1)*ell-4*d)
    M = 2*d*t*a*a+2*s*ell**2*(d+1)-4*s*ell-8*d*s*t
    P = j*M-4*B*L
    u0, v0, u1, v1 = S.Integer(0), S.Integer(1), L, a*L
    for i in range(2,d+1):
        b = k if i==2 else B
        u2 = S.expand(L*(v1-j*u1)-b*L*L*u0)
        v2 = S.expand(-P*u1-b*L*L*v0)
        u0, v0, u1, v1 = u1, v1, u2, v2
    return u1,v1


def exceptional_certificate():
    # The only nonconstant gcd in the modular near0 branch, d=4,m=3.
    s,t = S.symbols('s t')
    u,v = full_remainders(s,4,3*s,t)
    g = s*(s-1)**2*(9*t-7)**2
    u,v = S.cancel(u/g), S.cancel(v/g)
    assert S.denom(u)==S.denom(v)==1
    R = S.Poly(S.resultant(u,v,t),s)
    assert not R.is_zero
    # If a prime p>50 were a zero of R, it would divide the first
    # nonzero coefficient after removing the initial s-power.
    c=abs(int(R.terms()[-1][1]))
    assert c == 197559975894220800 and strip(c)==1
    return c


def candidates():
    out=defaultdict(set)
    max_gcd=1
    for d in range(4,14):
        unit={m:strip(unit_t_constant(d,m)) for m in range(1,17)}
        cross={m:strip(cross_constant(d,m)) for m in range(1,17)}
        near={}
        for m in range(1,17):
            c=near_constant(d,m)
            if c is not None:
                near[m]=strip(c)
        q=(d+3)//4
        # At least q distinct quadratic factors. There is at most one
        # cross factor; if t is a unit modulo s, none is cross.
        for vals in (unit,near):
            for ms in itertools.combinations(vals,q):
                g=math.gcd(*(vals[m] for m in ms))
                max_gcd=max(max_gcd,g)
                out[d].update(prime_factors(g))
        for x in cross.values():
            for ms in itertools.combinations(near,q-1):
                g=math.gcd(x,*(near[n] for n in ms))
                max_gcd=max(max_gcd,g)
                out[d].update(prime_factors(g))
    assert max_gcd==1297
    return {d:sorted(ps) for d,ps in out.items() if ps}


def exact(s,d):
    hits=[]
    a=s-1;ell=T+1;k=s*ell;B=s*T
    L=a*((2*d+1)*ell-4*d)
    M=2*d*T*a*a+2*s*ell**2*(d+1)-4*s*ell-8*d*s*T
    LP=S.Poly(L,T);KP=S.Poly(k*L*L,T);BP=S.Poly(B*L*L,T)
    for j in sorted({m*s-e for m in range(1,17) for e in range(2)
                     if 1<=m*s-e<16*(s-1)}):
        PP=S.Poly(j*M-4*B*L,T)
        u0,v0,u1,v1=S.Poly(0,T),S.Poly(1,T),LP,a*LP
        for i in range(2,d+1):
            b=KP if i==2 else BP
            u2=LP*(v1-j*u1)-b*u0;v2=-PP*u1-b*v0
            u0,v0,u1,v1=u1,v1,u2,v2
        g=S.gcd(u1,v1)
        assert not g.is_zero,(s,d,j)
        for root in S.polys.polytools.ground_roots(g):
            if root.is_Integer and root>=s:
                hits.append((j,int(root)))
    return hits


if __name__=='__main__':
    print('exceptional first nonzero coefficient:',exceptional_certificate(),flush=True)
    C=candidates()
    expected={4:[53,59,73,109,113,157,163,179,193,281,307,367,431,503,613,757,827,1297],
              6:[71,79],7:[107],8:[53,73],11:[67,89],12:[131],13:[53]}
    assert C==expected,C
    print('candidate pairs:',C,'total',sum(map(len,C.values())),flush=True)
    checks=0
    for d,ps in sorted(C.items()):
        for s in ps:
            hits=exact(s,d)
            assert not hits,(s,d,hits)
            checks+=1
            print('PASS',s,d,flush=True)
    assert checks==27
    print('PASS: every prime s>50, 4<=d<=13, all t>=s')
