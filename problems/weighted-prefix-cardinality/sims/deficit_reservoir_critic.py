"""Exact diagnostics for deficit-reservoir-critic.md (stdlib only).

Finite checks corroborate, but do not replace, the analytic proof.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb
from random import Random

P, Q = F(2, 3), F(1, 3)
C, L = F(1, 2**30), 128
H = L + 2
KAPPA = C / (16 * H)
A = 6 * 2**(L + 3) / KAPPA
B = 6 * 2**(L + 9) / KAPPA
M = 2**64


def ud(code):
    pending = {v[len(u):] for u in code for v in code if u != v and v.startswith(u)}
    seen = set()
    while pending:
        x = pending.pop()
        if x in code:
            return False
        if x in seen:
            continue
        seen.add(x)
        for w in code:
            if x.startswith(w):
                pending.add(x[len(w):])
            if w.startswith(x):
                pending.add(w[len(x):])
        pending -= seen
    return True


def first_deficit(code):
    d = Counter(w.count('a') for w in code if w.count('b') == 1)
    v = Counter(w.count('a') for w in code if w.count('b') == 2)
    R = 0
    for e in range(max(map(len, code)) + 1):
        h = R + 1 - d[e] - v[e]
        if h:
            assert 1 <= h <= R + 1
            return e, h, R
        R += 1 - d[e]
        assert R == v[e] >= 0
    raise AssertionError('missing first deficit')


def expand(stock):
    new = [0] * (len(stock) + 1)
    for b, count in enumerate(stock):
        new[b] += count
        new[b + 1] += count
    return new


def greedy(stock, k, weight):
    for b in range(k + 1):
        coin = 1 << (k - b)
        take = min(stock[b], weight // coin)
        stock[b] -= take
        weight -= take * coin
    assert weight == 0
    support = [b for b, n in enumerate(stock) if n]
    assert not support or len(support) == support[-1] - support[0] + 1
    return stock


def mass(stock, k, e):
    return F(sum(n << (k - b) for b, n in enumerate(stock)), 3**k) / P**e


def cut(X):
    t = (X - 1).bit_length()
    n = (7 * t + 3) // 4 + 1024
    return L + 2 + n, (n + 1) // 3


def fourth_ceil(x):
    lo, hi = 0, 1 << ((x.bit_length() + 3) // 4)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid**4 >= x:
            hi = mid
        else:
            lo = mid
    return hi


def check_constants():
    lam = Q**5
    assert lam * F(1, 2)**2 * (lam * Q**3 / (2 * P)) / 64 >= C
    assert Q**5 / 5 >= C
    assert P**L <= C / (64 * H)
    assert B * (F(4, M**5) + F(2, M**6)) <= F(1, 2**28)
    assert 3**7 >= 2**11
    assert F(3**7, 2**11) * F(1025, 1032) * F(L + 1028, L + 1035)**2 >= 1
    for t in range(1, 5):
        n = (7*t + 3)//4 + 1024
        s = L + 2 + n
        assert F(3, 2)**n / (n+1) >= 2*A*2**t*(s+2)**2
    for X in [*range(2, 258), *(2**t for t in range(9, 257, 3))]:
        s, r = cut(X)
        n = s-L-2
        assert r >= 3
        assert F(comb(n, r), 2**r) >= F(3, 2)**n/(n+1)
        for d in (0, 1, 7, 31):
            u = s+d
            assert F(comb(u-L-2, r), 2**r) >= 2*A*X*(u+2)**2
        T = M*fourth_ceil(X)
        for u in (T, T+1, 2*T):
            assert comb(u-L-2, 7) >= B*((u+2)**2+X*(u+2))
    print('PASS: exact reservoir, entropy, four-residue and two-lane capacity constants')


def check_code(code):
    assert code and all(1 <= w.count('b') <= 2 for w in code) and ud(code)
    e, h, R = first_deficit(code)
    assert R*(R+1)//2 <= len(code)
    K = max(map(len, code))
    assert e <= K
    deficit = 1-sum(P**w.count('a')*Q**w.count('b') for w in code)
    assert deficit >= C*h*P**e
    hist = Counter((len(w), w.count('b')) for w in code)
    weights = Counter()
    for w in code:
        weights[len(w)] += 1 << w.count('a')
    stock = [1]
    for k in range(1, e+1):
        stock = expand(stock)
        for b in (1, 2):
            if b <= k:
                stock[b] -= hist[k,b]
                assert stock[b] >= 0
    assert stock[0] == 1 and (stock[1] if e else 0) == R and not any(stock[2:])
    for k in range(e+1, e+L+1):
        stock = greedy(expand(stock), k, weights[k])
    assert mass(stock, e+L, e) >= C*h
    b0 = max(range(len(stock)), key=lambda b: F(stock[b], 2**b))
    mu = P**L / 2**b0
    q = min(stock[b0]//2, (C*h/(8*mu)).__floor__())
    assert 0 < q < stock[b0] and q >= KAPPA*h and q*mu <= C*h/8
    stock[b0] -= q
    X = max(2, (R+h)//h)  # ceil((R+1)/h)
    s0, r = cut(X)
    end = min(K, e+s0-1)
    for k in range(e+L+1, end+1):
        stock = greedy(expand(stock), k, weights[k])
        assert mass(stock, k, e) >= 7*C*h/8
    T = M*fourth_ceil(X)
    for k in sorted(weights):
        s = k-e
        if s >= s0:
            j = 7 if s >= T else r
            rank = b0+8 if s >= T else b0+r+2
            need = sum(hist[k,b] * 2**(rank-b) for b in (1,2))
            assert q*comb(s-L-2, j) >= need
    return e, h, R, K >= e+s0


def main():
    check_constants()
    rng = Random(42035689)
    universe = [''.join(w) for k in range(1, 9) for w in product('ab', repeat=k)
                if 1 <= w.count('b') <= 2]
    fixtures = [
        {'b','aba','bba','aaaabab','baabaa'},
        {'b','baa','ab','abaaba','ababaaa','abaabaaa','baaabaaa','babaaa'},
        {'bb'}, {'b'}, {'ab'},
        {'b', 'a'*1300+'b', 'ab'+'a'*1198+'b'},
        {'bb', 'a'*1400+'b', 'ab'+'a'*1298+'b'},
    ]
    # Complete low rank-two head with one free lane; a nontrivial R/h family.
    for E in (2, 8, 24):
        d = {'b'}
        v = {'a'*i+'b'+'a'*j+'b' for i in range(1,E) for j in range(E-i)}
        fixtures.append(d | v | {'a'*(E+1300)+'bb'})
    for _ in range(700):
        code = set(rng.sample(universe, rng.randrange(1, 13)))
        if ud(code):
            fixtures.append(code)
    counts = Counter()
    for code in fixtures:
        e,h,R,late = check_code(code)
        counts['codes'] += 1
        counts['nonzero R'] += R > 0
        counts['late-tag fixture'] += late
    assert counts['nonzero R'] and counts['late-tag fixture']
    print('PASS:', dict(counts))


if __name__ == '__main__':
    main()
