"""Independent exact checker for all odd-marked five-vertex tree cuts.

No numerical, graph-isomorphism, SAT, or discovery-search dependency.
Exhaustive coverage: all125 labeled trees on five vertices and all11
odd marked subsets of size at least three, totaling1375 inputs.
Exclusion: independent U-shore and exact W-signature transversals.
Existence after each toggle: literal nine-label maps for all host pairs.
"""

import itertools
import json
from pathlib import Path
import time

ROOT = Path(__file__).resolve().parent
DATA = ROOT.parent / 'im-results' if ROOT.name == 'sims' else ROOT
PAIRS5 = list(itertools.combinations(range(5), 2))
PAIR_INDEX5 = {p: i for i, p in enumerate(PAIRS5)}
PERMS5 = list(itertools.permutations(range(5)))


def component(edges, start):
    seen = {start}
    todo = [start]
    while todo:
        v = todo.pop()
        for a, b in edges:
            u = b if a == v else a if b == v else None
            if u is not None and u not in seen:
                seen.add(u)
                todo.append(u)
    return seen


def colored_tree_key(edges, marks):
    return min((sum(1 << PAIR_INDEX5[tuple(sorted((p[x], p[y])))]
                    for x, y in edges),
                sum(1 << p[x] for x in marks)) for p in PERMS5)


def coverage(cases):
    keys = set()
    for case in cases:
        edges = [tuple(e) for e in case['tree_edges']]
        marks = set(case['marked_vertices'])
        assert len(edges) == 4 and len(set(edges)) == 4
        assert all(0 <= x < y < 5 for x, y in edges)
        assert len(component(edges, 0)) == 5
        assert len(marks) in (3, 5) and marks <= set(range(5))
        rows = []
        for deleted in edges:
            rest = [e for e in edges if e != deleted]
            c = component(rest, deleted[0])
            assert 0 < len(c) < 5
            if len(c & marks) % 2:
                c = set(range(5)) - c
            assert len(c & marks) % 2 == 0
            rows.append(sum(1 << v for v in c))
        assert rows == case['biadjacency_rows']
        key = colored_tree_key(edges, marks)
        assert key not in keys
        keys.add(key)
    assert len(keys) == 18
    trees = marked_inputs = 0
    all_keys = set()
    for edges in itertools.combinations(PAIRS5, 4):
        if len(component(edges, 0)) != 5:
            continue
        trees += 1
        for size in (3, 5):
            for marks in itertools.combinations(range(5), size):
                key = colored_tree_key(edges, marks)
                assert key in keys
                all_keys.add(key)
                marked_inputs += 1
    assert trees == 125 and marked_inputs == 1375 and all_keys == keys
    return {'labeled_trees': trees, 'labeled_marked_inputs': marked_inputs,
            'marked_tree_isomorphism_types': len(keys)}


def check_case(case):
    n = case['host_order']
    ds = set(case['distances'])
    rows = case['biadjacency_rows']
    assert 9 <= n <= 36 and len(ds) == len(case['distances'])
    assert all(1 <= d <= n // 2 for d in ds)
    signatures = [sum(1 << i for i in range(4) if rows[i] >> j & 1)
                  for j in range(5)]
    assert len(set(signatures)) == 5 and 0 not in signatures

    def adj(x, y):
        return x != y and min((x - y) % n, (y - x) % n) in ds

    def target(x, y):
        if x > y:
            x, y = y, x
        return x < 4 <= y and bool(rows[x] >> (y - 4) & 1)

    def check_literal(image, a, b):
        assert len(image) == 9 and len(set(image)) == 9
        assert all(0 <= x < n for x in image)
        assert a in image and b in image
        for i, j in itertools.combinations(range(9), 2):
            x, y = image[i], image[j]
            toggled = adj(x, y) ^ ({x, y} == {a, b})
            assert toggled == target(i, j)

    witnesses = {int(d): tuple(f) for d, f in case['toggle_witnesses'].items()}
    assert set(witnesses) == set(range(1, n // 2 + 1))
    for d, image in witnesses.items():
        check_literal(image, 0, d)
    for a, b in itertools.combinations(range(n), 2):
        raw = (b - a) % n
        d = min(raw, n - raw)
        sign = 1 if raw == d else -1
        image = tuple((a + sign * x) % n for x in witnesses[d])
        check_literal(image, a, b)

    # Every embedding can be translated so the first U role is zero.
    # The other three roles are ORDERED here, with no assumed automorphism.
    nonneighbors = [x for x in range(1, n) if not adj(0, x)]
    counts = {'ordered_independent_U': 0, 'all_W_classes_nonempty': 0,
              'transversal_nodes': 0, 'full_independent_W_transversals': 0}
    for tail in itertools.permutations(nonneighbors, 3):
        u = (0,) + tail
        if any(adj(x, y) for x, y in itertools.combinations(u, 2)):
            continue
        counts['ordered_independent_U'] += 1
        buckets = {s: [] for s in signatures}
        for w in range(n):
            if w in u:
                continue
            sig = sum(1 << i for i, x in enumerate(u) if adj(x, w))
            if sig in buckets:
                buckets[sig].append(w)
        if not all(buckets[s] for s in signatures):
            continue
        counts['all_W_classes_nonempty'] += 1

        def rec(depth, chosen):
            counts['transversal_nodes'] += 1
            if depth == 5:
                counts['full_independent_W_transversals'] += 1
                raise AssertionError(('target in original host', case['id'], u, chosen))
            for w in buckets[signatures[depth]]:
                if all(not adj(x, w) for x in chosen):
                    rec(depth + 1, chosen + (w,))

        rec(0, ())
    return {'id': case['id'], 'shape': case['shape'],
            'marks': case['marked_vertices'], 'rows': rows,
            'host_order': n, 'distances': sorted(ds),
            'host_degree': sum(adj(0, x) for x in range(n)),
            'toggle_orbits': len(witnesses), 'actual_host_pairs': n * (n - 1) // 2,
            'exclusion': counts, 'status': 'PASS'}


def main():
    start = time.monotonic()
    data = json.loads((DATA / 'tree5_saturation_certificate_agent7.json').read_text())
    assert data['target_order'] == 9
    cases = data['cases']
    assert [c['id'] for c in cases] == list(range(1, 19))
    cov = coverage(cases)
    results = [check_case(c) for c in cases]
    result = {'coverage': cov, 'cases': results,
              'total_toggle_orbits': sum(r['toggle_orbits'] for r in results),
              'total_literal_pair_checks': sum(r['actual_host_pairs'] for r in results),
              'total_normalized_independent_U': sum(r['exclusion']['ordered_independent_U'] for r in results),
              'total_transversal_nodes': sum(r['exclusion']['transversal_nodes'] for r in results),
              'seconds': time.monotonic() - start, 'status': 'PASS'}
    (DATA / 'tree5_saturation_replay_agent7.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
