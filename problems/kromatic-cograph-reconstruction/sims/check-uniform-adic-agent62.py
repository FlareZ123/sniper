"""Exact scalar/polynomial replays for the fixed-type uniform multiplicity theorem.

Checks the clearing-denominator defect, modular multiplicity bound,
and pure-p-power local weighted Gauss crossover.  The analytic/adic
proof is in uniform-multiplicity-adic-agent62.md; this is regression only.
"""
from fractions import Fraction
from math import gcd, lcm
from random import Random
import sympy as sp

x = sp.Symbol('x')

def vp(a, p):
    a = int(a)
    if not a:
        return None
    n = 0
    while a % p == 0:
        a //= p
        n += 1
    return n

def poly(expr):
    return sp.Poly(expr, x, domain=sp.ZZ)

def weighted_gauss(P, a, p, delta):
    T = P.shift(a)
    vals = [(Fraction(vp(c, p)) + i[0] * delta, i[0])
            for i, c in T.terms() if c]
    v = min(v for v, _ in vals)
    return v, sorted(i for w, i in vals if w == v)

def mod_mult_at(P, a, p):
    terms = P.shift(a).terms()
    return min(i[0] for i,c in terms if int(c) % p)

def data(types, ns, t, s):
    fs = [poly(x**a+x**b-1) for a,b in types]
    F = poly(x)
    H = poly(x)**t
    for f,n in zip(fs, ns):
        F *= f
        H *= f**n
    B = t*F.exquo(poly(x))
    for f,n in zip(fs, ns):
        B += n*F.exquo(f)*f.diff()
    L = poly(1-x**s+(x-1)**s)
    N = H-L
    D = L*B-F*L.diff()
    Delta = F.degree()+s
    assert F*H.diff() == B*H
    assert F*N.diff()-B*N == D
    assert D.eval(1)==s and D.degree()<=Delta
    return fs,F,H,L,N,D,Delta


def is_prime_power(n,p):
    while n%p==0:
        n//=p
    return n==1

def check_mod(data_, s, p):
    fs,F,H,L,N,D,Delta=data_
    v=vp(s,p)
    assert vp(sp.gcd_list(D.all_coeffs()),p)<=v
    if not is_prime_power(s,p):
        # Factorization over F_p gives algebraic-root multiplicities, since
        # irreducible polynomials over finite fields are separable.
        _, fac = sp.factor_list(N.as_expr(), modulus=p)
        assert all(m <= p**v*(Delta+1) for _,m in fac)
        return 1,0
    else:
        k=vp(sp.gcd_list(L.all_coeffs()),p)
        assert 1 <= k <= v
        L0=poly(L.as_expr()/p**k)
        checks=0
        for a in range(p):
            if H.eval(a)%p:
                continue
            m=mod_mult_at(H,a,p)
            ell=mod_mult_at(L0,a,p)
            if m <= ell+k*Delta:
                continue
            d=Fraction(k,m-ell)
            lo=d/2
            hi=(d+Fraction(1,Delta))/2
            vl,il=weighted_gauss(N,a,p,lo)
            vh,ih=weighted_gauss(N,a,p,hi)
            assert vl == m*lo and il == [m], (p,s,a,m,ell,d,vl,il)
            assert vh == k+ell*hi and ih == [ell], (p,s,a,m,ell,d,vh,ih)
            vd,_=weighted_gauss(D,a,p,d)
            assert vd < v+1
            checks+=1
        return 0,checks


def prime_power(n):
    if n==1:
        return True
    p=min(q for q in range(2,n+1) if n%q==0)
    return is_prime_power(n,p)

def check_connectivity(es):
    M=2*lcm(*es)
    roots=sorted({(2*j+1)*(M//(2*e))%M for e in es for j in range(e)})
    seen={roots[0]}
    while True:
        nxt=seen|{b for a in seen for b in roots if prime_power(M//gcd(M,a-b))}
        if nxt==seen:
            break
        seen=nxt
    assert len(seen)==len(roots), es


def main():
    rng=Random(6205)
    types=[(4,3),(12,2),(2,2),(3,1)]
    generic=pure=0
    for j in range(24):
        s=rng.choice([3,4,5,6,8,9,10,12,15,25])
        ns=[rng.randrange(0,7) for _ in types]
        if not any(ns): ns[0]=1
        t=rng.randrange(0,9)
        P=data(types,ns,t,s)
        for p in (2,3,5,7):
            a,b=check_mod(P,s,p); generic+=a; pure+=b
    # Force high-multiplicity local slopes at p=2,3,5,7 while keeping degree moderate.
    for p,s in [(2,4),(3,3),(3,9),(5,5),(7,7)]:
        P=data([(2,1)],[40],80,s)
        a,b=check_mod(P,s,p); generic+=a; pure+=b
    for j in range(100):
        es=[rng.randrange(1,21) for _ in range(rng.randrange(1,5))]
        check_connectivity(es)
    print(f'PASS: {generic} modular multiplicity checks, {pure} exact local Gauss crossovers, 100 root-union connectivity checks')

if __name__=='__main__':
    main()
