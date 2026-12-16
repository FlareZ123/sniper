"""Exact Bernstein certificate for C5 pair-supported transversal weight >= 13/30."""
from itertools import combinations
from collections import defaultdict
from math import factorial
from functools import lru_cache
from fractions import Fraction

n = 5
matchings = [0] + [1 << i for i in range(n)]
matchings += [sum(1 << i for i in S)
              for S in combinations(range(n), 2)
              if all((i + 1) % n not in S for i in S)]
# Twice the extreme edge values, including the fractional all-half point.
extreme = [[2 * (m >> i & 1) for i in range(n)] for m in matchings]
extreme += [[1] * n]
K = len(extreme)
assert K == 12
X = [tuple(row[i] for row in extreme) for i in range(n)]
Y = [tuple(2 - row[i] - row[(i - 1) % n] for row in extreme)
     for i in range(n)]
assert min(min(y) for y in Y) >= 0

@lru_cache(None)
def covers(mask):
    if mask == 0:
        return [()]
    v = (mask & -mask).bit_length() - 1
    rest = mask ^ (1 << v)
    ans = [(Y[v],) + c for c in covers(rest)]
    for u in [(v - 1) % n, (v + 1) % n]:
        if rest >> u & 1:
            i = v if u == (v + 1) % n else u
            ans.extend((X[i],) + c for c in covers(rest ^ (1 << u)))
    for c in [(v - 1) % n, v, (v + 1) % n]:
        l, r = (c - 1) % n, (c + 1) % n
        m = (1 << l) | (1 << c) | (1 << r)
        if mask & m == m:
            ans.extend((X[l], X[c]) + t for t in covers(mask ^ m))
    return ans

def times(P, a):
    Q = defaultdict(int)
    # A nibble per exponent is safe because the total degree is five.
    for key, val in P.items():
        for i, b in enumerate(a):
            if b:
                Q[key + (1 << (4 * i))] += val * b
    return Q

P = defaultdict(int)
for T in covers((1 << n) - 1):
    Q = {0: 1}
    for a in T + ((2,) * K,) * (n - len(T)):
        Q = times(Q, a)
    for k, v in Q.items():
        P[k] += v

def exponents(d, k):
    if k == 1:
        yield (d,)
        return
    for i in range(d + 1):
        for r in exponents(d - i, k - 1):
            yield (i,) + r

low = Fraction(1)
cnt = 0
for a in exponents(n, K):
    key = sum(x << (4 * i) for i, x in enumerate(a))
    num = P.get(key, 0)
    for x in a:
        num *= factorial(x)
    value = Fraction(num, factorial(n) * 2**n)
    low = min(low, value)
    cnt += 1
assert cnt == 4368 and low == Fraction(13, 30)
assert low > Fraction(7, 11)**2
assert Fraction(3, 4)*Fraction(19, 27)**3 > Fraction(7, 11)**3
print("PASS", cnt, "coefficients; minimum =", low)
