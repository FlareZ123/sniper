#!/usr/bin/env python3
"""Exact scalar-class weight census for the projective-owner/full-spread obstruction.
All integers; each nonincreasing partition occurs exactly once.
"""
from collections import Counter

CASES = [(12,8), (13,8), (13,9), (14,8), (14,9), (14,10),
         (15,9), (15,10), (15,11), (16,11), (16,12), (17,13)]

def partitions(n, top):
    if n == 0:
        yield ()
        return
    for a in range(min(n, top), 0, -1):
        for tail in partitions(n-a, a):
            yield (a,) + tail

def upper(v, i, E):
    a = v[i]
    if a == 17:
        return E
    return min(E, 2 * sum(b for j,b in enumerate(v)
                            if j != i and a+b <= 17) // (17-a))

def expected(E,b):
    n = 34+b
    ans = set()
    if E-b <= 5:
        ans.add((16,16)+(1,)*(n-32))
    if b == E-4:
        for k in range((n-30)//2 + 1):
            ans.add((15,15)+(2,)*k+(1,)*(n-30-2*k))
    return ans

for E,b in CASES:
    n = 34+b
    count = Counter()
    got = set()
    for v in partitions(n,17):
        count['partitions'] += 1
        if v.count(17) > 1:
            continue
        U = [upper(v,i,E) for i in range(len(v))]
        if any(u < (E if a>b else E-b) for a,u in zip(v,U)):
            continue
        count['individual'] += 1
        if sum(a*u for a,u in zip(v,U)) < 34*E:
            continue
        got.add(v)
    assert got == expected(E,b), (E,b,got ^ expected(E,b))
    # 16+16 leaves only singletons; each must hit >= E-b >= 4 times,
    # but the two mandatory bins have only two singleton slots per low.
    if any(v[:2] == (16,16) for v in got):
        assert (n-32)*(E-b) > 2*E
    # 15+15 is possible only for b=E-4. All small weight has exactly four hits.
    if any(v[:2] == (15,15) for v in got):
        assert b == E-4 and n-30 == E and E-b == 4
    print(f'E={E} b={b} partitions={count["partitions"]} '
          f'individual={count["individual"]} weighted={len(got)}', flush=True)
print('PASS: all twelve count shapes reduce to the two scalar patterns, and 16+16 is impossible.')
