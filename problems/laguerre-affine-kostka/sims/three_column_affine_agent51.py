#!/usr/bin/env python3
"""Independent exact diagnostics for three-column-affine-agent51.md.

Finite checks are diagnostic only. The manuscript proves all parameter ranges.
Direct elementary-product coefficients below independently select subsets of
alphabet variables, without using the manuscript's ballot-number formula.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from math import comb
import json
import sympy as sp


@lru_cache(None)
def picks(mu, degree):
    groups = tuple(Counter(mu).items())
    out = defaultdict(int)
    def select(index, left, count, residual):
        if index == len(groups):
            if left == 0:
                out[tuple(sorted(filter(None, residual), reverse=True))] += count
            return
        exponent, multiplicity = groups[index]
        for used in range(min(left, multiplicity)+1):
            select(index+1, left-used, count*comb(multiplicity, used),
                   residual+(exponent-1,)*used+(exponent,)*(multiplicity-used))
    select(0, degree, 1, ())
    return tuple(out.items())


@lru_cache(None)
def elementary_product(mu, degrees):
    if not degrees:
        return int(not mu)
    if degrees[0] > len(mu):
        return 0
    return sum(count*elementary_product(rest, degrees[1:])
               for rest, count in picks(mu, degrees[0]))


def coefficient(mu, degrees):
    if min(degrees) < 0:
        return 0
    return elementary_product(mu, tuple(sorted((k for k in degrees if k), reverse=True)))


def factor(degrees, p, q):
    x, y, z = degrees
    return (x*y+x*z+y*z)**p*(x*y*z)**q


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def ballot(delta, j):
    return choose(delta + 2*j, j) - choose(delta + 2*j, j-1) if j >= 0 else 0


def r_formula(a, b, c, u, v, w):
    a -= u
    b -= u
    c -= u
    delta, p, q = a-b, b-v, c
    assert w == delta + 2*p + q
    return sum((choose(v, s)-choose(v, s-1))*choose(w, q-s)*ballot(delta, p+s)
               for s in range(v+2))


def symbolic_checks():
    checks = 0
    def equal(left, right=0):
        nonlocal checks
        numerator = sp.fraction(sp.together(left-right))[0]
        assert sp.expand(numerator) == 0
        checks += 1

    a, b, c, u, t = sp.symbols('a b c u t')
    P = (a+2)*(b+1)-c*(a+b+2)
    equal(1-b/(a+1)-c/(b+1)+b*c/((a+1)*(a+2)),
          (a-b+1)*P/((a+1)*(a+2)*(b+1)))
    equal((a-u+2)*(b-u+1)-(c-u)*(a+b-2*u+2), P+u*(2*c-u-1))

    n, k, tau, h, delta, d = sp.symbols('n k tau h delta d')
    m = n+k
    cubic = ((n+h+1)*(tau+m+3*h+1)*(tau+m+k+h+2)
             -(h+1)*(tau+2*m+2*h+2)*(tau+2*m+2*h+1))
    equal(sp.diff(cubic, h, 2), -6*h-2*m)
    equal(cubic.subs(h, m), (n*tau-k*(k+1))*(tau+4*m+1))
    equal(cubic.subs({h: 0, k: -d, tau: delta+2*d}),
          n*delta**2+(d*(n+1)+n*(2*n+1))*delta+d*(n+1)*(n+2)+n*(n-1)*(n+1))
    equal(sp.diff(cubic.subs(h, 0), tau), 2*n*tau+k*(3*n-1)+2*n*n+n)
    equal(cubic.subs({h: 0, tau: k*(k+1)/n}),
          m*(k**3+2*k*k*n+k*k+2*k*n*n+k*n+n**3-n)/n)
    equal(P.subs({a: m+n+delta, b: m+n, c: m+1}),
          n*(delta-2*k)-k*(k+1))

    r, l, z = sp.symbols('r l z')
    def rho(r, l):
        return ((r+1)*(tau+2*m+2*l+2)*(tau+2*m+2*l+1)
                /((tau+m+r+2*l+1)*(n+l+1)*(tau+m+k+l+2)))
    balanced = (((h+1)**2-z*z)/((n+h+1)**2-z*z)
                *((tau+2*m+2*h+2)**2-4*z*z)/((tau+m+3*h+1)**2-z*z)
                *((tau+2*m+2*h+1)**2-4*z*z)/((tau+m+k+h+2)**2-z*z))
    equal((rho(r, l)*rho(l, r)).subs({r: h+z, l: h-z}), balanced)

    triples = ((a,b,c),(a+1,b-1,c),(a,b+1,c-1),
               (a+1,b+1,c-2),(a+2,b-1,c-1),(a+2,b,c-2))
    Q = [sp.prod(1+x*t for x in row) for row in triples]
    A,E,F,B,C,D = Q
    dd = a-b+1
    for left,right in ((A-E,dd*(t*t+c*t**3)),
                       (F-C,2*dd*(t*t+(c-1)*t**3)),
                       (A-F,(b-c+1)*(t*t+a*t**3)),
                       (E-C,(a-c+2)*(t*t+(b-1)*t**3)),
                       (B-D,dd*(t*t+(c-2)*t**3))):
        equal(left,right)
    A,E,F,B,C,D,PA,PE,PF,PB,PC,PD = sp.symbols('A E F B C D PA PE PF PB PC PD')
    equal(A*PA-E*PE-F*PF+B*PB+C*PC-D*PD,
          (A+C-E-F)*PA+(F-C)*(PA-PF)+(B-D)*PB+D*(PB-PD)
          +(E-2*C)*(PA-PE)+C*(2*(PA-PE)-(PF-PC)))
    return checks


def run(limit=18):
    symbolic = symbolic_checks()
    contents = pairs = weighted = eligible = excluded = 0
    marks = ((0,0),(1,0),(0,1),(2,0),(1,1),(0,2),(4,1),(1,4))
    for a in range(2,limit+1):
        for b in range(2,a+1):
            for c in range(2,b+1):
                ts = ((a,b,c),(a+1,b-1,c),(a,b+1,c-1),
                      (a+1,b+1,c-2),(a+2,b-1,c-1),(a+2,b,c-2))
                N = a+b+c
                P = (a+2)*(b+1)-c*(a+b+2)
                if P<0:
                    # The sharpness claim concerns R, not the full determinant.
                    mu = (1,)*N
                    A,E,F,B,C,D = [coefficient(mu,row) for row in ts]
                    assert A+C-E-F < 0
                    excluded += 1
                    continue
                eligible += 1
                for u in range(c+1):
                    for v in range((N-3*u)//2+1):
                        w = N-3*u-2*v
                        mu = (3,)*u+(2,)*v+(1,)*w
                        A,E,F,B,C,D = [coefficient(mu,row) for row in ts]
                        R = A+C-E-F
                        assert R == r_formula(a,b,c,u,v,w), (a,b,c,u,v,w,R)
                        assert R>=0 and E>=2*C and F>=C and B>=D
                        contents += 1
                        for p,q in marks:
                            value = sum(sign*coef*factor(row,p,q)
                                        for sign,coef,row in zip((1,-1,-1,1,1,-1),(A,E,F,B,C,D),ts))
                            assert value>=0, (a,b,c,u,v,p,q,value)
                            weighted += 1
                        if u or v>2*c-2:
                            continue
                        delta,pp = a-b,b-v
                        def rho(s):
                            return Fraction((c-s)*(delta+2*pp+2*s+2)*(delta+2*pp+2*s+1),
                                            (delta+2*pp+s+1)*(pp+s+1)*(delta+pp+s+2))
                        for i in range((v+1)//2):
                            j = v+1-i
                            if j>c:
                                continue
                            Wi=choose(w,c-i)*ballot(delta,pp+i)
                            Wj=choose(w,c-j)*ballot(delta,pp+j)
                            assert Wi>=Wj>0
                            for s in range(i,j):
                                assert rho(s)*rho(v-s)<=1
                                pairs += 1
    result = dict(status='PASS',maximum_first_column=limit,
                  symbolic_identities=symbolic,eligible_shapes=eligible,
                  excluded_shapes_with_negative_squarefree_R=excluded,
                  exact_content_formula_cases=contents,
                  paired_ratio_checks=pairs,weighted_parameter_coefficients=weighted)
    print(json.dumps(result,sort_keys=True,indent=2))
    return result


if __name__ == '__main__':
    run()
