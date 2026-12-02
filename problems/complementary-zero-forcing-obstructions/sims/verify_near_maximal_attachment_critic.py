#!/usr/bin/env python3
"""Independent literal certificate replay for the bounded near-maximal templates.
Run from anywhere; requires Python 3 and a C++17 compiler. No external graph package.
"""
from itertools import product
from pathlib import Path
import subprocess
import tempfile


def expected_cases():
    good = set()
    bad = set()
    for h, counts in product(range(3), product(range(3), repeat=5)):
        p0, p1, p2, q0, q2 = counts
        if h == 1 and p0 + p1 + p2 == 0:
            continue  # C^0 requires a matching pair.
        code = sum(d * 3**i for i, d in enumerate(counts))
        for adj in range(8 if h == 0 else 32):
            # Isolated new edge, or exactly the surviving two-hub family.
            isolated = not (adj or p1 or p2 or q2)
            two_hub = h == 0 and adj in (6, 7) and not (p0 or p1 or q2) and (adj == 7 or p2)
            (good if isolated or two_hub else bad).add((h, adj, code))
    return good, bad


def graph(h, adj, code):
    core = 5 if h == 0 else 7
    counts = tuple((code // 3**i) % 3 for i in range(5))
    n = core + 2 * sum(counts)
    neighbors = [set() for _ in range(n)]
    def add(x, y):
        neighbors[x].add(y)
        neighbors[y].add(x)
    add(0, 1)
    if h == 0:
        for x in (3, 4):
            add(2, x)
    else:
        add(2, 4)
        for x, y in product((2, 3), (5, 6)):
            add(x, y)
        if h == 2:
            add(2, 3)
    for x in range(2, core):
        if (adj >> (x - 2)) & 1:
            add(1, x)
    pair_types = {}
    x = core
    for typ, count in enumerate(counts):
        for _ in range(count):
            y = x + 1
            add(x, y)
            pair_types[frozenset((x, y))] = typ
            if typ in (0, 1, 2):
                for a, b in product((x, y), (2,) if h == 0 else (2, 3)):
                    add(a, b)
            if typ in (1, 2, 4):
                add(1, x)
            if typ in (2, 4):
                add(1, y)
            x += 2
    return counts, neighbors, pair_types


def check_line(line, remaining):
    h, adj, code, d, seed, *steps = map(int, line.split())
    key = (h, adj, code)
    assert key in remaining, ("unexpected or duplicate case", key)
    remaining.remove(key)
    counts, nbrs, pairs = graph(*key)
    m, n = sum(counts), len(nbrs)
    assert 0 <= d < n and 0 <= seed < 2**n
    blue = {x for x in range(n) if (seed >> x) & 1}
    assert d not in blue and len(blue) == m + (1 if h == 0 else 2)
    white = set(range(n)) - blue - {d}
    t = m + (3 if h == 0 else 4)
    assert len(white) == t and len(steps) == 2*t
    used = set()
    for x, y in zip(steps[::2], steps[1::2]):
        assert x in blue and y in white and nbrs[x] & white == {y}, (key, x, y)
        white.remove(y)
        blue.add(y)
        typ = pairs.get(frozenset((x, y)))
        if typ is not None:
            used.add(typ)
    assert not white
    assert {i for i, count in enumerate(counts) if count == 2} <= used, (key, used)


def main():
    good, bad = expected_cases()
    assert len(good) == 39 and len(bad) == 17169
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / 'near'
        src = Path(__file__).with_name('near_maximal_attachment_critic.cpp')
        subprocess.run(['c++', '-O3', '-std=c++17', str(src), '-o', str(exe)], check=True)
        out = subprocess.run([str(exe)], check=True, text=True, stdout=subprocess.PIPE).stdout
    for line in out.splitlines():
        check_line(line, bad)
    assert not bad, ("missing certificates", len(bad))
    print('PASS 17169 independently reconstructed deletion chronologies; 39 family templates; every capped type has an internal force')


if __name__ == '__main__':
    main()
