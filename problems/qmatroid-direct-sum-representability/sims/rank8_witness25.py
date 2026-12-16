"""Literal independent quotient-incidence certificate over F_3^11.
No determinant recognition, random search, polynomial orbit census or bitmaps.
"""
from itertools import combinations, product
from functools import lru_cache

Q = 3
N = 11
SIZE = Q**N
F = 143974
PENCILS = ((1, 3), (1, 36), (17, 35), (44, 97))

def digits(a):
    return tuple(a // Q**i % Q for i in range(N))

def code(v):
    return sum(x * Q**i for i, x in enumerate(v))

FD = digits(F)

@lru_cache(None)
def add(a, b):
    return code((x+y) % Q for x, y in zip(digits(a), digits(b)))

@lru_cache(None)
def neg(a):
    return code(-x % Q for x in digits(a))

@lru_cache(None)
def mul(a, b):
    z = [0] * (2*N-1)
    for i, x in enumerate(digits(a)):
        for j, y in enumerate(digits(b)):
            z[i+j] = (z[i+j]+x*y) % Q
    for k in range(2*N-2, N-1, -1):
        for j, x in enumerate(FD):
            z[k-N+j] = (z[k-N+j]-z[k]*x) % Q
    return code(z[:N])

def powr(a, n):
    r = 1
    while n:
        if n & 1:
            r = mul(r, a)
        n >>= 1
        a = mul(a, a)
    return r

@lru_cache(None)
def inv(a):
    assert a
    r = powr(a, SIZE-2)
    assert mul(a, r) == 1
    return r

def span(*xs):
    s = {0}
    for x in xs:
        s |= {add(y, a) for y in s for a in (x, neg(x))}
    return s

def rep(x):
    assert x
    return min(x, neg(x))

def points(s):
    return {rep(x) for x in s if x}

def quot(s, t):
    return {rep(mul(x, inv(y))) for x in points(s) for y in points(t)}

def prod(xs):
    r = 1
    for x in xs:
        r = mul(r, x)
    return r

# Prime-degree irreducibility test: f divides X^(3^11)-X, with no F_3 root.
assert powr(3, SIZE) == 3
assert all((a**N + sum(c*a**i for i, c in enumerate(FD))) % Q for a in range(Q))
r = tuple(mul(h, inv(l)) for l, h in PENCILS)
assert r == (3, 36, 146481, 107370)
assert all(x not in range(Q) for x in r)
for i, j in combinations(range(4), 2):
    assert len(span(1, r[i], r[j], mul(r[i], r[j]))) == Q**4
ranks = []
for I in combinations(range(4), 3):
    s = span(*(prod(v) for v in product(*[(1, r[i]) for i in I])))
    assert len(s) == Q**8
    ranks.append(8)
A, B, C, D = [span(1, x) for x in r]
T = quot(A, B)
def rc(x):
    return quot(span(1, r[0], x, mul(r[0], x)), span(1, r[1], x, mul(r[1], x)))
R, S = rc(r[2]), rc(r[3])
assert R & S == T
assert len(T) == 16

def ext(W, P):
    out = set()
    for w in points(W):
        for v in points(P):
            vp = next(x for x in points(P) if x != v)
            z = mul(w, mul(vp, inv(v)))
            assert z not in W  # also excludes a pencil already in W
            H = frozenset(add(w0, u) for w0 in W for u in (0, z, neg(z)))
            assert len(H) == Q**4
            out.add(H)
    return out

sizes = []
for t in sorted(T):
    W = span(1, r[0], t, mul(t, r[1]))
    assert len(W) == Q**3
    EC, ED = ext(W, C), ext(W, D)
    assert not (EC & ED)
    sizes.append((len(EC), len(ED)))
print('PASS ratios', r, 'triple ranks', ranks, 'T,R,S', len(T), len(R), len(S), 'extension sizes', sizes)
