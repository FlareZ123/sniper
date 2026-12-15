"""Exact scalar axis criterion, independent subset-sum tests and two barriers.

No numerical histogram below is asserted UD. This checks finite arithmetic;
the proof of the unbounded theorem is in literal-axis-criterion-agent11.md.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb
from random import Random

P = [8, 8, -50, 12, 11, 10, 9, 8, 7, 6, 9]
p = F(2, 3)


def mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out


def profile(K, e, perturb):
    d = [1] + [0]*(K-2) + [K-1]
    v = [s - (perturb[s-e] if 0 <= s-e < len(perturb) else 0)
         for s in range(K-1)]
    assert all(0 <= n <= s+1 for s, n in enumerate(d))
    assert all(0 <= n <= comb(s+2, 2) for s, n in enumerate(v))
    assert d[0] == 1 and v[0] == 0
    W = Counter({s+1: n*2**s for s, n in enumerate(d)})
    W.update({s+2: n*2**s for s, n in enumerate(v)})
    a = Counter({0: 1})
    for j, n in enumerate(mul([1, -1], d)):
        a[j] -= n
    for j, n in enumerate(mul([1, -2, 1], v)):
        a[j] -= n
    b = Counter({K: 1})
    for j, n in enumerate(mul([1, -2, 1], perturb)):
        b[e+j] += n
    assert {i: x for i, x in a.items() if x} == {i: x for i, x in b.items() if x}
    return W


def criterion(W, K):
    s = 0
    failures = []
    for k in range(1, K+1):
        old = s
        w = W[k]
        if k == 1:
            assert w in (0, 1)
        else:
            u = 2**(k-2)
            assert w % u == 0
            if (w//u) % 2 and 3*old < u:
                failures.append((k, 'parity'))
        s = 3*old + 2**(k-1) - w
        if s < 0:
            failures.append((k, 'mass'))
    return s, failures


def check_barriers():
    assert P == mul([4,-12,9], [2,8,7,6,5,4,3,2,1])
    for e in range(6, 61):
        K = e+4
        W = profile(K, e, [4, -12, 8])
        delta = 1 - sum(F(w,3**k) for k,w in W.items())
        assert delta == F(3,4)*p**K
        s, fails = criterion(W, K)
        assert s == -(2**K)//4 and (K, 'mass') in fails
    for K in (21, 22, 30, 49, 50, 75):
        W = profile(K, 9, P)
        assert criterion(W, K) == (0, [])
        W[K+1] += 2**(K-1)
        assert criterion(W, K+1) == (2**(K-1), [(K+1, 'parity')])
        if K >= 49:
            assert p**K < F(8,68024448)*p**9
    for c,L in [(F(1,68024448),47),(F(1,181398528),49),(F(1,1215),20)]:
        assert p**L <= c/2


def check_inventory(k, h):
    s = sum(n*2**(k-1-r) for r,n in enumerate(h) if r)
    ex = [0]*(k+1)
    ex[1] = 1
    for r in range(1, k):
        ex[r] += h[r]
        ex[r+1] += h[r]
    u = 2**(k-2)
    total = sum(n*2**(k-r) for r,n in enumerate(ex))
    assert total == 3*s+2*u
    bits = 1
    for r in range(1, k+1):
        for _ in range(ex[r]):
            bits |= bits << 2**(k-r)
    checked = 0
    for c in range(total//u+3):
        w = c*u
        expect = w <= total and (c%2 == 0 or 3*s >= u)
        actual = bool((bits >> w)&1)
        assert expect == actual, (k,h,c,expect,actual)
        checked += 1
    carried = []
    for r in range(k,1,-1):
        groups = carried + [(r,)]*ex[r]
        if r > 2:
            carried = [groups[i]+groups[i+1] for i in range(0,len(groups)-1,2)]
        else:
            bundles = groups
    U = len(bundles)
    tails = [sum(ex[j]*2**(k-j) for j in range(r,k+1)) for r in range(1,k+1)]
    assert U == tails[1]//u
    for r in range(2,k+1):
        assert all(min(g)>=r for g in bundles[:tails[r-1]//u])
    for c in range(total//u+1):
        if c%2 and U == 0:
            continue
        z = min(c,U)
        z -= (c-z)%2
        assert 0<=z<=U and (c-z)//2<=ex[1]
        paid = Counter(r for g in bundles[:z] for r in g)
        paid[1] = (c-z)//2
        assert sum(paid[r]*2**(k-r) for r in paid) == c*u
        for r in range(2,k+1):
            rem = tails[r-1]-sum(paid[j]*2**(k-j) for j in range(r,k+1))
            assert rem <= max(0,tails[r-1]-c*u)+2*u
    return checked


def main():
    check_barriers()
    count=0
    states=0
    for k in range(2,7):
        for h in product(*(range(comb(k-1,r)+1) for r in range(1,k))):
            count += check_inventory(k,(0,)+h)
            states += 1
    rng=Random(11)
    for k in range(7,11):
        for _ in range(300):
            h=(0,)+tuple(rng.randrange(min(12,comb(k-1,r))+1) for r in range(1,k))
            count += check_inventory(k,h)
            states += 1
    print(f'PASS: {states} inventories, {count} independent subset sums; ordered high-first payments; mass and parity barriers')


if __name__ == '__main__':
    main()
