#!/usr/bin/env python3
"""Independent exact cut spectra for the six claimed order-30 constructions.

No Director checker, certificate, or computed quotient formula is imported.
For each assignment of roots, enumerate every internal subset of every block
and combine them by min-plus convolution. This considers all vertex subsets
exactly: external edges join roots and every block subset belongs to precisely
one of the local tables. The output is a cut minimum at each cardinality, with
and without the hub-root requirement.
"""

from fractions import Fraction
from itertools import combinations
import json


def build_sparse(path_count):
    blocks = [tuple(range(4 * i, 4 * i + 4)) for i in range(4)]
    edges = []
    for i, block in enumerate(blocks):
        a, b, c, d = block
        edges.extend([(a, b), (a, c), (c, d) if i < path_count else (a, d)])
    for q, (i, j) in enumerate(combinations(range(4), 2)):
        a, b = 16 + 2 * q, 17 + 2 * q
        blocks.append((a, b))
        edges.extend([(a, b), (a, 4 * i), (a, 4 * j), (a, 28)])
    blocks.append((28, 29))
    edges.append((28, 29))
    return blocks, edges, 28


def build_h_one():
    blocks = [tuple(range(4 * i, 4 * i + 4)) for i in range(4)]
    edges = []
    for block in blocks:
        a, b, c, d = block
        edges.extend([(a, b), (a, c), (a, d)])
    for q, (i, j) in enumerate(combinations(range(4), 2)):
        for a in (16 + 2 * q, 17 + 2 * q):
            blocks.append((a,))
            edges.extend([(a, 4 * i), (a, 4 * j), (a, 28)])
    blocks.append((28, 29))
    edges.append((28, 29))
    return blocks, edges, 28


def crossing(edges, selected):
    return sum((a in selected) != (b in selected) for a, b in edges)


def graph_checks(blocks, edges, hub):
    vertices = {v for block in blocks for v in block}
    assert vertices == set(range(30))
    assert sum(map(len, blocks)) == 30
    canon_edges = {tuple(sorted(e)) for e in edges}
    assert len(canon_edges) == len(edges)
    assert all(a != b for a, b in edges)
    seen = {0}
    for _ in range(30):
        seen |= {b for a, b in edges if a in seen}
        seen |= {a for a, b in edges if b in seen}
    assert seen == vertices
    block_of = {v: i for i, block in enumerate(blocks) for v in block}
    roots = [block[0] for block in blocks]
    root_set = set(roots)
    internal = [[] for _ in blocks]
    external = []
    for a, b in edges:
        if block_of[a] == block_of[b]:
            internal[block_of[a]].append((a, b))
        else:
            assert a in root_set and b in root_set
            external.append((roots.index(a), roots.index(b)))
    # Exact finite tables: for each root status and chosen cardinality, minimum
    # internal boundary over ALL subsets of this block.
    tables = []
    for block, local_edges in zip(blocks, internal):
        table = [{}, {}]
        for mask in range(1 << len(block)):
            selected = {v for j, v in enumerate(block) if mask >> j & 1}
            on = mask & 1
            size = len(selected)
            cost = crossing(local_edges, selected)
            table[on][size] = min(table[on].get(size, 10**9), cost)
        tables.append(table)
    return tables, external, roots.index(hub)


def minplus(a, b):
    result = {}
    for i, x in a.items():
        for j, y in b.items():
            if i + j <= 15:
                result[i + j] = min(result.get(i + j, 10**9), x + y)
    return result


def cut_spectrum(blocks, edges, hub):
    tables, external, hub_index = graph_checks(blocks, edges, hub)
    minima = [10**9] * 16
    hub_minima = [10**9] * 16
    for mask in range(1 << len(blocks)):
        root_count = mask.bit_count()
        if root_count > 15:
            continue
        intercut = sum(((mask >> a) ^ (mask >> b)) & 1 for a, b in external)
        states = {0: 0}
        for i, table in enumerate(tables):
            states = minplus(states, table[(mask >> i) & 1])
            if not states:
                break
        for size, internal in states.items():
            cost = intercut + internal
            minima[size] = min(minima[size], cost)
            if mask >> hub_index & 1:
                hub_minima[size] = min(hub_minima[size], cost)
    h = min(Fraction(minima[i], i) for i in range(1, 16))
    return minima, hub_minima, h


def run():
    records = []
    degree_sequences = set()
    for paths in range(5):
        blocks, edges, hub = build_sparse(paths)
        minima, hub_minima, h = cut_spectrum(blocks, edges, hub)
        assert len(edges) == 37 and h == Fraction(1, 2)
        assert min(hub_minima[1:]) == 6
        degrees = tuple(sorted(sum(v in e for e in edges) for v in range(30)))
        degree_sequences.add(degrees)
        tight = []
        for i in range(4):
            selected = set(blocks[i]) | {28, 29}
            for q, pair in enumerate(combinations(range(4), 2)):
                if i in pair:
                    selected.update((16 + 2 * q, 17 + 2 * q))
            assert len(selected) == 12 and crossing(edges, selected) == 6
            tight.append(sorted(selected))
        assert set().union(*(set(x) for x in tight)) == set(range(30))
        records.append(dict(kind="sparse", path_blocks=paths, edges=len(edges),
                            h=str(h), cuts_by_size=minima[1:],
                            hub_cuts_by_size=hub_minima[1:],
                            degree_sequence=degrees, tight_sets=tight))
    assert len(degree_sequences) == 5
    blocks, edges, hub = build_h_one()
    minima, hub_minima, h = cut_spectrum(blocks, edges, hub)
    assert len(edges) == 49 and h == 1
    assert min(hub_minima[1:]) == 12
    tight = []
    for i in range(4):
        selected = set(range(4 * i, 4 * i + 4)) | {28, 29}
        for q, pair in enumerate(combinations(range(4), 2)):
            if i in pair:
                selected.update((16 + 2 * q, 17 + 2 * q))
        assert len(selected) == 12 and crossing(edges, selected) == 12
        tight.append(sorted(selected))
    assert set().union(*(set(x) for x in tight)) == set(range(30))
    records.append(dict(kind="h_one", edges=len(edges), h=str(h),
                        cuts_by_size=minima[1:],
                        hub_cuts_by_size=hub_minima[1:], tight_sets=tight))
    print(json.dumps({"status": "PASS", "method": "exact block-subset min-plus",
                      "graphs": records}, indent=2))


if __name__ == "__main__":
    run()
