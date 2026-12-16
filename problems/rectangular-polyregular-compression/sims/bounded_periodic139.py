#!/usr/bin/env python3
"""Diagnostics for the bounded-input extension. Python 3 + sympy.
The tests do not establish the unbounded theorem.
"""
from itertools import product
from random import Random
import sympy as sp


def grouped_sum_form(F, groups):
    """Returns F as a polynomial of group sums, or None on nonuniformity."""
    S = sp.symbols('S0:'+str(len(groups)))
    substitution = {g[-1]:s-sum(g[:-1]) for g,s in zip(groups,S)}
    R = sp.expand(F.subs(substitution, simultaneous=True))
    if any(v in R.free_symbols for g in groups for v in g[:-1]):
        return None
    return S,R


def generic_positive_direction(polys, xs):
    """Exact deterministic search avoiding every nonzero leading form."""
    top = []
    for F in polys:
        q = sp.Poly(F,*xs)
        assert not q.is_zero
        d = q.total_degree()
        top.append([(c,mon) for mon,c in q.terms() if sum(mon)==d])
    # Product of homogeneous forms has degree at most sum of degrees.
    # Polynomial grid lemma gives a nonzero value in [1,B]^r.
    B = 1+sum(sum(t[0][1]) for t in top)
    for direction in product(range(1,B+1),repeat=len(xs)):
        if all(sum(c*sp.prod(v**e for v,e in zip(direction,mon))
                   for c,mon in q) != 0 for q in top):
            return direction
    raise AssertionError('grid lemma contradicted')


def quotient_decoder(L, xs, p):
    """Returns modulus M and exact quotient/remainder polynomials for each residue."""
    q = sp.Poly(L,*xs)
    assert all(c>=0 for c in q.coeffs())
    den = int(sp.ilcm(*([1,1]+[c.q for c in q.coeffs()])))
    M = p*den
    for res in product(range(M),repeat=len(xs)):
        # Avoid enumerating unrealizable cases in a general usage; in the
        # theorem L is integer-valued on the whole nonnegative orthant.
        z = sp.symbols('z0:'+str(len(xs)))
        Q = sp.Poly(sp.expand(L.subs(dict(zip(xs,[r+M*v for r,v in zip(res,z)])),
                                      simultaneous=True)),*z)
        const = Q.eval(dict(zip(z,[0]*len(z))))
        assert const.q==1
        rem = int(const)%p
        R = sp.Poly((Q.as_expr()-rem)/p,*z)
        assert all(c.q==1 and c>=0 for c in R.coeffs())
        yield M,res,z,R,rem


def run():
    rng = Random(13920261213+2)
    a,b,c,d,e=sp.symbols('a b c d e')
    groups=[(a,b),(c,d,e)]
    S,T=sp.symbols('S T')
    good=bad=0
    for _ in range(400):
        expr=sum(rng.randrange(5)*S**rng.randrange(4)*T**rng.randrange(4)
                 for _ in range(6))
        F=sp.expand(expr.subs({S:a+b,T:c+d+e}))
        ans=grouped_sum_form(F,groups)
        assert ans is not None
        X,sol=ans
        assert sp.expand(sol.subs(dict(zip(X,[S,T])))-expr)==0
        good+=1
        # Add a deliberately non-group-invariant term of degree 1.
        assert grouped_sum_form(F+a,groups) is None
        bad+=1
    print('grouped polynomial identities:',good,'uniform,',bad,'nonuniform')
    x,y,z,t=sp.symbols('x y z t')
    count=0
    for _ in range(200):
        # Include many differences which vanish identically on x=y or y=z.
        polys=[(x-y),(y-z),x*x-y*z]
        for k in range(3):
            q=sp.expand(sum(rng.randrange(-3,4)*x**rng.randrange(3)*y**rng.randrange(3)*z**rng.randrange(2)
                            for i in range(4)))
            if q!=0: polys.append(q)
        dr=generic_positive_direction(polys,(x,y,z))
        base=[rng.randrange(10) for _ in range(3)]
        stride=[rng.randrange(1,4) for _ in range(3)]
        # Search after a residue rescaling, not before.
        polys=[sp.expand(F.subs(dict(zip((x,y,z),[r+m*v for r,m,v in zip(base,stride,(x,y,z))])),simultaneous=True)) for F in polys]
        dr=generic_positive_direction(polys,(x,y,z))
        for F in polys:
            assert sp.expand(F.subs(dict(zip((x,y,z),[v*t for v in dr]))))!=0
            count+=1
    print('generic ray nonvanishing checks:',count)
    # Group-uniform positive binomial forms are integer-valued and have
    # nonnegative rational coefficients. Exercise the exact residue decoder.
    count=0
    for L in [1+x+y+x*y,
              1+x*(x+1)/2+2*y,
              2+x*(x+1)*(x+2)/6+y,
              3+x*(x+1)/2*y*(y+1)/2]:
        for p in (1,2,3):
            for M,res,Z,Q,rem in quotient_decoder(sp.expand(L),(x,y),p):
                for vals in ((0,0),(1,3),(4,2)):
                    n=[r+M*v for r,v in zip(res,vals)]
                    actual=int(L.subs(dict(zip((x,y),n))))
                    assert actual==p*int(Q.eval(dict(zip(Z,vals))))+rem
                    count+=1
    print('exact positive quotient-decoder evaluations:',count)
    # A symbolic label collision need not be regular. Generic separation
    # is intentionally not claimed on the full grid.
    assert (x*x-y).subs({x:3,y:9})==0
    assert sp.expand((x*x-y).subs({x:2*t+1,y:3*t+1}))!=0
    print('all checks passed')

if __name__=='__main__': run()
