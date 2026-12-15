#!/usr/bin/env python3
"""Finite CRT and local-point regressions for quartic_selmer_obstruction-agent7.
The sieve, global rank, and actual pair multiplicity are not certified here.
"""
from itertools import product
from math import comb, gcd, isqrt, prod

def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))

def legendre(a, p):
    z = pow(a % p, (p - 1) // 2, p)
    return 0 if z == 0 else (1 if z == 1 else -1)

def root_mod_p2(p, rhs):
    a = next(i for i in range(1, p) if (i * i - rhs) % p == 0)
    k = ((rhs - a*a)//p) * pow(2*a, -1, p) % p
    r = a + k*p
    assert (r*r-rhs) % (p*p) == 0
    return r

def crt(cs):
    x, m = 0, 1
    for a, q in cs:
        assert gcd(m, q) == 1
        x += ((a-x) * pow(m, -1, q) % q)*m
        m *= q
    return x, m

def vp(n, p):
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e

def choose(m):
    # For the finite checks choose the smaller primes with the required
    # mutual symbols, not necessarily q=1 mod 120*product(P).
    ps = [p for p in range(121, 5000, 120) if prime(p)]
    P = ps[:m]
    Q = [q for q in range(121, 150000, 120)
         if q not in P and prime(q)
         and all(legendre(q,p) == 1 for p in P)][:m]
    assert len(P) == len(Q) == m
    return P, Q

def construct(P, Q):
    # choose any compatible odd residue mod32 that is 5 mod2
    cx, cy = [(5,32), (5,7), (1,5)], [(5,32), (5,7), (1,5)]
    for p in P:
        cx.append((root_mod_p2(p,5+p), p*p))
        cy.append((root_mod_p2(p,5), p*p))
    for q in Q:
        cx.append((q, q*q))
        cy.append((root_mod_p2(q,5), q*q))
    x0,W = crt(cx)
    y0,W2 = crt(cy)
    assert W == W2 and W == 32*5*7*prod(P)**2*prod(Q)**2
    if x0 == 0: x0 += W
    if y0 == 0: y0 += W
    y0 += W
    assert 0 < x0 <= W < y0 <= 2*W
    return x0,y0,W

def values(x,y):
    assert x % 2 == y % 2 == 1
    a,b = (x-5)//2,(y-5)//2
    D = comb(a+4,4)+comb(b+4,4)
    M,L = 12*D+1,384*D+7
    assert 32*M == (x*x-5)**2+(y*y-5)**2
    assert L == (x*x+y*y-5)**2-2*(x*y)**2
    assert D % 7 == 2 and gcd(M,L) == 1
    return M,L

def has_simple_point(A,B,d,p):
    # only calls made for known p|B or known local-square d.
    if d % p and legendre(d,p) == 1:
        return True
    if d % p == 0:
        assert B % d == 0 and vp(abs(B),p) >= 2
        return legendre((d+A+B//d)%p,p) == 1
    assert B % d == 0
    return any(legendre((d + A*v*v + (B//d)*v**4)%p,p) == 1
               for v in range(p))

def check(P,Q):
    x0,y0,W = construct(P,Q)
    assert set(P).isdisjoint(Q)
    assert all(p % 120 == 1 and prime(p) for p in P+Q)
    assert all(legendre(p,q) == legendre(q,p) == 1 for p in P for q in Q)
    PP,QQ = prod(P)**2,prod(Q)**2
    for t in (1,2,7,W):
        M,L = values(x0+W*t, y0+W*t)
        assert all(vp(M,p) == 2 and L % p for p in P)
        assert all(vp(L,q) == 2 and M % q for q in Q)
        for A,B,own,other in [(10,-L,Q,P),(-20,128*M,P,Q)]:
            for exponents in product((0,1), repeat=len(own)):
                d=prod(p for p,b in zip(own,exponents) if b)
                assert d % 120 == 1 and B % d == 0
                assert all(has_simple_point(A,B,d,p) for p in own+other)
    # Check the rho(p)<=8 condition directly for small primes and selected
    # primes. This is diagnostic only; the coefficient proof is in the note.
    for p in sorted(set([p for p in range(2,100) if prime(p)] + P+Q)):
        roots=0
        for t in range(1,p+1):
            M,L=values(x0+W*t,y0+W*t)
            assert M % PP == L % QQ == 0
            roots += ((M//PP)*(L//QQ)) % p == 0
        assert roots == 0 if p <= 7 or W % p == 0 else roots <= 8
    print("CRT, valuations, roots, controlled local witnesses PASS",P,Q)

assert {comb(a+4,4)%7 for a in range(7)} == {0,1,5}
for p in range(7,100):
    if not prime(p): continue
    for A in (10,-20):
        squares = {n*n % p for n in range(1,p)}
        for d in range(1,p):
            assert any((d+A*v*v)%p in squares for v in range(p))
for m in (1,2,3):
    check(*choose(m))
check(choose(2)[0],[])
print("All finite local checks passed; no assertion of global solvability.")
