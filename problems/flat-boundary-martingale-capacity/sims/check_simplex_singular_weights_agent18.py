"""Exact symbolic expansion of the perturbation Hessian/flux identity.

The perturbation is linear and permutation-equivariant in e, with sum e=0,
so one vector (1,-1,0,...) suffices in each tested dimension. This is a
finite regression check; the all-dimensional derivation is in the note.
Requires sympy.
"""
import sympy as sp

for d in range(2, 9):
    s = sp.symbols('s1:' + str(d + 1))
    t = 1 - sum(s)
    e = [1, -1] + [0] * (d - 2)
    E = sum(a * b for a, b in zip(s, e))
    K = {}
    c = sp.Rational(1, (d + 1) * (d + 2))
    A = sp.Rational(1, 2 * d * (d + 1))
    lbar = sp.Rational(d + 2, 2 * d)
    for i in range(d):
        G = c * (e[i] * (sp.Rational(d + 4, 2) - sp.Rational(d + 2, 2)*t)
                 + sp.Rational(d - 2, 2)*E)
        K[-1, i] = t*t*s[i]*(A+G)
    for i in range(d):
        for j in range(i + 1, d):
            F = c * ((e[i] + e[j]) * (1+t-sp.Rational(d + 2, 2)*t*t)
                     - E*(1+2*t))
            K[i, j] = s[i]*s[j]*(A*(1+t)+F)
    def get(i, j):
        return K[min(i, j), max(i, j)]
    div = sum(sp.diff(v, s[j], 2) if i == -1 else
              sp.diff(v, s[i], 2)-2*sp.diff(v, s[i], s[j])+sp.diff(v, s[j], 2)
              for (i, j), v in K.items())
    assert sp.expand(div + 1-lbar*(1-t)-E) == 0
    for i in range(d):
        flux = sum(sp.diff(get(i, j), s[i]).subs(s[i], 0)
                   for j in range(-1, d) if j != i)
        assert sp.expand(flux - c*(lbar+e[i])) == 0
    print('PASS dimension', d)
