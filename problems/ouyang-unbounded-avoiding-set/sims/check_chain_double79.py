#!/usr/bin/env python3
"""Finite cores for the all-order redundant-hole obstruction (Agent79).
No group-order cutoff; the group proof is in the companion manuscript.
"""
from collections import deque
from itertools import permutations

T = (1, 3, 9, 27)

def legal(word, offsets=(0, 1, 3, 9)):
    left = [i for i, c in enumerate(word) if c & 1]
    right = [j for j, c in enumerate(word) if c & 2]
    return (all(sum(i-j in offsets for j in right) <= 1 for i in left)
            and all(sum(i-j in offsets for i in left) <= 1 for j in right))

def rigidity():
    start = ((3,), 1, False)
    seen = {start}
    todo = deque([start])
    transitions = 0
    terminal = []
    while todo:
        suffix, phase, bad = state = todo.popleft()
        if legal(suffix+(3,)):
            terminal.append(state)
            assert phase == 0 and not bad
        for c in (1, 2):
            v = suffix+(c,)
            if not legal(v):
                continue
            transitions += 1
            bad2 = bad or (phase == 1 and c != 2) or (phase == 2 and c != 1)
            state2 = (v[-9:], (phase+1)%3, bad2)
            if state2 not in seen:
                seen.add(state2)
                todo.append(state2)
    assert (len(seen), transitions, len(terminal)) == (81, 98, 1)
    return len(seen), transitions, len(terminal)

def mask(j):
    """Bit 1: a saturated left vertex, bit 2: a saturated right vertex.
    Zero here means no guaranteed flag, NOT a known hole.
    """
    if j == 0:
        return 3
    if j % 3:
        return 2 if j % 3 == 1 else 1
    if j % 9:
        return 2 if j % 9 == 3 else 1
    return 0

def survives(k):
    I = set(range(max(0, -k), min(80, 80-k)+1))
    X = {j for j in I if mask(j) & 2}
    Y = {j for j in I if mask(j+k) & 1}
    H = sorted(X & Y)
    P = sorted(I - (X | Y))
    options = [[c for c in P if a<c<b] for a,b in zip(H,H[1:])]
    nodes = 0
    def visit(i, chosen):
        nonlocal nodes
        nodes += 1
        if i < len(options):
            for c in options[i]:
                if all(c-d not in T for d in chosen):
                    if visit(i+1, chosen+[c]):
                        return True
            return False
        x = X | {c+t for c in chosen for t in T}
        y = Y | {c-t for c in chosen for t in T}
        if any(c in x or c in y for c in chosen):
            return False
        holes = sorted(I & x & y)
        possible = I - (x | y)
        return all(any(a<c<b for c in possible)
                   for a,b in zip(holes, holes[1:]))
    return visit(0, []), nodes

if __name__ == '__main__':
    print('four-target closure:', rigidity())
    shifts = [k for k in range(-74,75) if k%3]
    coeffs = [80-4*a-3*c-f for a,c,f in permutations((0,1,3,9,27),3)]
    assert len(shifts)==100 and len(coeffs)==60 and len(set(coeffs))==44
    assert set(coeffs) <= set(shifts)
    total = 0
    for k in shifts:
        ok,nodes = survives(k)
        assert not ok, k
        total += nodes
    print('excluded:', len(shifts), 'shifts;', total, 'search nodes;',
          len(coeffs), 'coefficient assignments;', len(set(coeffs)), 'distinct shifts')
