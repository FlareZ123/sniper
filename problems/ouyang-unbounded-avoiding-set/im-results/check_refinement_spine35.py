#!/usr/bin/env python3
"""Literal cyclic attaining family for the sharp anchorless refinement-depth bound."""
import json


def inspect(n, targets, left, right):
    assert len(set(targets)) == len(targets)
    counts = dict.fromkeys(targets, 0)
    used_left, used_right = set(), set()
    for a in left:
        for s in targets:
            d = (a-s) % n
            if d in right:
                assert a not in used_left and d not in used_right
                used_left.add(a)
                used_right.add(d)
                counts[s] += 1
    delta = len(left)+len(right)-n
    assert delta > 0
    holes = {s: count-delta for s, count in counts.items()}
    assert min(holes.values()) > 0
    for s in targets:
        assert holes[s] == n-len(left | {(s+d) % n for d in right})
    return delta, counts, holes


def family(L):
    n = 9*L
    targets = [0, L, 3*L]
    left = {r+L*a for r in range(L) for a in (0, 2, 5, 6, 8)}
    right = {r+L*d for r in range(L) for d in (0, 1, 3, 4, 7)}
    left.remove(2*L)
    initial = inspect(n, targets, left, right)
    assert initial[1] == {0: L, L: 3*L-1, 3*L: L}
    assert initial[2] == {0: 1, L: 2*L, 3*L: 1}
    records = []
    j = 0
    while True:
        delta, counts, holes = inspect(n, targets, left, right)
        assert n == 9*L*3**j
        assert delta == L-3**j
        assert counts[0] == L
        assert min(holes.values()) == holes[0] == 3**j
        assert len(targets) == 3+j
        records.append({'steps': j, 'order': n, 'targets': len(targets),
                        'surplus': delta, 'minimum_holes': min(holes.values())})
        if 3**(j+1) >= L:
            break
        diagonal = left & right
        assert len(diagonal) == L
        new_left = {a+t*n for a in left
                    for t in ((0, 2) if a in diagonal else (0, 1, 2))}
        new_right = {d+t*n for d in right
                     for t in ((0, 1) if d in diagonal else (0, 1, 2))}
        new_targets = targets+[n]
        assert {a % n for a in new_left} == left
        assert {d % n for d in new_right} == right
        new_delta, _, new_holes = inspect(3*n, new_targets, new_left, new_right)
        assert new_delta == 3*delta-2*L
        assert all(new_holes[s] >= 3*holes[s % n] for s in new_targets)
        n, targets, left, right = 3*n, new_targets, new_left, new_right
        j += 1
    assert 3**j < L <= 3**(j+1)
    return {'L': L, 'initial_surplus': L-1, 'initial_minimum_holes': 1,
            'maximum_genuine_steps': j, 'states': records}


if __name__ == '__main__':
    print(json.dumps({'status': 'PASS', 'families': [family(L) for L in
                     (2, 3, 4, 9, 10, 27, 28, 82)],
                     'scope': 'Literal attaining chains; general barrier is analytic.'}, indent=2))
