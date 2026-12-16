#!/usr/bin/env python3
"""Exact finite diagnostics for the Plucker/divisibility reduction (not its proof).

Compare row-lattice membership against canonical column HNF; test projective
Bezout gcd bounds, normalized residue divisibilities, and Pell orbit coverage.
Requires Python 3 and SymPy. Deterministic seed; no floating-point arithmetic.
"""
from itertools import combinations, product
from functools import reduce
from math import gcd, lcm, isqrt
from random import Random
import sympy as sp
from sympy.matrices.normalforms import hermite_normal_form

rng = Random(951219)

def parity(xs):
    return (-1) ** sum(a > b for i, a in enumerate(xs) for b in xs[i + 1:])


def check_membership(R, J, w):
    e, d = R.shape
    ps = {A: int(R[list(A), :].det()) for A in combinations(range(e), d)}
    assert any(ps.values())
    def p(A):
        A = tuple(map(int,A))
        if len(set(A)) != d:
            return 0
        return parity(A) * ps[tuple(sorted(A))]
    def pw(A):
        return sum(w[i] * p((i,) + tuple(A)) for i in range(e))
    # Choose the largest possible rank s and an actual complementary tuple.
    for s in range(min(d, len(J)), -1, -1):
        pivots = [(U, H) for U in combinations(J, s)
                  for H in combinations(range(e), d - s) if p(U + H)]
        if pivots:
            U, H = pivots[0]
            break
    assert all(not p(A + H2) for A in combinations(J, s + 1)
               for H2 in combinations(range(e), d-s-1)) if s < d else True
    if s == 0:
        predicted = all(pw(A) == 0 for A in combinations(range(e), d-1))
    else:
        in_span = (s == d or all(pw(A + H2) == 0 for A in combinations(J, s)
                   for H2 in combinations(range(e), d-s-1)))
        g = reduce(gcd, (p(A + H) for A in combinations(J, s)), 0)
        assert g > 0
        predicted = in_span and all(pw(A + H) % g == 0
                                    for A in combinations(J, s-1))
    # Independent canonical lattice comparison, including rank-zero matrices.
    r_w = sp.Matrix(1, e, w) * R
    sub = R[list(J), :] if J else sp.zeros(0, d)
    expected = hermite_normal_form(sub.T) == hermite_normal_form(sub.col_join(r_w).T)
    assert predicted == expected, (R, J, w, predicted, expected)
    # Exact integer pivot reconstruction, all d-minors common scaled.
    P = next(A for A, v in ps.items() if v)
    pivot = p(P)
    Q = sp.Matrix(e, d, lambda i, t: p(P[:t] + (i,) + P[t+1:]))
    assert all(int(Q[list(A), :].det()) == pivot ** (d-1) * v for A, v in ps.items())
    return s, expected


def rank_diagnostics():
    counts = {}
    for d, e, total in [(1, 4, 300), (2, 4, 1000), (3, 5, 800), (4, 6, 300)]:
        for trial in range(total):
            while True:
                R = sp.Matrix(e, d, lambda i,j: rng.randrange(-4, 5))
                if trial % 4 == 0:
                    R[0,:] = sp.zeros(1,d)
                if trial % 5 == 0:
                    R[1,:] = 2*R[0,:]
                if R.rank() == d:
                    break
            J = tuple(i for i in range(e) if rng.randrange(2))
            w = [rng.randrange(-5, 6) if trial % 3 or i in J else 0 for i in range(e)]
            s, good = check_membership(R, J, w)
            counts[(d,s,good)] = counts.get((d,s,good),0)+1
    print('ROW LATTICE AND PIVOT RECONSTRUCTION PASS', sum(counts.values()), sorted(counts.items()))

s,t,u = sp.symbols('s t u')


def axis_constant(forms, fixed):
    polys = [sp.Poly(f.subs({fixed: 1, (t if fixed == s else s): u}),u,domain=sp.QQ) for f in forms]
    g = polys[0]
    co = [sp.Poly(1,u,domain=sp.QQ)]
    for f in polys[1:]:
        a,b,h = sp.gcdex(g,f)
        co = [c*a for c in co]+[b]
        g = h
    assert g.degree() == 0
    co = [c/g.LC() for c in co]
    co = [sp.Poly(c,u,domain=sp.QQ) for c in co]
    assert sum((c*f for c,f in zip(co,polys)),sp.Poly(0,u,domain=sp.QQ)) == sp.Poly(1,u,domain=sp.QQ)
    return lcm(*(int(x.q) for c in co for x in c.all_coeffs()))


def bound(forms):
    return axis_constant(forms,s)*axis_constant(forms,t)


def ev(f,x,y):
    return int(f.subs({s:x,t:y}))


