#!/usr/bin/env python3
"""Exact Bernstein positivity certificate. Requires SymPy; no floats."""
from itertools import product
from math import comb, lcm
import sympy as sp

P, R, S, v, x, y, t = sp.symbols('P R S v x y t')
A, B = R*v, S
d = A+B
p, r, s = (1+P)/2, (1-R)/2, (1+S)/2
Q = sp.expand(8*(A**3*p*p*(1-p)+B**3*r*r*(1-r)
    + A*A*B*(s*s+p*(2*s-3*s*s))
    + A*B*B*(s*s+r*(2*s-3*s*s))))
H = sp.expand(d*d - P*A*A - R*S*S*(v*v+(1-v)**2))
F = sp.expand(2*Q*d**3-H*H*(3*d*d-H))

def check(name, expr, variables, expected_degrees):
    p = sp.Poly(sp.cancel(expr), *variables, domain=sp.ZZ)
    deg = p.degree_list()
    assert deg == expected_degrees, (name, deg)
    keys = list(product(*(range(i+1) for i in deg)))
    c = dict.fromkeys(keys, 0)
    c.update({idx:int(a) for idx,a in p.terms()})
    scale = 1
    for j,dj in enumerate(deg):
        M = lcm(*(comb(dj,i) for i in range(dj+1)))
        scale *= M
        weights = [[comb(k,i)*(M//comb(dj,i)) for i in range(k+1)]
                   for k in range(dj+1)]
        c = {idx: sum(w*c[idx[:j]+(i,)+idx[j+1:]]
                      for i,w in enumerate(weights[idx[j]]))
             for idx in keys}
    assert min(c.values()) >= 0, (name,min(c.values()))
    print(name, 'degrees', deg, 'coefficients',len(c),
          'positive',sum(a>0 for a in c.values()), 'zero',sum(a==0 for a in c.values()),
          'integer scale',scale, 'max',max(c.values()))
    return c

if __name__ == '__main__':
    check('P>=0', F/R, (P,R,S,v), (3,5,7,6))
    check('P<=0, R<=S^2', F.subs({P:-x,R:y*S*S}, simultaneous=True)/(y*S**8),
          (x,y,S,v), (3,5,7,6))
    check('P<=0, R>=S^2', F.subs({P:-x*y*y,R:t*t,S:t*y}, simultaneous=True)/t**6,
          (x,t,y,v), (3,9,9,6))
    print('PASS: all three polynomial boxes have nonnegative Bernstein coefficients.')
