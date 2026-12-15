#!/usr/bin/env python3
"""Independent literal verifier for finite prefix + discrepancy-cube certificates.
No packed words, interval masks, minimax cache, or solver-dependent canonical order.
Each certificate is a finite adaptive Bob strategy; terminal nodes invoke the
analytic arbitrary-seed cube lemma, with a bipartite connected-component bound.
"""
from collections import Counter, deque
from pathlib import Path
import sys


def rename(w):
    m = {}
    return tuple(m.setdefault(x, len(m)+1) for x in w)


def orbit(w):
    return min(rename(w), rename(w[::-1]))


def safe(w):
    return all(Counter(w[i:i+k]) != Counter(w[i+k:i+2*k])
               for k in range(1, len(w)//2+1)
               for i in range(len(w)-2*k+1))


def cube_bound(w, g, o, q, uniform=False):
    """Return maximum guaranteed additional insertion bound for this cube.

    Vertex zero is the seed discrepancy; bit i selects the other endpoint
    of the binary interval in coordinate i. The orientation o chooses
    +1 rather than -1 as that other endpoint. Prefix/suffix predecessors
    have difference relative to the seed = count(removed right prefix)
    - count(removed left suffix).
    """
    if not 0 <= g <= len(w) or not 0 <= o < 1 << q:
        raise ValueError("bad terminal gap/orientation")
    forbidden = set()
    for i in range(g+1):
        for j in range(g, len(w)+1):
            a, b = Counter(w[i:g]), Counter(w[g:j])
            d = tuple(b[c]-a[c] for c in range(1, q+1))
            if all(x in (0, (1 if o & (1 << k) else -1))
                   for k, x in enumerate(d)):
                forbidden.add(sum(1 << k for k, x in enumerate(d) if x))
    assert 0 in forbidden
    if uniform:
        v0 = sum(v.bit_count()%2 == 0 for v in forbidden)
        v1 = len(forbidden)-v0
        E, O = (1 << (q-1))-v0, (1 << (q-1))-v1
        return min(2*E+2, 2*O+1), len(forbidden), E, O
    reached = {0}
    todo = deque([0])
    while todo:
        u = todo.popleft()
        for k in range(q):
            v = u ^ (1 << k)
            if v not in forbidden and v not in reached:
                reached.add(v)
                todo.append(v)
    E = sum(v.bit_count()%2 == 0 for v in reached) - 1
    O = len(reached)-1-E
    return min(2*E+2, 2*O+1), len(forbidden), E, O


def verify(path, q, max_prefix, saving, uniform=False):
    if uniform and q < max_prefix:
        raise ValueError("uniform certificate must allow fresh responses at every move")
    assert max_prefix <= (1 << q)-saving
    nodes = {}
    for ln, line in enumerate(Path(path).read_text().splitlines(), 1):
        cols = line.split()
        if len(cols) not in (3, 4):
            raise ValueError(f"bad certificate line {ln}")
        w = () if cols[0] == '-' else tuple(ord(c)-ord('a')+1 if uniform else int(c) for c in cols[0])
        if any(not 1 <= c <= q for c in w) or len(w) > max_prefix or not safe(w):
            raise ValueError(f"invalid word at line {ln}")
        key = orbit(w)
        if key in nodes:
            raise ValueError(f"duplicate orbit at line {ln}")
        kind, g = cols[1], int(cols[2])
        if not 0 <= g <= len(w):
            raise ValueError(f"bad gap at line {ln}")
        if kind == 'seed' and len(cols) == 4:
            nodes[key] = (w, kind, g, int(cols[3]))
        elif kind == 'move' and len(cols) == 3 and len(w) < max_prefix:
            nodes[key] = (w, kind, g, None)
        else:
            raise ValueError(f"bad node at line {ln}")
    seen, terminal = set(), []
    def go(key):
        if key in seen:
            return
        w, kind, g, o = nodes[key]
        seen.add(key)
        if kind == 'seed':
            B, v, E, O = cube_bound(w, g, o, q, uniform)
            assert len(w)+B <= (1 << q)-saving, (w, g, o, B, v, E, O)
            terminal.append((len(w), B, v, E, O))
        else:
            for x in range(1, q+1):
                child = w[:g]+(x,)+w[g:]
                if safe(child):
                    go(orbit(child))
    go(())
    assert len(seen) == len(nodes), (len(seen), len(nodes))
    print(f"PASS: q={q}, prefix<={max_prefix}, T(q)<={(1<<q)-saving}; "
          f"{len(seen)} reachable nodes, {len(terminal)} seed terminals; "
          f"largest total bound={max((n+b for n,b,*_ in terminal),default=max_prefix)}")


if __name__ == '__main__':
    if len(sys.argv) not in (5, 6) or (len(sys.argv)==6 and sys.argv[5]!='--uniform'):
        raise SystemExit('usage: verify_seed80.py certificate q max_prefix saving [--uniform]')
    verify(sys.argv[1], *map(int, sys.argv[2:5]), uniform=len(sys.argv)==6)
