#!/usr/bin/env python3
"""Independent exact small-field tests of the cycle/torus theorem.

Enumerates the actual unordered pairs x!=y and tests Q_b(x,y)==0 or 1;
does not construct edges using the torus parametrization. The scaling
identity gives all other nonzero levels. No floating-point predicates.
"""
from collections import Counter
from math import isqrt

MODULI = (0x3, 0x7, 0xb, 0x13, 0x25, 0x43, 0x83, 0x11d)


def field(m, modulus):
    n = 1 << m
    exp = [1]
    for _ in range(n - 2):
        x = exp[-1] << 1
        exp.append(x ^ modulus if x & n else x)
    assert len(set(exp)) == n - 1 and 0 not in exp
    x = exp[-1] << 1
    assert (x ^ modulus if x & n else x) == 1
    # Every nonzero residue is a power of an invertible generator,
    # which proves the polynomial quotient is a field.
    log = [0] * n
    for i, x in enumerate(exp):
        log[x] = i
    mul = [[0] * n for _ in range(n)]
    for x in range(1, n):
        for y in range(1, n):
            mul[x][y] = exp[(log[x] + log[y]) % (n - 1)]
    sq = [mul[x][x] for x in range(n)]
    inv = [0] + [exp[-log[x] % (n - 1)] for x in range(1, n)]
    return mul, sq, inv


def masks(adj):
    unseen = {x for x, ys in enumerate(adj) if ys}
    out = []
    while unseen:
        start = min(unseen)
        unseen.remove(start)
        component = [start]
        for x in component:
            for y in adj[x]:
                if y in unseen:
                    unseen.remove(y)
                    component.append(y)
        out.append(component)
    return out


def bitmask(xs):
    return sum(1 << x for x in xs)


def hwb_test(n, t, two_level):
    # n+1 - a*sqrt(n) > c*t, exact integer test
    a = 2 * (t - 1)**2 if two_level else (t - 1)*(t - 2)
    c = 4 if two_level else 3
    u = n + 1 - c*t
    return u > 0 and u*u > a*a*n


def run():
    totals = Counter()
    for m, modulus in enumerate(MODULI, 1):
        n = 1 << m
        mul, sq, inv = field(m, modulus)
        stats = Counter()
        for b in range(1, n):
            z = inv[b]
            trace = 0
            for _ in range(m):
                trace ^= z
                z = sq[z]
            assert trace in (0, 1)
            group_order = n + 1 if trace else n - 1
            # D_j = r^j + r^(-j); D_{j+1} = b D_j + D_{j-1}.
            # In characteristic two D_j=0 iff r^j=1.
            prev, curr, ell = 0, b, 1
            while curr:
                prev, curr = curr, mul[b][curr] ^ prev
                ell += 1
                assert ell <= group_order
            assert ell >= 3 and group_order % ell == 0
            t = group_order // ell
            adj0 = [[] for _ in range(n)]
            adj1 = [[] for _ in range(n)]
            for x in range(n):
                bx = mul[b][x]
                for y in range(x+1, n):
                    value = sq[x] ^ mul[bx][y] ^ sq[y]
                    if value == 0:
                        adj0[x].append(y)
                        adj0[y].append(x)
                    elif value == 1:
                        adj1[x].append(y)
                        adj1[y].append(x)
            comps = masks(adj1)
            path = next(c for c in comps if 0 in c)
            assert len(path) == (ell+1)//2
            assert sorted(len(adj1[x]) for x in path) == [1,1]+[2]*(len(path)-2)
            cycles = [c for c in comps if c is not path]
            assert len(cycles) == (t-1)//2
            assert all(len(c)==ell and all(len(adj1[x])==2 for x in c) for c in cycles)
            assert sum(map(len,comps)) == (group_order+1)//2
            stats['level_classifications'] += 1
            if trace:
                assert not any(adj0)
                if hwb_test(n, t, True):
                    orig = list(map(bitmask, comps))
                    for s in range(2, n):
                        scaled = [bitmask(mul[s][x] for x in c) for c in comps]
                        for c in orig:
                            for d in scaled:
                                assert c & d, (m,b,t,s,c,d)
                                stats['nonsplit_scaled_intersections'] += 1
                    stats['nonsplit_b_in_range'] += 1
            else:
                zeros = masks(adj0)
                assert len(zeros)==t and all(len(c)==ell for c in zeros)
                assert not adj0[0] and all(len(adj0[x])==2 for x in range(1,n))
                stats['zero_classifications'] += 1
                if hwb_test(n,t,False):
                    for c in map(bitmask, zeros):
                        for d in map(bitmask, comps):
                            assert c & d, (m,b,t,c,d)
                            stats['split_intersections'] += 1
                    stats['split_b_in_range'] += 1
        totals.update(stats)
        print(f'N={n}: {dict(stats)}',flush=True)
    print('PASS',dict(totals),flush=True)


if __name__ == '__main__':
    run()
