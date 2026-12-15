#!/usr/bin/env python3
"""Independent exact check linking the kernel-checked polynomials to P L^m.
Run next to SunTwistMoment4.lean. No external Python dependencies.
"""
from collections import Counter
from itertools import product
from math import factorial, prod
from pathlib import Path
import re

N, K, T, E = 4, 4, 3, 8
ORIENTATIONS = Counter()
for bits in product(range(2), repeat=N):
    exp = [0]*N
    for i, bit in enumerate(bits):
        exp[(i+bit) % N] += 1
    ORIENTATIONS[tuple(exp)] += (-1)**sum(bits)


def coefficient(d, m):
    """Integer z-polynomial [X^d] prod(X_i-X_{i+1}) (sum z^i X_i)^m."""
    ans = Counter()
    for exp, sign in ORIENTATIONS.items():
        e = [x-y for x, y in zip(d, exp)]
        if min(e) < 0 or sum(e) != m:
            continue
        den = prod(factorial(x) for x in e)
        num, remainder = divmod(factorial(m), den)
        assert remainder == 0
        ans[sum(i*x for i, x in enumerate(e))] += sign*num
    return {i: x for i, x in ans.items() if x}


def add(*ps):
    ans = Counter()
    for p in ps:
        ans.update(p)
    return {i: x for i, x in ans.items() if x}


def multiply(p, q):
    ans = Counter()
    for i, a in p.items():
        for j, b in q.items():
            ans[i+j] += a*b
    return {i: x for i, x in ans.items() if x}


def scaled(p, c, shift=0):
    return {i+shift: c*x for i, x in p.items() if c*x}


def a_b(d, r):
    assert len(d) == N and all(0 <= x <= T for x in d)
    assert sum(d) == N*T-r
    higher = []
    for i in range(N):
        if d[i]+r >= K:
            dd = list(d)
            dd[i] += r
            higher.append(coefficient(dd,E))
    return coefficient(d,E-r), add(*higher)


# Parse the literal polynomials proved by Lean, not a second hand-entered
# coefficient table. Only integer literals and monomials are accepted.
source = Path(__file__).with_name('SunTwistMoment4.lean').read_text()

def poly(name):
    row = re.search(r'^def '+name+r' \(z : F\) : F := (.+)$', source, re.M)
    assert row, name
    ans = Counter()
    for term in row[1].split(' + '):
        term = term.replace(' ', '')
        m = re.fullmatch(r'\((-?\d+):F\)(?:\*z\^(\d+))?', term)
        if not m:
            m = re.fullmatch(r'(-?\d+)(?:\*z\^(\d+))?', term)
        assert m, (name, term)
        ans[int(m[2] or 0)] += int(m[1])
    return {i: x for i, x in ans.items() if x}


def smooth(n):
    for p in [2,3,5,7]:
        while n % p == 0:
            n //= p
    return n == 1


assert poly('rawTop') == coefficient((3,3,3,3), E)
assert poly('rawSubtop') == coefficient((3,2,3,3), E-1)
top = poly('top')
assert poly('rawTop') == scaled(top,-560,9)
assert poly('rawSubtop') == scaled(add(scaled(top,-2),{1:1,5:-1}),70,8)
# Rows 1,2,3; pair of minors (1,2),(3,2) except r=4 (1,2),(3,1).
rows = {
    2: [(3,3,2,2),(3,3,3,1),(3,3,1,3)],
    3: [(0,3,3,3),(3,3,3,0),(3,0,3,3)],
    4: [(3,2,3,0),(3,3,2,0),(2,3,3,0)],
}
normalizations = {2: [(1680,10),(3360,11)],3: [(280,13),(280,12)],4: [(16,6),(16,7)]}
constants = {2: 8, 3: 1008, 4: 7}
for r, ds in rows.items():
    for j,d in enumerate(ds,1):
        a,b = a_b(d,r)
        assert a == poly(f'a{r}{j}'), (r,j,'a')
        assert b == poly(f'b{r}{j}'), (r,j,'b')
    hs=[]
    for j,(i,l) in enumerate([(1,2),(3,2 if r!=4 else 1)],1):
        minor = add(multiply(poly(f'a{r}{i}'),poly(f'b{r}{l}')),
                    scaled(multiply(poly(f'b{r}{i}'),poly(f'a{r}{l}')),-1))
        c,p = normalizations[r][j-1]
        h = poly(f'h{r}{j}')
        assert smooth(c)
        assert minor == scaled(h,c,p), (r,j,'minor')
        hs.append(h)
    result=add(multiply(poly(f'u{r}'),top),multiply(poly(f'v{r}'),hs[0]),multiply(poly(f'w{r}'),hs[1]))
    assert result=={0:constants[r]} and smooth(constants[r]), (r,'Bezout')
    print(f'r={r}: all grid coefficients, both minors and Bezout constant {constants[r]} verified')
print('PASS: all integer coefficient correspondences and certificates')
