#!/usr/bin/env python3
"""Finite diagnostics for the endpoint permutation/star-scaffold manuscript.

Constructs actual edge-label permutations and weighted vertex sums.  The
analytic theorem is in the separate manuscript; these finite checks are
not a proof of its all-order claims.  Uses only the standard library.
"""

from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement, permutations, product
import json

from sparse_incidence_scaffold_agent145 import edge, hall_permutations
from halfedge_star_scaffold_agent145 import column_sums


def rank(rows):
    rows = [list(row) for row in rows]
    if not rows:
        return 0
    found = 0
    for j in range(len(rows[0])):
        pivot = next((i for i in range(found, len(rows)) if rows[i][j] % 3), None)
        if pivot is None:
            continue
        rows[found], rows[pivot] = rows[pivot], rows[found]
        multiplier = 1 if rows[found][j] % 3 == 1 else 2
        rows[found] = [(value * multiplier) % 3 for value in rows[found]]
        for i in range(len(rows)):
            if i != found:
                multiplier = rows[i][j] % 3
                rows[i] = [(a - multiplier * c) % 3
                           for a, c in zip(rows[i], rows[found])]
        found += 1
        if found == len(rows):
            break
    return found


def affine_rank(points):
    return rank([[(point[j] - points[0][j]) % 3 for point in points]
                 for j in range(len(points[0]))])


def endpoint_census():
    records = []
    for b in (1, 2):
        n = 3 * b
        universe = tuple(product(range(3), repeat=b))
        labels = tuple(set(permutations((0,) * b + (1,) * b + (2,) * b)))
        systems = full = missing_zero = 0
        first_exception = None
        for points in combinations_with_replacement(universe, n):
            if affine_rank(points) != b:
                continue
            sums = {tuple(sum(label * point[j] for label, point in zip(values, points)) % 3
                          for j in range(b)) for values in labels}
            missing = set(universe) - sums
            assert missing <= {(0,) * b}, (b, points, missing)
            systems += 1
            if missing:
                missing_zero += 1
                if first_exception is None:
                    first_exception = points
            else:
                full += 1
        records.append({'dimension': b, 'length': n,
                        'affinely_spanning_multisets': systems,
                        'balanced_residue_permutations_per_system': len(labels),
                        'full_coverage_systems': full,
                        'zero_only_missing_systems': missing_zero,
                        'first_zero_exception': first_exception})
    return records


def upper_range_counterexample():
    b = 3
    columns = ((0,), (0, 1), (0, 2)) + ((1, 2),) * 5
    image = set()
    balanced = 0
    for values in product(range(3), repeat=len(columns)):
        if max(Counter(values).values()) <= b:
            balanced += 1
            image.add(column_sums(b, columns, values, 3))
    missing = set(product(range(3), repeat=b)) - image
    assert missing == {(0, 0, 0)}
    return {'rows': b, 'columns': columns, 'column_count': len(columns),
            'row_degrees': column_sums(b, columns, (1,) * len(columns)),
            'assignments_examined': 3 ** len(columns),
            'balanced_assignments': balanced, 'balanced_image_size': len(image),
            'missing_targets': sorted(missing)}


