#!/usr/bin/env python3
"""Independent finite diagnostic for the analytic dual-distance theorem."""
from collections import Counter, defaultdict
from math import gcd


def rank(xs):
    pivots = {}
    for x in xs:
        while x:
            j = x.bit_length() - 1
            if j not in pivots:
                pivots[j] = x
                break
            x ^= pivots[j]
    return len(pivots)


def check(n, modulus):
    Q = 1 << n
    N = Q - 1
    P = [1]
    for _ in range(1, N + 1):
        x = P[-1] << 1
        P.append(x ^ modulus if x & Q else x)
    assert P[-1] == 1 and len(set(P[:-1])) == N and 0 not in P
    P = P[:-1]
    L = {x: j for j, x in enumerate(P)}
    g = gcd(5, N)
    x2 = [2*j % N for j in range(N)]
    counts = Counter()
    root_hist = Counter()
    for b in range(g):
        base = [P[6*j % N] ^ P[(b+j) % N] ^ P[(2*b-4*j) % N]
                for j in range(N)]
        for A in range(Q):
            if A:
                row = [v ^ P[(L[A]+i) % N] for v, i in zip(base, x2)]
            else:
                row = base
            mult = Counter(row)
            root_hist.update(mult.values())
            root_hist[0] += Q-len(mult)
            hit = {c for c, k in mult.items() if k == 10}
            if not hit:
                continue
            roots = defaultdict(list)
            for i, C in enumerate(row):
                if C in hit:
                    roots[C].append(P[i])
            for C, R in roots.items():
                assert len(R) == 10
                for d in range(1, n):
                    s = 0
                    for x in R:
                        s ^= P[((2**d-1)*L[x]) % N]
                    assert s == 0
                r = rank(R)
                ri = rank(P[-L[x] % N] for x in R)
                assert (r, ri) == (4+bool(C), 4+bool(A))
                counts[(r, ri)] += N//g
    total = N*((Q-2)*(Q-8)+(2*Q if n%2==0 else 0))//720
    r4 = N*(Q-4)//60 if n%2==0 else 0
    both = N//5 if n%4==0 else 0
    expected = {(4,4):both, (4,5):r4-both, (5,4):r4-both,
                (5,5):total-2*r4+both}
    assert dict(counts) == {k:v for k,v in expected.items() if v}
    assert sum(root_hist.values()) == g*Q*Q
    assert set(root_hist) <= {0, 1, 2, 4, 10}
    print(n, 'A10=', total, 'ranks=', sorted(counts.items()),
          'normalized root histogram=', sorted(root_hist.items()), flush=True)


if __name__ == '__main__':
    for n, mod in [(4,0x13),(5,0x25),(6,0x43),(7,0x83),(8,0x11d),
                   (9,0x211),(10,0x409),(11,0x805)]:
        check(n, mod)
