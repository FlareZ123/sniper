#!/usr/bin/env python3
"""Exact cross-checks of cyclic record-set trace and pointed Bernstein identities."""
from collections import Counter, defaultdict
from itertools import permutations, product
from math import comb, factorial, lcm

def scan(sign, p):
    n = len(sign)
    r = max((i for i in range(n) if sign[i]), key=p.__getitem__)
    h = p[r]
    R = 1 << r
    for step in range(1, n):
        i = (r - step) % n
        if (p[i] > h if sign[i] else p[i] < h):
            h = p[i]
            R |= 1 << i
    return R, r, p[r] - 1

def record_prereqs(sign, R, r=None):
    n = len(sign)
    roots = [i for i in range(n) if R >> i & 1]
    if not roots or not any(sign[i] for i in roots):
        return None
    if len(roots) == 1 and not sign[roots[0]]:
        return None
    if len(roots) > 1 and all(sign[i] == sign[roots[0]] for i in roots):
        return None
    pre = [0] * n
    for i in range(n):
        if len(roots) == 1 and i == roots[0]:
            continue
        j = next((i + d) % n for d in range(1, n + 1) if R >> ((i + d) % n) & 1)
        a, b = (i, j) if bool(sign[i]) != bool(R >> i & 1) else (j, i)
        pre[b] |= 1 << a
    if r is not None:
        if not (R >> r & 1 and sign[r]):
            return None
        pre[r] |= R ^ (1 << r)
    return pre

def extensions(pre, r=None):
    if pre is None:
        return None
    n = len(pre)
    N = 1 << n
    dp = [0] * N
    dp[0] = 1
    for m in range(N):
        if dp[m]:
            for i, p in enumerate(pre):
                b = 1 << i
                if not m & b and not p & ~m:
                    dp[m | b] += dp[m]
    if r is None:
        return dp[-1]
    rev = [0] * N
    rev[-1] = 1
    for m in range(N - 2, -1, -1):
        if dp[m]:
            for i, p in enumerate(pre):
                b = 1 << i
                if not m & b and not p & ~m:
                    rev[m] += rev[m | b]
    ans = [0] * n
    b = 1 << r
    for m in range(N):
        if dp[m] and not m & b and not pre[r] & ~m:
            ans[m.bit_count()] += dp[m] * rev[m | b]
    return ans

def trace_coefficient(sign, R):
    n = len(sign)
    L = lcm(*range(1, n + 1))
    a = [[int(i == j) for j in range(n)] for i in range(n)]
    for i, s in enumerate(sign):
        b = [[0] * n for _ in range(n)]
        rec = R >> i & 1
        for k, row in enumerate(a):
            d = L // (k + 1)
            if rec and s:
                for j, v in enumerate(row):
                    b[0][j] += d * v
            if not rec and not s:
                for j, v in enumerate(row):
                    b[k][j] += L * v
            if k + 1 < n:
                w = (-d if s else d) if rec else (L if s else -L)
                for j, v in enumerate(row):
                    b[k + 1][j] += w * v
        a = b
    num = factorial(n) * sum(a[i][i] for i in range(n))
    den = L ** n
    assert num % den == 0
    return num // den

def bernstein_kernel(sign, R, r):
    n = len(sign)
    L = lcm(*range(1, n + 1))
    # Polynomial in x (fixed canonical-root label) and h (threshold),
    # scaled by L for each operator. Apply chronological scan operators backwards.
    poly = {(0, 0): 1}
    for step in range(n - 1, 0, -1):
        i = (r - step) % n
        s = sign[i]
        rec = R >> i & 1
        nxt = defaultdict(int)
        for (a, b), v in poly.items():
            if rec:
                w = v * (L // (b + 1))
                if s:
                    nxt[a + b + 1, 0] += w
                    nxt[a, b + 1] -= w
                else:
                    nxt[a, b + 1] += w
            elif s:
                nxt[a, b + 1] += L * v
            else:
                nxt[a, b] += L * v
                nxt[a, b + 1] -= L * v
        poly = {k: v for k, v in nxt.items() if v}
    coeff = [0] * n
    for (a, b), v in poly.items():
        coeff[a + b] += factorial(n - 1) * v
    return coeff, L ** (n - 1)

def from_bernstein(pointed):
    d = len(pointed) - 1
    coeff = [0] * (d + 1)
    for k, v in enumerate(pointed):
        for j in range(d - k + 1):
            coeff[k + j] += v * comb(d, k) * comb(d - k, j) * (-1) ** j
    return coeff

def certify(max_n=7):
    counts = Counter()
    for n in range(2, max_n + 1):
        for sign in product((0, 1), repeat=n):
            if all(sign) or not any(sign):
                continue
            observed = Counter(scan(sign, p) for p in permutations(range(1, n + 1)))
            counts['permutations'] += factorial(n)
            counts['orientations'] += 1
            for R in range(1 << n):
                actual = sum(v for (S, _, _), v in observed.items() if S == R)
                assert trace_coefficient(sign, R) == actual, (sign, R, 'trace')
                counts['trace coefficients'] += 1
                e = extensions(record_prereqs(sign, R)) or 0
                assert e == actual, (sign, R, 'record poset')
                counts['record posets'] += 1
                for r in range(n):
                    if not (sign[r] and R >> r & 1):
                        continue
                    target = [observed[R, r, k] for k in range(n)]
                    calculated = extensions(record_prereqs(sign, R, r), r) or [0] * n
                    assert target == calculated, (sign, R, r, 'pointed poset')
                    p, D = bernstein_kernel(sign, R, r)
                    q = from_bernstein(calculated)
                    assert p == [D * x for x in q], (sign, R, r, 'Bernstein')
                    counts['pointed rank polynomials'] += 1
            assert sum(observed.values()) == factorial(n)
        print('PASS n =', n, dict(counts), flush=True)
    return counts

if __name__ == '__main__':
    import sys
    certify(int(sys.argv[1]) if len(sys.argv) > 1 else 7)
