#!/usr/bin/env python3
"""Exact exponent witness diagnostics for the analytic quaternary rigidity proof."""

def intervals(k):
    return {(-1, 0): 0} | {(i, d): sum(4 ** ((i + t) % k) for t in range(d))
                            for i in range(k) for d in range(1, k)}

def even_reps(k, w, inv, N):
    out = []
    for x in range(w % N, 3 * N + 1, N):
        I = J = 0
        y = x
        for j in range(k):
            z = y % 4
            y //= 4
            if z & 2:
                I += 4 ** j
            if z & 1:
                J += 4 ** j
        if I in inv and J in inv:
            out.append((inv[I], inv[J]))
    return out

def odd_reps(k, w, inv, N):
    # Swap the order returned by even_reps, then decode endpoints.
    out = []
    for J, I in even_reps(k, w, inv, N):
        if I[1] == 0 or J[1] == 0:
            raise AssertionError((k, w, I, J, 'empty interval in witness'))
        a, ilen = I
        c, jlen = J
        out.append((a, (c + jlen) % k, c, (a + ilen - 1) % k))
    return out

def check(k):
    M = 4**k - 1
    N = M // 3
    e = intervals(k)
    inv = {v: u for u, v in e.items()}
    assert len(e) == len(inv)
    count = 0
    for i in range(k):
        for d in range(1, k):
            wanted = ((i, d), ((i + 1) % k, d))
            a = even_reps(k, 2 * e[wanted[0]] + e[wanted[1]], inv, N)
            if 2 <= d <= k - 2:
                assert a == [wanted], (k, i, d, a)
            else:
                assert [p for p in a if all(x[1] in (0, 1, k - 1) for x in p)] == [wanted]
                pp = [p for p in a if all(x[0] == 0 and x[1] > 0 for x in p)]
                assert bool(pp) == (d == 1 and i == k - 2), (k, i, d, pp)
            count += 1
    for d in range(1, k):
        a = even_reps(k, 3 * e[0, d], inv, N)
        assert [p for p in a if all(x[0] == 0 and x[1] > 0 for x in p)] == [((0, d), (0, d))]
        assert not [p for p in a if p[0] in ((-1, 0), (k - 2, 1)) and p[1] in ((-1, 0), (k - 1, 1))]
        count += 1
    E = {(i, j): (2 * 4**j - 4**i) % M for i in range(k) for j in range(k)}
    assert len(set(E.values())) == k * k
    for i in range(k):
        for j in range(k):
            if j in (i, (i - 1) % k):
                continue
            a = odd_reps(k, E[i, j], inv, N)
            wanted = {(i, j, i, j), ((i + 1) % k, (j + 1) % k, j, (i - 1) % k)}
            assert set(a) == wanted, (k, i, j, a, wanted)
            assert not any(a0 == 1 and c == 0 for a0, b, c, d in a)
            assert all((E[a0, b] + 2 * E[c, d]) % M == 3 * E[i, j] % M for a0, b, c, d in a)
            count += 1
    h = 4**k // 2 + 7
    assert h not in {(4**((j+1) % k) + 2*4**((l+1) % k) - 6) % M
                     for j in range(k) for l in range(k)}
    assert h == (E[0, k-1] + 2 * E[1, 1]) % M
    return count + 1

if __name__ == '__main__':
    total = sum(check(k) for k in range(4, 21))
    print(f'PASS {total} exact cyclic exponent witnesses, k=4..20; analytic all-k proof independent of this diagnostic')
