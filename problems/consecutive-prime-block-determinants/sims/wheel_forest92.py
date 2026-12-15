#!/usr/bin/env python3
"""Exact certificates for prime-wheel contraction and shifted-window obstructions.

All number theory uses Python integer arithmetic. No probabilistic primality,
external package, or scan of literal triangular blocks is needed.
"""
from bisect import bisect_left, bisect_right
from math import isqrt, lcm


def prime_list(n):
    s = bytearray(b'\1') * (n + 1)
    s[:2] = b'\0\0'
    for p in range(2, isqrt(n) + 1):
        if s[p]:
            s[p*p::p] = b'\0' * ((n-p*p)//p + 1)
    return [i for i in range(2, n + 1) if s[i]]


def prime_divisors(n, small_primes):
    ds = []
    for p in small_primes:
        if p*p > n:
            break
        if n % p == 0:
            ds.append(p)
            while n % p == 0:
                n //= p
    if n > 1:
        ds.append(n)
    return ds


def order2(p, small_primes):
    d = p - 1
    assert pow(2, d, p) == 1
    for r in prime_divisors(d, small_primes):
        while d % r == 0 and pow(2, d//r, p) == 1:
            d //= r
    assert pow(2, d, p) == 1
    assert all(pow(2, d//r, p) != 1 for r in prime_divisors(d, small_primes))
    return d


def bareiss(a):
    a = [r[:] for r in a]
    sign, den = 1, 1
    for k in range(len(a)-1):
        i = next((i for i in range(k, len(a)) if a[i][k]), None)
        if i is None:
            return 0
        if i != k:
            a[i], a[k] = a[k], a[i]
            sign = -sign
        for i in range(k+1, len(a)):
            for j in range(k+1, len(a)):
                x = a[i][j]*a[k][k] - a[i][k]*a[k][j]
                assert x % den == 0
                a[i][j] = x//den
            a[i][k] = 0
        den = a[k][k]
    return sign*a[-1][-1] if a else 1


def contract(a, F):
    """Integer forest contraction. Input: square 0/1 A with unit diagonal;
    each column in F has <=1 off-diagonal 1. Return (factor, remaining K).
    """
    n = len(a)
    F = set(F)
    parents = {}
    for j in F:
        par = [i for i in range(n) if i != j and a[i][j]]
        assert len(par) <= 1
        parents[j] = par[0] if par else None
    # Find cycles by following the unique parent pointers backwards.
    cycles = []
    visited = set()
    for j in F:
        seen = {}
        i = j
        while i in F and i not in visited and i not in seen:
            seen[i] = len(seen)
            i = parents[i]
        if i in seen:
            cycles.append(set(list(seen)[seen[i]:]))
        visited.update(seen)
    factor = 1
    removed = set()
    for cyc in cycles:
        factor *= 1 - (-1)**len(cyc)
        removed.update(cyc)
    if factor == 0:
        return 0, []
    F -= removed
    B = sorted(set(range(n)) - F - removed)
    K = [[a[u][v] for v in B] for u in B]
    pos = {u:i for i,u in enumerate(B)}
    for y in F:
        i, depth = y, 0
        while i in F:
            depth += 1
            i = parents[i]
        if i not in pos:
            continue
        for k, v in enumerate(B):
            K[pos[i]][k] += (-1)**depth * a[y][v]
    return factor, K


def certificate():
    ps = prime_list(5596223)
    small = ps[:bisect_right(ps, isqrt(ps[-1]))]
    def window(a, b):
        l, r = bisect_left(ps, a), bisect_right(ps, b)
        block = ps[l:r]
        assert block[0] == a and block[-1] == b
        return l, r, block
    def data(a, b):
        l, r, block = window(a,b)
        ds = {p:order2(p, small) for p in block}
        hs = {p:lcm(2, d) for p,d in ds.items()}
        active = [p for p in block if hs[p] <= b-a]
        supports = {p:[q for q in block if (q-p)%hs[p] == 0] for p in active}
        mat = [[int(q in supports[p]) for p in active] for q in active]
        return l, r, block, ds, hs, active, supports, mat

    l,r,block,ds,hs,active,supports,mat = data(6311,6679)
    assert (l,r) == (820,861) and len(block) == 41
    assert (ps[819],ps[859]) == (6301,6673)
    assert (ps[828],ps[860]) == (6361,6679)
    assert (ds[6361],ds[6679]) == (53,159)
    assert (hs[6361],hs[6679]) == (106,318)
    assert supports[6361] == supports[6679] == [6361,6679]
    assert bareiss(mat) == 0
    print('shift +1 n=41:', l,r-1, 'orders', ds[6361],ds[6679], 'supports',supports[6361], 'det=0')

    l,r,block,ds,hs,active,supports,mat = data(2857,3061)
    assert (l,r) == (414,438)
    assert [(p,hs[p]) for p in active] == [(2857,102),(2971,110),(3061,204)]
    H = [i for i,p in enumerate(active) if 2*hs[p] > 3061-2857]
    assert contract(mat,H) == (1, [[0]])
    assert bareiss(mat) == 0
    print('small one-low window:', l,r-1, 'active',[(p,hs[p]) for p in active], 'K=[[0]]')

    l,r,block,ds,hs,active,supports,mat = data(5579617,5596223)
    assert (l,r) == (385871,386954)
    assert [(p,hs[p]) for p in active] == [(5579617,874),(5596223,16606)]
    assert supports == {5579617:[5579617,5588357,5595349,5596223],5596223:[5579617,5596223]}
    assert len(set(hs.values())) == len(block)
    assert contract(mat,[1]) == (1, [[0]]) and bareiss(mat) == 0
    print('distinct-full-columns one-low window:',l,r-1,'active',[(p,hs[p]) for p in active], 'supports',supports, 'K=[[0]]')

    l,r,block = window(1282661,1923991)
    W = block[-1]-block[0]
    cyc = [1282661,1923991,1539193]
    hs = {p:lcm(2,order2(p,small)) for p in cyc}
    assert hs == {1282661:256532,1923991:641330,1539193:384798}
    assert 3*hs[cyc[0]] > W and hs[cyc[0]]%3 != 0
    assert all(2*hs[p] > W for p in cyc[1:])
    for i,p in enumerate(cyc):
        prev = cyc[i-1]
        assert set(q for q in block if (q-p)%hs[p] == 0) == {prev,p}
    print('odd forced SCC:',l,r-1,'cycle',cyc,'orders',hs,'factor=2 (full determinant even)')

    # Exhaustive generic binary matrices through size 4, every admissible F
    # (including empty); validates the implementation against direct Bareiss.
    for n in range(1,5):
        off = [(i,j) for i in range(n) for j in range(n) if i != j]
        for mask in range(1<<len(off)):
            a = [[int(i==j) for j in range(n)] for i in range(n)]
            for k,(i,j) in enumerate(off):
                a[i][j] = (mask>>k)&1
            eligible = [j for j in range(n) if sum(a[i][j] for i in range(n)) <= 2]
            d = bareiss(a)
            for sub in range(1<<len(eligible)):
                F = [j for k,j in enumerate(eligible) if (sub>>k)&1]
                factor,K = contract(a,F)
                assert factor*bareiss(K) == d
    print('all certificates passed; generic contraction checked for all binary unit-diagonal matrices through size 4')


if __name__ == '__main__':
    certificate()
