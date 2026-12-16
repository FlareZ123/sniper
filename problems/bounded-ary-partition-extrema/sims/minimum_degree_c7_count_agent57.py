#!/usr/bin/env python3
"""Exact table/distinctness regression for the minimum-degree c=7 theorem.

This enumerates only the analytically accepted parameter table. It checks mask
validity and distinctness; it does not scan or infer coefficient positivity.
"""
from collections import Counter


def accepted_masks(L):
    assert L >= 8
    e = L * L
    result = {}

    def add(family, r, s, x, y, reflect=False):
        starts = (0, L, 2 * e - L, 2 * e,
                  e - L + r, e + s, x, y)
        assert len(set(starts)) == 8 and e not in starts
        starts = tuple(sorted(starts))
        label = (family, r, s, x, y, False)
        assert starts not in result, (L, label, result.get(starts))
        result[starts] = label
        if reflect:
            reflected = tuple(sorted(2 * e - k for k in starts))
            label = (family, r, s, x, y, True)
            assert reflected not in result, (L, label, result.get(reflected))
            result[reflected] = label

    for v in (0, 1):
        for r in (1, 2):
            add('P central', r, 1, e - 3 * L + v,
                e - 2 * L + v, reflect=True)
    for r in (L - 3, L - 1):
        add('P outer', r, r, 2 * L, 3 * L, reflect=True)
    for r in (1, L - 2):
        add('Q', r, r, 2 * L, e - 2 * L + r, reflect=True)
    for r in range(1, L):
        for gap in (0, 2):
            s = r - gap
            if s >= 1:
                add('R', r, s, 2 * L, 2 * e - 2 * L)
    for r, s in ((L - 2, L - 4), (L - 2, L - 2),
                 (L - 1, L - 2), (L - 1, L - 1)):
        add('S', r, s, 2 * L, e + L + s, reflect=True)
    for r, s in ((1, 1), (L - 1, 1), (L - 1, L - 1)):
        add('T', r, s, e - 2 * L + r, e + L + s)

    expected = {'P central': 8, 'P outer': 4, 'Q': 4,
                'R': 2 * L - 4, 'S': 8, 'T': 3}
    assert dict(Counter(v[0] for v in result.values())) == expected
    assert len(result) == 2 * L + 23
    return result


def verify_table(L):
    e = L * L
    masks = accepted_masks(L)
    for starts, label in masks.items():
        digits = [0] * (2 * e + L)
        for i in starts:
            for j in range(i, i + L):
                digits[j] += 1
        for j in range(e, e + L):
            digits[j] -= 1
        assert set(digits) <= {0, 1}, (L, label)
        assert digits[0] == digits[-1] == 1
        assert sum(digits) == 7 * L
        reflected = tuple(sorted(2 * e - k for k in starts))
        assert reflected in masks
    return len(masks)


if __name__ == '__main__':
    total = sum(verify_table(L) for L in range(8, 41))
    print('PASS: L=8,...,40; %d distinct valid binary masks; each count 2L+23.' % total)
    print('Table/distinctness regression only; all-index positivity is proved in the three companion manuscripts.')
