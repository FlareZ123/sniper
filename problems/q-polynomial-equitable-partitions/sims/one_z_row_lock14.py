"""Exact finite scalar checks for the all-exponent analytic row theorem.
No graph search or primary-exponent cutoff is used for the seven patterns.
"""
from itertools import product
from math import gcd


def cube(a):
    for y01, y02, y12, z in product(range(-8, 9), repeat=4):
        x = (a[0]+y01+y02-z, a[1]+y01+y12-z, a[2]+y02+y12-z)
        if max(map(abs, x)) <= 8:
            return True
    return False


def patterns():
    old, new = [], []
    for m in range(1, 33):
        if gcd(m, 105) != 1:
            continue
        for k in range(4):
            for mask in range(1 << k):
                es = (k,) + tuple(j for j in range(k-1, -1, -1) if mask >> j & 1)
                terms = [(-1 if i % 2 == 0 else 1)*m*3**e for i, e in enumerate(es)]
                sums = [sum(terms[i:]) for i in range(len(terms))]
                if not (-32 <= sums[0] <= -3 and all(abs(s) <= 32 for s in sums)):
                    continue
                d3 = 35+sums[0]
                d7 = tuple(d for d in (15, 30) if cube((d3, 21, d)))
                if not d7:
                    continue
                row = m, es, d3, d7
                old.append(row)
                if -16 <= sums[0] <= -12 and all(abs(s) <= 16 for s in sums):
                    new.append(row)
    assert len(old) == 42
    assert new == [
        (2, (2, 0), 19, (15, 30)),
        (2, (2, 1), 23, (15, 30)),
        (2, (2, 1, 0), 21, (15, 30)),
        (4, (1,), 23, (15, 30)),
        (8, (1, 0), 19, (15, 30)),
        (13, (0,), 22, (15, 30)),
        (16, (0,), 19, (15, 30)),
    ]
    print("relative AB/BC patterns:", len(old), "->", len(new), new)


def scalar_gates():
    for a, b in product(range(3), repeat=2):
        if 35*(a-b) % 3 == 0:
            assert a == b
    rows = []
    for q, h, z in product((5, 7), (1, 2), range(-16, 17)):
        if q == 5 and h != 1:
            continue
        alien = 12-q
        x = 105*h//q+z
        r = 105*h//q+3*z
        if z % alien or not (-16 <= x <= 16 and 0 <= r <= 105//q):
            continue
        rows.append((q,h,z,x,r))
    assert rows == [(5,1,-7,14,0), (7,1,-5,10,0), (7,1,0,15,15)]
    for q,h,z,x,r in rows:
        possible = [s for s in range(-32,33) if abs(s-35) <= 16 and abs(s+z) <= 16]
        assert possible == (list(range(19,24)) if q==5 else list(range(19,22)) if z==-5 else [])
    for p in (3,5,7,11):
        for e in range(3):
            n=p**e
            units=list(range(n)) if e==0 else [u for u in range(n) if u%p]
            assert {(u+v)%n for u in units for v in units} == set(range(n))
    print("scalar count/inverse gates and small odd-order sanity checks passed")


if __name__ == "__main__":
    scalar_gates()
    patterns()