def binary_diagnostics():
    examples = [
        ([2*s+3*t,5*s-t], 7*s+2*t),
        ([(s*s-2*t*t)*(s+t),(s*s-2*t*t)*(2*s-t)], s**3),
        ([(s*s-2*t*t)*(s+t),(s*s-2*t*t)*(2*s-t)], (s*s-2*t*t)*t),
        ([(s-t)*(s+t)*(s+2*t),(s-t)*(s+t)*(3*s-t)],(s-t)*t*t),
        ([(s**3-2*t**3)*(s+t),(s**3-2*t**3)*(s-2*t)],t**4),
        ([6*s*s,10*t*t,15*s*t],s*s+t*t),
        ([3*s*s,6*s*t],9*s*t),
        ([4*s*s+2*t*t,6*s*t],t*t),
        ([sp.Integer(6),sp.Integer(10)],sp.Integer(14)),
    ]
    checks=zero=positive=0
    for fs,h in examples:
        fs=[sp.Poly(f,s,t,domain=sp.ZZ) for f in fs]
        hp=sp.Poly(h,s,t,domain=sp.ZZ)
        H=reduce(sp.gcd,fs).primitive()[1]
        gs=[f.exquo(H).as_expr() for f in fs]
        R=sp.gcd(H,hp).primitive()[1]
        H1=H.exquo(R).as_expr(); h1=hp.exquo(R).as_expr()
        Cg=bound(gs); Ch=bound([H1,h1]); assert Cg>0 and Ch>0
        for x,y in product(range(-25,26),repeat=2):
            if gcd(x,y)!=1: continue
            fvals=[ev(f.as_expr(),x,y) for f in fs]
            hv=ev(h,x,y); orig=reduce(gcd,fvals,0)
            expected=(hv==0 if orig==0 else hv%orig==0)
            if ev(R.as_expr(),x,y)==0 or ev(H1,x,y)==0:
                zero+=1; continue
            gv=[ev(g,x,y) for g in gs]; gval=reduce(gcd,gv,0)
            assert gval>0 and Cg%gval==0
            b=ev(H1,x,y); hval=ev(h1,x,y)
            assert Ch%gcd(b,hval)==0
            modulus=abs(b)*Cg
            x0,y0=x%modulus,y%modulus
            gd=reduce(gcd,[Cg]+[ev(g,x0,y0) for g in gs])
            predicted=(ev(h1,x0,y0)%(abs(b)*gd)==0)
            assert gd==gval and predicted==expected,(fs,h,x,y)
            if predicted:
                assert abs(b)<=Ch
                positive+=1
            checks+=1
    print('BINARY GCD BOUNDS AND RESIDUE EQUIVALENCE PASS',checks,'positive',positive,'exceptional',zero)


def norm_pairs(delta,N,Ybound):
    for y in range(-Ybound,Ybound+1):
        xx=N+delta*y*y
        if xx>=0:
            x=isqrt(xx)
            if x*x==xx:
                yield x,y
                if x: yield -x,y


def mulpell(a,b,delta):
    return a[0]*b[0]+delta*a[1]*b[1],a[0]*b[1]+a[1]*b[0]


def pell_diagnostics():
    checks=orbits=0
    for D,unit in [(2,(3,2)),(3,(2,1)),(5,(9,4)),(6,(5,2)),(7,(8,3)),(10,(19,6)),(13,(649,180))]:
        u,v=unit; assert u*u-D*v*v==1
        for N in list(range(-10,0))+list(range(1,11)):
            # |alpha| < eps < u+v*(D+1), |alpha'|<=|N|.
            Yb=u+v*(D+1)+abs(N)
            roots=set(norm_pairs(D,N,Yb))
            target=set(norm_pairs(D,N,200))
            generated=set()
            for a in roots:
                # Test orbit residues for several moduli, and exact small points.
                for M in (2,5,12):
                    seen=set(); b=(a[0]%M,a[1]%M)
                    while b not in seen:
                        seen.add(b)
                        p,q=mulpell(b,unit,D); b=p%M,q%M
                    assert b==(a[0]%M,a[1]%M)
                b=a
                for _ in range(21):
                    if abs(b[1])<=200:generated.add(b)
                    b=mulpell(b,unit,D)
                b=a
                for _ in range(21):
                    if abs(b[1])<=200:generated.add(b)
                    b=mulpell(b,(u,-v),D)
                orbits+=1
            assert target<=generated
            assert all(x*x-D*y*y==N for x,y in generated)
            checks+=len(target)
    print('PELL FINITE ORBIT AND RESIDUE DIAGNOSTICS PASS',checks,'small solutions',orbits,'representatives checked')

if __name__=='__main__':
    rank_diagnostics()
    binary_diagnostics()
    pell_diagnostics()
