#!/usr/bin/env python3
"""Exact symbolic certificate for rank-four affine Hankel TN at z=0.
All computations in ZZ[x,c,q...] or ZZ[x,t,u...]. No sampled bound on
heights: u_i are independent nonnegative symbolic gap variables.
Requires SymPy. See companion manuscript for the Cauchy-Binet argument.
"""
from itertools import combinations
import sympy as sp

x, c, t = sp.symbols('x c t')
M = 3


def T_coeff(h):
    return [sp.expand(h[j+1] - (j+2+c)*(h[j+2] if j+2 < len(h) else 0))
            for j in range(len(h)-1)]


def free_column(m, q):
    """Column (T^m p_q,...,p_q), with free coefficient at q."""
    h = [sp.Integer(0)]*max(q+1, 2*m+1)
    h[q] = sp.Integer(1)
    for i in range(m, 0, -1):
        g = h.copy()
        for _ in range(i-1):
            g = T_coeff(g)
        assert h[i-1] == 0
        h[i-1] = sp.expand((1+c)*g[1]-g[0])
    out = []
    for i in range(m+1):
        out.append(sp.Add(*(a*x**k for k,a in enumerate(h))))
        if i < m:
            assert sp.expand(h[0]-(1+c)*h[1]) == 0
            h = T_coeff(h)
    return sp.Matrix(out[::-1])


def high_column(m, q):
    """Column (T^m x^q,...,x^q) after stripping x^(q-2m)."""
    p = [sp.Integer(1)]
    out = [x**(2*m)]
    for i in range(1, m+1):
        nxt = [sp.Integer(0)]*(len(p)+1)
        for j,a in enumerate(p):
            nxt[j+1] += a
            nxt[j] -= (q-2*(i-1)+j+c)*a
        p = [sp.expand(a) for a in nxt]
        out.append(x**(2*(m-i))*sp.Add(*(a*x**j for j,a in enumerate(p))))
    return sp.Matrix(out[::-1])


def staircase(m, lo):
    lo = list(lo)
    for step in range(m-1):
        for i in range(1, len(lo)-step):
            lo[i] = (lo[i]+(m+i-step+c)*lo[i-1]).applyfunc(sp.expand)
    return lo


def S(p):
    return sp.expand(sp.Add(*(a*sp.prod(j+c for j in range(k+1,q+2))*x**k
                               for (q,),a in sp.Poly(p,x).terms()
                               for k in range(q+2))))


def corner(m, v):
    f = [sp.Integer(1)]
    for _ in range(m-1):
        f.append(S(f[-1]))
    return sp.Matrix([sp.expand(v[i+1]-x*f[i]*v[0]) for i in range(m)])


def vand(q):
    return sp.prod(q[j]-q[i] for i in range(len(q)) for j in range(i+1,len(q)))


def quotient(columns, qs):
    d = sp.Matrix.hstack(*columns).det(method='domain-ge')
    return sp.Poly(d, x,c,*qs).exquo(sp.Poly(vand(qs),x,c,*qs)).as_expr()


def positive_certificate(d, qs):
    us = sp.symbols('u:'+str(len(qs)))
    d = sp.Poly(d.subs({q:2*M+j+sum(us[:j+1]) for j,q in enumerate(qs)},
                      simultaneous=True),x,c,*us)
    deg = d.degree(c)
    p = sp.Poly(sp.Add(*(a*x**e[0]*t**e[1]*(1+t)**(deg-e[1])
                          *sp.prod(u**v for u,v in zip(us,e[2:]))
                          for e,a in d.terms())),x,t,*us)
    assert p.as_expr() != 0
    assert all(a > 0 for _,a in p.terms())
    return len(p.terms())


def check():
    low = staircase(M, [free_column(M,j) for j in range(M,2*M)])
    norm_counts = []
    for k in range(1,M+1):
        qs = sp.symbols('q:'+str(M+1-k))
        hi = [high_column(M,q) for q in qs]
        for ids in combinations(range(M),k):
            count = positive_certificate(quotient([low[i] for i in ids]+hi,qs),qs)
            norm_counts.append(count)
            print('normalized',ids,count)
    assert norm_counts == [398,560,756,842,1063,1248,400]

    low = [corner(M,v) for v in low]
    corner_counts = []
    for k in range(M+1):
        qs = sp.symbols('q:'+str(M-k))
        hi = [corner(M,high_column(M,q)) for q in qs]
        for ids in combinations(range(M),k):
            d = quotient([low[i] for i in ids]+hi,qs)
            if k == 0:
                p = sp.Poly(d,x)
                assert p.degree() == 11
                assert sp.expand(p.nth(11)-c) == 0
                assert sp.expand(p.nth(10)+2*c*(c+1)) == 0
                d += 2*c*(c+1)*x**10
            count = positive_certificate(d,qs)
            corner_counts.append(count)
            print('corner',ids,count)
            if ids == (2,):
                # Predecessor of a high triple (6,q0,q1):
                # leading coefficient after removing x^(q0+q1-12)
                # and the high Vandermonde (q1-q0).
                p = sp.Poly(d,x)
                assert p.degree() == 10
                assert sp.expand(p.nth(10)-c*(qs[0]-5)*(qs[1]-5)) == 0
    assert corner_counts == [257,512,690,892,214,280,354,58]
    # The all-high normalized determinant, before extracting
    # x^(sum(q)-24), is x^12 times the Vandermonde.
    # The proof in the manuscript gives this directly from degrees.
    print('PASS:',sum(norm_counts),'normalized and',sum(corner_counts),
          'corner nonzero positive symbolic coefficients.')

if __name__ == '__main__':
    check()
