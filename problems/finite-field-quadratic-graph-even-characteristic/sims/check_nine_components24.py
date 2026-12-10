#!/usr/bin/env python3
"""Independent exact binary graph component census, and Frobenius recurrence.

The neighbor generator inverts the actual linearized equation y^2+xy=v+x^2
for each x and v=0,1. It does NOT use the torus quotient or character sums.
Every generated edge is additionally checked in the original equation.
"""
from collections import Counter
from math import isqrt


def prime_factors(x):
    out = []
    p = 2
    while p*p <= x:
        if x % p == 0:
            out.append(p)
            while x % p == 0:
                x //= p
        p += 1
    if x > 1:
        out.append(x)
    return out


def modmul(a, b, mod, n):
    ans = 0
    while b:
        if b & 1:
            ans ^= a
        b >>= 1
        a <<= 1
        if a & n:
            a ^= mod
    return ans


def modpow(a, k, mod, n):
    ans = 1
    while k:
        if k & 1:
            ans = modmul(ans, a, mod, n)
        a = modmul(a, a, mod, n)
        k >>= 1
    return ans


def field(m):
    n = 1 << m
    ps = prime_factors(n-1)
    # Full order n-1 means every nonzero residue is a power of x, so the
    # quotient is a field; no assumption of polynomial irreducibility.
    if n == 2:
        mod = 3
    else:
        for mod in range(n+1, 2*n, 2):
            if modpow(2, n-1, mod, n) == 1 and all(
                modpow(2, (n-1)//p, mod, n) != 1 for p in ps
            ):
                break
        else:
            raise AssertionError('no primitive polynomial')
    exp = [1] * (n-1)
    for i in range(1, n-1):
        x = exp[i-1] << 1
        exp[i] = x ^ mod if x & n else x
    assert len(set(exp)) == n-1 and 0 not in exp
    log = [0] * n
    for i, x in enumerate(exp):
        log[x] = i
    def mul(a,b):
        return exp[(log[a]+log[b]) % (n-1)] if a and b else 0
    def inv(a):
        assert a
        return exp[-log[a] % (n-1)]
    sq = [mul(x,x) for x in range(n)]
    tr = []
    for x in range(n):
        a, t = x, 0
        for _ in range(m):
            t ^= a
            a = sq[a]
        assert t in (0,1)
        tr.append(t)
    return mod, mul, inv, sq, tr, exp


def power_trace(a,k):
    x,y = 2,-a
    if not k:
        return x
    for _ in range(1,k):
        x,y = y,-a*y-4*x
    return y


def census(k):
    n = 4**k
    mod,mul,inv,sq,tr,exp = field(2*k)
    roots = [[] for _ in range(n)]
    for z in range(n):
        roots[sq[z]^z].append(z)
    assert all(len(r) == 2*(1-tr[i]) for i,r in enumerate(roots))
    adj = [[] for _ in range(n)]
    adj[0] = [1]
    for x in range(1,n):
        u = inv(sq[x])
        for v in (0,1):
            for z in roots[1 ^ (u if v else 0)]:
                y = mul(x,z)
                assert sq[x]^mul(x,y)^sq[y] == v
                if x != y:
                    adj[x].append(y)
        assert len(set(adj[x])) == len(adj[x])
    assert all(x in adj[y] for x,ys in enumerate(adj) for y in ys)
    seen = bytearray(n)
    hist = Counter()
    for x in range(n):
        if seen[x]:
            continue
        seen[x] = 1
        q = [x]
        for y in q:
            for z in adj[y]:
                if not seen[z]:
                    seen[z] = 1
                    q.append(z)
        hist[len(q)] += 1
    assert 1 not in hist
    num = n-5+6*(-1)**k-3*power_trace(3,k)+2*power_trace(1,k)
    assert num % 48 == 0 and hist[9] == num//48
    w = exp[(n-1)//3]
    assert w != 1 and sq[w]^w^1 == 0
    w2 = sq[w]
    good = 0
    for u in range(n):
        if u in (1,w,w2):
            continue
        if all(tr[inv(1^mul(r,u))] for r in (1,w,w2)):
            good += 1
    assert good == 6*hist[9]
    print(f'k={k} N={n} mod={mod:#x} nine={hist[9]} good={good} '
          f'components={sum(hist.values())} max={max(hist)}')


def check_small_curves():
    _,mul,inv,sq,tr,exp = field(2)
    w=exp[1]
    # E: 2 poles (one point each), infinity splits.
    e=4+sum(2*(1-tr[inv(1^u)^inv(1^mul(w,u))])
            for u in range(4) if u not in (1,inv(w)))
    assert e==8
    for m,expected in [(1,3),(2,7)]:
        _,mul,inv,sq,tr,exp=field(m)
        n=1<<m
        total=2 # infinity
        for u in range(n):
            d=1^mul(sq[u],u)
            total+=1 if not d else 2*(1-tr[inv(d)])
        assert total==expected
    print('small projective curves E(F4)=8, C(F2)=3, C(F4)=7')


if __name__ == '__main__':
    check_small_curves()
    for k in range(1,9):
        census(k)