def dense_family(n, extra_free_edge=False):
    assert n >= 6 and n % 2 == 0
    b = t = n
    leaves = list(range(n, 2 * n))
    terminals = [edge(n + i, (i + 2) % n) for i in range(n)]
    controls = [(i, (i + 1) % n) for i in range(n)]
    blocks, free = [], []
    for j in range(n // 2):
        ys = (n + 2 * j, n + 2 * j + 1)
        xs = ((2 * j + 4) % n, (2 * j + 5) % n)
        constrained = [edge(*ys)] + [edge(x, y) for x in xs for y in ys]
        blocks.append((ys, constrained))
        free.append(edge(*xs))
    if extra_free_edge:
        assert edge(0, 2) not in free
        free.append(edge(0, 2))
    return {'name': f'dense_six_regular_n{n}' + ('_extra_free_edge' if extra_free_edge else ''),
            'b': b, 't': t, 'leaves': leaves, 'anchors': leaves,
            'terminals': terminals, 'control_ends': controls,
            'blocks': blocks, 'free': free,
            'names': [f'x{i}' for i in range(n)] + [f'y{i}' for i in range(n)]}


def seven_vertex_family(extra_leaves=0):
    b, t = 3, 4 + extra_leaves
    leaves = list(range(b, b + t))
    anchors = (3, 4, 5)
    terminals = [edge(i, b + i) for i in range(b)]
    terminals += [edge(0, y) for y in leaves[3:]]
    control_ends = [(1, 2), (0, 2), (0, 1)] + [(1, 2)] * (1 + extra_leaves)
    constrained = list(combinations(range(3, 7), 2))
    free = list(combinations(range(b), 2))
    return {'name': 'K7' + (f'_plus_{extra_leaves}_degree_three_vertices' if extra_leaves else ''),
            'b': b, 't': t, 'leaves': leaves, 'anchors': anchors,
            'terminals': terminals, 'control_ends': control_ends,
            'blocks': [(anchors, constrained)], 'free': free,
            'names': [f'x{i}' for i in range(b)] + [f'y{i}' for i in range(3)]
                     + [f'u{i}' for i in range(1 + extra_leaves)]}


def weighted_sums(count, labels, weights):
    result = list(weights)
    assert len(result) == count
    for (u, v), label in labels.items():
        result[u] += label
        result[v] += label
    return result


def choose_block_residues(rows, edges, shifted_weights):
    local = {v: i for i, v in enumerate(rows)}
    columns = [tuple(local[v] for v in e if v in local) for e in edges]
    demand = tuple(-shifted_weights[v] % 3 for v in rows)
    for values in product(range(3), repeat=len(edges)):
        if (max(Counter(values).values()) <= len(rows)
                and column_sums(len(rows), columns, values, 3) == demand):
            return dict(zip(edges, values))
    raise AssertionError(('No finite block witness', rows, columns, demand))


def terminal_ranks(spec, partial):
    b, t = spec['b'], spec['t']
    ordinary = [y for y in spec['leaves'] if y not in spec['anchors']]
    ordered = list(range(b)) + ordinary
    if not ordinary:
        # Matching-only ordering: sort partial center sums, then give the
        # increasing terminal ranks to their corresponding matching edges.
        order = sorted(range(b), key=lambda x: (partial[x] // 3, x))
        by_center = {x: rank for rank, x in enumerate(order, 1)}
        ranks = tuple(by_center[next(v for v in e if v < b)]
                      for e in spec['terminals'])
        candidates = [ranks]
    else:
        # At most five terminal edges in the unequal-star examples.
        candidates = permutations(range(1, t + 1))
    for ranks in candidates:
        scores = {v: partial[v] // 3 for v in ordered}
        for e, value in zip(spec['terminals'], ranks):
            for v in e:
                if v in scores:
                    scores[v] += value
        if len(set(scores.values())) == len(ordered):
            return tuple(ranks), ordered
    raise AssertionError('No terminal ordering')


def construct(spec, weights):
    b, t = spec['b'], spec['t']
    vertex_count = b + t
    constrained = [e for rows, block in spec['blocks'] for e in block]
    h_edges = constrained + spec['free']
    n_h = len(h_edges)
    control_edges = [edge(y, x) for y, ends in zip(spec['leaves'], spec['control_ends'])
                     for x in ends]
    all_edges = spec['terminals'] + control_edges + h_edges
    m = len(all_edges)
    assert len(set(all_edges)) == m == 3 * t + n_h
    assert n_h >= 3 * b
    rows = [[int(v in e) for e in h_edges] for v in spec['anchors']]
    assert rank(rows) == b and rank(rows + [[1] * n_h]) == b + 1

    kappa = int(n_h == 3 * b and all(weights[y] % 3 == 0 for y in spec['anchors']))
    shifted = [value + kappa for value in weights]
    assert n_h > 3 * b or any(shifted[y] % 3 for y in spec['anchors'])
    residues = {}
    for block_rows, block_edges in spec['blocks']:
        residues.update(choose_block_residues(block_rows, block_edges, shifted))
    assert len(residues) == len(constrained)
    assert max(Counter(residues.values()).values()) <= b

    pool = defaultdict(list)
    for label in range(3 * t + 1, m + 1):
        pool[label % 3].append(label)
    labels = {}
    for e in constrained:
        labels[e] = pool[residues[e]].pop(0)
    remaining = sorted(label for values in pool.values() for label in values)
    assert len(remaining) == len(spec['free'])
    labels.update(zip(spec['free'], remaining))
    initial = weighted_sums(vertex_count, labels, shifted)
    assert all(initial[y] % 3 == 0 for y in spec['anchors'])

    for signs in product((1, -1), repeat=t):
        center = initial[:b]
        for (u, v), sign in zip(spec['control_ends'], signs):
            center[u] += sign
            center[v] -= sign
        if all(value % 3 != 0 for value in center):
            break
    else:
        raise AssertionError('No control signing')

    ip, jp, constant = hall_permutations([initial[y] // 3 for y in spec['leaves']])
    for index, (y, (u, v), sign) in enumerate(zip(spec['leaves'], spec['control_ends'], signs)):
        positive, negative = (u, v) if sign == 1 else (v, u)
        labels[edge(y, positive)] = 3 * ip[index] - 2
        labels[edge(y, negative)] = 3 * jp[index] - 1
    partial = weighted_sums(vertex_count, labels, shifted)
    ranks, ordered_vertices = terminal_ranks(spec, partial)
    labels.update((e, 3 * value) for e, value in zip(spec['terminals'], ranks))

    final_shifted = weighted_sums(vertex_count, labels, shifted)
    final = weighted_sums(vertex_count, labels, weights)
    assert sorted(labels.values()) == list(range(1, m + 1))
    assert set(labels) == set(all_edges)
    assert len(set(final)) == vertex_count
    assert all(s == value + kappa for s, value in zip(final_shifted, final))
    assert all(final_shifted[y] % 3 == 0 for y in spec['anchors'])
    assert all(final_shifted[x] % 3 != 0 for x in range(b))
    assert len({final_shifted[y] // 3 for y in spec['leaves']}) == t
    assert len({final_shifted[v] // 3 for v in ordered_vertices}) == len(ordered_vertices)
    assert all((final_shifted[y] // 3) % (t + 1) == (constant - 1 + value) % (t + 1)
               for y, value in zip(spec['leaves'], ranks))
    names = spec['names']
    degrees = Counter(v for e in all_edges for v in e)
    return {'graph': spec['name'], 'vertices': vertex_count, 'edges': m,
            'centers': b, 'leaves': t, 'residual_edges': n_h,
            'anchor_incident_edges': len(constrained),
            'ordinary_rank': b, 'augmented_rank': b + 1,
            'minimum_degree': min(degrees.values()), 'maximum_degree': max(degrees.values()),
            'common_weight_shift': kappa, 'weights': dict(zip(names, weights)),
            'weighted_vertex_sums': dict(zip(names, final)),
            'terminal_ranks_in_leaf_order': ranks,
            'edge_labels': [{'ends': [names[u], names[v]], 'label': label}
                            for (u, v), label in sorted(labels.items())],
            'all_distinct': True, 'labels_are_full_interval': True}


def mixed_weights(count):
    return [(-1 if v % 2 else 1) * (v * v + 3 * v + 2) for v in range(count)]


def main():
    labelings = []
    for n in (6, 8):
        spec = dense_family(n)
        for weights in ([0] * (2 * n), mixed_weights(2 * n)):
            labelings.append(construct(spec, weights))
    labelings.append(construct(dense_family(6, True), [0] * 12))
    spec = seven_vertex_family()
    for weights in ([0] * 7, mixed_weights(7)):
        labelings.append(construct(spec, weights))
    labelings.append(construct(seven_vertex_family(1), mixed_weights(8)))
    output = {'status': 'PASS',
              'scope': 'Finite diagnostics; the manuscript supplies the all-order proofs.',
              'endpoint_censuses': endpoint_census(),
              'upper_range_incidence_counterexample': upper_range_counterexample(),
              'complete_labelings': labelings}
    print(json.dumps(output, indent=2))


if __name__ == '__main__':
    main()
