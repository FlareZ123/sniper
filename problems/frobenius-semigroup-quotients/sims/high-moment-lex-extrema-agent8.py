#!/usr/bin/env python3
"""Exact finite head and local comparison certificates for high-moment lex extrema."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import gcd, lcm

def atoms(x, p, eps):
    out = Counter()
    inv = pow(p, -1, x)
    for u in range(1, x):
        if gcd(u, x) != 1:
            continue
        k = (-inv * u * u) % x
        z = min(F(k, x*u), F(x-k, x*(x-u)))
        if z > eps:
            out[z] += 1
        n = 0
        while True:
            a = F(k, x*(x*(n+1)+u))
            b = F(x-k, x*(x*(n+2)-u))
            if a <= eps and b <= eps:
                break
            if a > eps:
                out[a] += 1
            if b > eps:
                out[b] += 1
            n += 1
    return out

def head_data(M):
    eps = F(1, M)
    terms = defaultdict(list)
    scores = {eps}
    for x in range(2, M):
        cs = {p: atoms(x, p, eps) for p in range(1, x) if gcd(p, x) == 1}
        union = set().union(*(c.keys() for c in cs.values()))
        scores.update(union)
        for a in union:
            d = {p: c[a] for p, c in cs.items()}
            if min(d.values()) != max(d.values()):
                terms[a].append((x, d))
    a = sorted(scores)
    delta = min(b/a-1 for a, b in zip(a, a[1:]))
    B = (delta.denominator+delta.numerator-1)//delta.numerator
    return terms, len(scores), delta, 3+B*(4*M**3).bit_length()

def optimize(terms, maximize=False):
    m, v, peak = 1, [0], 1
    for a, items in sorted(terms.items(), reverse=True):
        mm = lcm(m, *(x for x, _ in items))
        if mm != m:
            v = [y+j*m for y in v for j in range(mm//m) if gcd(y+j*m, mm) == 1]
        peak = max(peak, len(v))
        vals = [sum(d[y%x] for x, d in items) for y in v]
        best = (max if maximize else min)(vals)
        v = [y for y, z in zip(v, vals) if z == best]
        m = mm
    return m, sorted(v), peak

def star(x):
    odd = x
    while odd % 2 == 0:
        odd //= 2
    two = x//odd
    return next(a for a in range(x) if (a+1)%two == 0 and (2*a-1)%odd == 0)

def run_heads():
    expected = {
        36: (509, F(1,13224), 238035, 144403552893600, 256, 7680),
        51: (1459, F(1,61335), 1226703, 3099044504245996706400, 14336, 32256),
    }
    for M, row in expected.items():
        terms, n, delta, threshold = head_data(M)
        m, v, peak = optimize(terms)
        assert (n, delta, threshold, m, len(v), peak) == row
        assert m == lcm(*range(1, M))
        mm, w, maxpeak = optimize(terms, True)
        assert mm == m
        # The complete star profile attains the exact finite optimum:
        odd = m
        while odd % 2 == 0:
            odd //= 2
        two = m//odd
        s = (-1 + two*((pow(2,-1,odd)+1)*pow(two,-1,odd)%odd))%m
        assert s in w and (-s)%m in w
        for x in range(2, M-2):
            assert all(y%x in {star(x),(-star(x))%x} for y in w)
        print("head", M, "scores", n, "delta", delta, "threshold", threshold,
              "modulus", m, "minimum survivors", len(v), "peak", peak,
              "maximum survivors", len(w), "max peak", maxpeak)
        if M == 51:
            for x, exp in {8:{3,5},9:{2,7},25:{9,16},35:{16,19},
                           45:{11,34},48:{19,29}}.items():
                assert {y%x for y in v} == exp

def run_local():
    # q, lower modulus, lower sign class (None = unrestricted), R, alpha
    cases = [
      (5,1,None,1,12),(7,1,None,2,11),(8,4,None,3,13),
      (9,3,None,2,12),(11,1,None,3,13),(13,1,None,5,12),
      (16,8,{3,5},3,13),(17,1,None,5,17),(19,1,None,8,25),
      (23,1,None,3,20),(25,5,{1,4},9,29),(27,9,{2,7},11,41),
      (29,1,None,3,18),(31,1,None,12,16),(32,16,{3,13},3,21),
      (37,1,None,10,66),(41,1,None,12,25),(43,1,None,5,33),
      (47,1,None,20,17),(49,7,{2,5},5,42),(64,32,{3,29},3,23),
      (81,27,{11,16},38,52),(125,25,{9,16},59,57),
    ]
    comparisons = 0
    for q, lower, allowed, R, alpha in cases:
        ps = [p for p in range(1,(q+1)//2) if gcd(p,q)==1
              and (allowed is None or p%lower in allowed)]
        cs = {p: atoms(q,p,F(1,2*q)) for p in ps}
        assert R in ps
        for p in ps:
            if p==R:
                continue
            # R or -R can match p's lower residue.
            assert p%lower in {R%lower,(-R)%lower}
            neg=cs[R]-cs[p]
            pos=cs[p]-cs[R]
            a=max(pos)
            assert a>max(neg,default=F(0)) and a>F(1,2*q)
            loss=(sum(c*(b/a)**alpha for b,c in neg.items())
                  + F(5,2*q*q)/a**3*(F(1,2*q)/a)**(alpha-3))
            assert loss<1, (q,p,R,alpha)
            comparisons += 1
        print("local",q,"preferred",R,"alpha",alpha,"comparisons",len(ps)-1)
    print("total exact local comparisons",comparisons)

if __name__ == "__main__":
    run_heads()
    run_local()
