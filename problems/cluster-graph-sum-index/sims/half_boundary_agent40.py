#!/usr/bin/env python3
"""Exact five-profile certificate for the half-support boundary theorem.
The manuscript proves that no other population profiles require checking,
and that each remaining residue support is an AP. No label bound is used.
"""
from itertools import combinations

EXPECTED = {(9, 2): (756, 50), (9, 3): (1680, 50),
            (10, 2): (1260, 57), (10, 3): (4200, 57),
            (11, 3): (9240, 63)}


def capacity(a):
    n = len(a)
    c = [0] * (2*n-1)
    for i, v in enumerate(a):
        c[2*i] = max(c[2*i], 2*v-3)
        for j in range(i+1, n):
            c[i+j] = max(c[i+j], v+a[j]-1)
    return sum(c)


def main():
    profiles = {(s, u) for s in range(9, 12) for u in (2, 3)
                if u >= s-8}
    assert profiles == set(EXPECTED)
    total = 0
    for s, u in sorted(profiles):
        count, minimum = 0, 10**9
        for threes in combinations(range(s), u):
            remaining = [i for i in range(s) if i not in threes]
            for twos in combinations(remaining, s-2*u):
                a = [1]*s
                for i in threes:
                    a[i] = 3
                for i in twos:
                    a[i] = 2
                assert sum(a) == 2*s
                v = capacity(a)
                assert v > 6*s-5, (s, u, a, v)
                count += 1
                minimum = min(minimum, v)
        assert (count, minimum) == EXPECTED[s, u]
        total += count
        print(s, u, count, minimum)
    assert total == 17136
    print('PASS', total, 'assignments')


if __name__ == '__main__':
    main()
