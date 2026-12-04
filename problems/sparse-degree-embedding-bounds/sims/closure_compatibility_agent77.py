#!/usr/bin/env python3
"""Exact combinatorial diagnostics for the acyclic closure criterion.

No geometric or novelty verdict is inferred from this computation.  The analytic
proof is in ../im-results/acyclic-closure-open-bound-agent77.md.  Exhaustively classifies all codes
on four labels that contain the empty word and are closed under intersections.
"""

import json
from collections import Counter
from itertools import combinations, permutations


def bits(s):
    while s:
        b = s & -s
        yield b
        s -= b


def analyze(code, n):
    code = frozenset(code)
    full = (1 << n) - 1
    closures = {}
    for s in range(1 << n):
        supersets = [e for e in code if s & e == s]
        if supersets:
            value = full
            for e in supersets:
                value &= e
            closures[s] = value
    selected = set()
    witnesses = {}
    for s, b in closures.items():
        if s.bit_count() < 2:
            continue
        for j in bits(b & ~s):
            if all(not closures[s ^ i] & j for i in bits(s)):
                selected.add(b)
                witnesses.setdefault(b, []).append((s, j))
    proper = {}
    t = 1
    for b in selected:
        below = [h for h in code if h != b and h & b == h]
        hs = [h for h in below if not any(h != z and h & z == h for z in below)]
        assert len(hs) >= 2 and all(hs)
        proper[b] = hs
        t = max(t, *( (b & ~h).bit_count() for h in hs))
    edges = set()
    reasons = []
    for b in selected:
        for d in selected:
            if b | d not in closures:
                continue
            for h in proper[d]:
                complement = d & ~h
                if b & complement and closures[b & ~complement] == b:
                    assert b != d
                    edges.add((d, b))
                    reasons.append((d, b, h))
    remaining = set(selected)
    topo = []
    while remaining:
        available = sorted(b for b in remaining
                           if not any(dst == b and src in remaining for src, dst in edges))
        if not available:
            break
        topo.extend(available)
        remaining.difference_update(available)
    laminar = all(not (b & d) or b & d in (b, d) or b | d not in closures
                  for b, d in combinations(selected, 2))
    acyclic = not remaining
    assert not laminar or acyclic
    return dict(selected=sorted(selected), t=t, edges=sorted(edges),
                reasons=sorted(reasons), laminar=laminar, acyclic=acyclic,
                topological_order=topo, residual=sorted(remaining),
                witnesses={str(b): witnesses[b] for b in sorted(selected)})


def display(code, n):
    return [''.join(str(i + 1) for i in range(n) if w >> i & 1) or 'empty'
            for w in sorted(code)]


def main():
    n = 4
    counts = Counter()
    cyclic_orbits = Counter()
    representatives = {}
    relabelings = list(permutations(range(n)))
    for mask in range(1 << 15):
        code = {0} | {w for w in range(1, 16) if mask >> (w - 1) & 1}
        if any(a & b not in code for a, b in combinations(code, 2)):
            continue
        result = analyze(code, n)
        key = 'laminar' if result['laminar'] else ('acyclic_nonlaminar' if result['acyclic'] else 'cyclic')
        counts[key] += 1
        if key == 'cyclic':
            canonical = min(tuple(sorted(sum(1 << p[i] for i in range(n) if w >> i & 1)
                                         for w in code)) for p in relabelings)
            cyclic_orbits[canonical] += 1
        if key not in representatives or len(code) < len(representatives[key]['raw_code']):
            representatives[key] = dict(raw_code=sorted(code), code=display(code, n), analysis=result)
    examples = {
        'nonlaminar_acyclic': {0, 1, 2, 4, 8, 3, 7, 11, 15},
        'two_cycle': {0, 1, 2, 4, 8, 3, 9, 6, 7, 11, 15},
        'two_private_extensions': {0, 1, 2, 4, 8, 16, 7, 15, 23},
    }
    examples_report = {}
    for name, code in examples.items():
        nn = max(code).bit_length()
        assert all(a & b in code for a, b in combinations(code, 2))
        examples_report[name] = dict(code=display(code, nn), analysis=analyze(code, nn))
    assert examples_report['nonlaminar_acyclic']['analysis']['acyclic']
    assert not examples_report['nonlaminar_acyclic']['analysis']['laminar']
    assert not examples_report['two_cycle']['analysis']['acyclic']
    assert examples_report['two_private_extensions']['analysis']['laminar']
    print(json.dumps(dict(n=4, intersection_complete_codes=sum(counts.values()),
                          classification=dict(counts), representatives=representatives,
                          cyclic_isomorphism_types=[dict(code=display(c, n), labeled_count=count)
                                                    for c, count in sorted(cyclic_orbits.items())],
                          examples=examples_report), indent=2))


if __name__ == '__main__':
    main()
