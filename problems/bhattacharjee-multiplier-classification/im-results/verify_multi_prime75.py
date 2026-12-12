#!/usr/bin/env python3
"""Independent exact A24 quartic replay and new two-prime quadratic example.
Requires SymPy 1.14.0. All polynomials, Sturm sequences and modular tests
are exact; the number-field/class-field implications are in the manuscript.
"""
from math import isqrt
import sympy as s
from sympy.polys.domains import ZZ
from sympy.polys.galoistools import gf_irreducible_p

X = s.symbols('X')


def poly(f):
    return s.Poly(f, X, domain=ZZ)


def from_ascending(a):
    return s.Poly.from_list(list(reversed(a)), X, domain=ZZ)


def prime(p):
    return p == 2 or (p > 2 and p % 2 == 1 and
                      all(p % d for d in range(3, isqrt(p)+1, 2)))


def irreducible_mod(f, p):
    return (int(f.LC()) % p == 1 and
            gf_irreducible_p([int(a) % p for a in f.all_coeffs()], p, ZZ))


def sturm_variations(f):
    seq = f.sturm()
    plus = [int(s.sign(g.LC())) for g in seq]
    minus = [v*(-1)**g.degree() for v, g in zip(plus, seq)]
    def var(a):
        return sum(x != y for x, y in zip(a, a[1:]))
    return var(minus), var(plus)


def inverse_interpolation(A, B, p, k):
    r0 = s.invert(A, B)
    phi0 = ((1-p**k)*r0).set_domain(ZZ)
    assert (A*phi0+poly(p**k)-poly(1)).rem(B).is_zero
    return phi0


def replay_a24():
    p, k, N, ell, i = 3538841020417, 4, 32, 11, 882607742463
    A = poly(X*(X-1))
    B1, B2 = poly((X-4)**2+N*N), poly((X-8)**2+N*N)
    B = B1*B2
    phi0 = inverse_interpolation(A, B, p, k)
    assert phi0 == from_ascending([
        242715934523513923597004115507527319269181364224,
        3265474414992819409923339205148008404137295744,
        72135549930085770092274946698930219576337344,
        2890018816540370963641820997196833013141464])
    H0 = from_ascending([7319745023153,7260309004767,14307174899376,
        9362199666054,29875446329851,15830598886374,7097206361667,
        7819793573429,1])
    H = H0+10**20*p*ell*A*B
    phi = phi0+B*H
    F = A*phi+poly(p**k)
    assert prime(p) and prime(ell) and p % k == 1 and i*i % p == p-1
    assert F.degree() == 14 and phi.degree() == 12
    assert F.eval(0) == F.eval(1) == p**k
    assert (F-poly(1)).rem(B).is_zero
    assert irreducible_mod(phi, p) and irreducible_mod(F, ell)
    assert all(phi.eval(a) % p and B.eval(a) % p for a in (0,1))
    assert sturm_variations(F) == (7,7)
    inv = pow(N, -1, p)
    def symbol(a,b):
        t = (a-b)*inv % p
        return pow((t-i)*pow(t+i,3,p)%p, (p-1)//4, p)
    W = [[symbol(a,b) for a in (0,1)] for b in (4,8)]
    assert W == [[2656233277954,1],[1,2656233277954]]
    assert W[0][0]**2 % p == p-1
    print('A24: exact degree-14 quartic certificate PASS; Sturm (7,7);', W)


def two_prime_example():
    p,q,k,N,ell = 319681,3456001,2,8,13
    A,C = poly(X),poly(X-1)
    B1,B2 = poly((X-11)*(X-3)),poly((X-12)*(X-4))
    B=B1*B2
    assert all(prime(t) for t in (p,q,ell)) and len({p,q,ell})==3
    assert p*p % 1045440 == q*q % 1045440 == 1
    phi0 = inverse_interpolation(A,B,p,k)
    assert phi0 == poly(64517640*X**3-1935529200*X**2+19677880200*X-77421168000)
    F0=A*phi0+poly(p*p)
    Hc=18032365560
    assert F0.eval(1)+B.eval(1)*Hc == q*q
    H=from_ascending([6443964741574,9235310837748,589609685002,
        6102944106288,2723806496071,2923674777121,13711508332075,
        1158366834786,1])
    W=A*B*C
    H=H+10**30*p*q*ell*A*B*C
    phi=phi0+B*Hc+B*C*H
    F=A*phi+poly(p*p)
    assert F.degree()==14 and F.LC()==1 and phi.degree()==13 and phi.LC()==1
    assert F.eval(0)==p*p and F.eval(1)==q*q
    assert (F-poly(1)).rem(B).is_zero
    assert irreducible_mod(phi,p) and phi.eval(0)%p
    Fq=s.Poly(F,X,modulus=q)
    G=Fq.exquo(s.Poly(C,X,modulus=q)).set_domain(ZZ)
    assert G.degree()==13 and irreducible_mod(G,q) and G.eval(1)%q
    assert irreducible_mod(F,ell)
    vm,vp=sturm_variations(F)
    assert vm==vp
    symbols=[[pow(int(Bi.eval(a))%l,(l-1)//2,l) for a,l in ((0,p),(1,q))]
             for Bi in (B1,B2)]
    assert symbols==[[p-1,1],[1,q-1]]
    print('A75: exact degree-14 two-prime example PASS; Sturm', (vm,vp),
          '; Artin residues',symbols)
    print('Norms:',p*p,q*q,'; p and q distinct, both local factors simple.')


if __name__=='__main__':
    replay_a24()
    two_prime_example()
