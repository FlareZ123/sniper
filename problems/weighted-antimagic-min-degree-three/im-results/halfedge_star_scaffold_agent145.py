#!/usr/bin/env python3
"""Exact diagnostics for the halfedge capacity and star scaffold theorems.

Only the Python standard library is used.  The unbounded existence proofs
are in halfedge_star_scaffold_agent145.md.  Exhaustive searches here are
finite witnesses and checks, not substitutes for those proofs.
"""

from __future__ import annotations

from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement, permutations, product
import json

from sparse_incidence_scaffold_agent145 import edge, hall_permutations


def column_sums(b, columns, values, mod=None):
    result = [0] * b
    for column, value in zip(columns, values):
        assert len(column) in (1, 2) and len(set(column)) == len(column)
        for vertex in column:
            result[vertex] += value
    return tuple(value if mod is None else value % mod for value in result)


def matrix_rank(b, columns):
    rows = [[int(v in column) for column in columns] for v in range(b)]
    rank = 0
    for j in range(len(columns)):
        pivot = next((i for i in range(rank, b) if rows[i][j]), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        factor = 1 if rows[rank][j] == 1 else 2
        rows[rank] = [(factor * value) % 3 for value in rows[rank]]
        for i in range(b):
            if i != rank and rows[i][j]:
                multiplier = rows[i][j]
                rows[i] = [(a - multiplier * c) % 3
                           for a, c in zip(rows[i], rows[rank])]
        rank += 1
        if rank == b:
            break
    return rank


def rank_from_components(b, columns):
    adjacency = [[] for _ in range(b)]
    boundary = set()
    for column in columns:
        if len(column) == 1:
            boundary.add(column[0])
        else:
            u, v = column
            adjacency[u].append(v)
            adjacency[v].append(u)
    unseen, deficient_components = set(range(b)), 0
    while unseen:
        start = min(unseen)
        colors, todo, bipartite = {start: 0}, [start], True
        while todo:
            v = todo.pop()
            for u in adjacency[v]:
                if u not in colors:
                    colors[u] = 1 - colors[v]
                    todo.append(u)
                elif colors[u] == colors[v]:
                    bipartite = False
        unseen -= colors.keys()
        if bipartite and not (boundary & colors.keys()):
            deficient_components += 1
    return b - deficient_components


def exact_fibers(b, columns):
    assert len(columns) <= 3 * b // 2
    assert matrix_rank(b, columns) == rank_from_components(b, columns)
    attainable, balanced = set(), set()
    assignment_count = 0
    for values in product(range(3), repeat=len(columns)):
        target = column_sums(b, columns, values, 3)
        attainable.add(target)
        if max(Counter(values).values(), default=0) <= b:
            balanced.add(target)
        assignment_count += 1
    assert attainable == balanced, (b, columns, attainable - balanced)
    return assignment_count, len(attainable)


def census():
    records = []
    for b in range(1, 5):
        universe = tuple((v,) for v in range(b)) + tuple(combinations(range(b), 2))
        instances = assignments = targets = 0
        for m in range(3 * b // 2 + 1):
            for columns in combinations(universe, m):
                count, image_size = exact_fibers(b, columns)
                instances += 1
                assignments += count
                targets += image_size
        records.append({'kind': 'distinct_columns', 'rows': b,
                        'instances': instances, 'assignments': assignments,
                        'attainable_targets_summed': targets})
    # Parallel physical edges or boundary halfedges are permitted in the
    # incidence theorem.  This additional three-row census includes them.
    b = 3
    universe = tuple((v,) for v in range(b)) + tuple(combinations(range(b), 2))
    instances = assignments = targets = 0
    for m in range(3 * b // 2 + 1):
        for columns in combinations_with_replacement(universe, m):
            count, image_size = exact_fibers(b, columns)
            instances += 1
            assignments += count
            targets += image_size
    records.append({'kind': 'parallel_columns_allowed', 'rows': b,
                    'instances': instances, 'assignments': assignments,
                    'attainable_targets_summed': targets})
    return records


def halfedge_path(length):
    b = length + 1
    columns = [(0,)] + [edge(v, v + 1) for v in range(length)] + [(length,)]
    values = [1 if i % 2 == 0 else -1 for i in range(len(columns))]
    assert column_sums(b, columns, values, 3) == (0,) * b
    difference = abs(values.count(1) - values.count(-1))
    assert difference == (length % 2)
    assert len(columns) == b + 1
    return {'kind': 'two_halfedges', 'path_length': length, 'rows': b,
            'support': len(columns), 'sign_imbalance': difference}


def odd_cycle_halfedge(cycle_length, path_length):
    assert cycle_length >= 3 and cycle_length % 2 == 1
    columns = [edge(i, (i + 1) % cycle_length) for i in range(cycle_length)]
    values = [1 if i % 2 == 0 else -1 for i in range(cycle_length)]
    if path_length:
        vertices = [0] + list(range(cycle_length, cycle_length + path_length))
        for i in range(path_length):
            columns.append(edge(vertices[i], vertices[i + 1]))
            values.append(1 if i % 2 == 0 else -1)
        halfedge_sign = -values[-1]
        endpoint = vertices[-1]
    else:
        halfedge_sign, endpoint = 1, 0
    columns.append((endpoint,))
    values.append(halfedge_sign)
    b = cycle_length + path_length
    assert column_sums(b, columns, values, 3) == (0,) * b
    difference = abs(values.count(1) - values.count(-1))
    assert difference == (1 if path_length % 2 else 2)
    assert len(columns) == b + 1
    return {'kind': 'odd_cycle_halfedge', 'cycle_length': cycle_length,
            'path_length': path_length, 'rows': b,
            'support': len(columns), 'sign_imbalance': difference}


def kernel_checks():
    records = [halfedge_path(length) for length in range(10)]
    records += [odd_cycle_halfedge(p, length)
                for p in (3, 5, 7) for length in range(8)]
    # The only imbalance-two case outside the uniform b >= 4 bound.
    boundary_columns = [(0, 1), (1, 2), (0, 2), (0,)]
    boundary_values = (1, -1, 1, 1)
    assert column_sums(3, boundary_columns, boundary_values, 3) == (0, 0, 0)
    assert Counter(value % 3 for value in boundary_values) == {1: 3, 2: 1}
    return records


def example(extra_free_edge=False):
    b, t = 4, 5
    leaves = list(range(b, b + t))
    terminals = [edge(i, b + i) for i in range(b)] + [edge(0, 8)]
    endpoints = [((i - 1) % b, (i + 1) % b) for i in range(b)] + [(1, 3)]
    controls = [edge(x, y) for y, ends in zip(leaves, endpoints) for x in ends]
    constrained = [edge(b + i, (i + 2) % b) for i in range(b)]
    constrained += [edge(4, 5), edge(6, 7)]
    free = list(combinations(range(b), 2))
    if extra_free_edge:
        free.append(edge(2, 8))
    h_edges = constrained + free
    columns = [tuple(v - b for v in e if b <= v < 2 * b) for e in constrained]
    all_edges = terminals + controls + h_edges
    assert len(all_edges) == len(set(all_edges)) == 3 * t + len(h_edges)
    assert len(constrained) <= 3 * b // 2 and matrix_rank(b, columns) == b
    assert len(h_edges) >= 3 * b
    assert all(not set(e) & set(range(b, 2 * b)) for e in free)
    return b, t, leaves, terminals, endpoints, constrained, free, columns, all_edges


def weighted_sums(vertex_count, labels, weights):
    totals = list(weights)
    for (u, v), label in labels.items():
        totals[u] += label
        totals[v] += label
    assert len(totals) == vertex_count
    return totals


def construct_labeling(extra_free_edge, weights):
    (b, t, leaves, terminals, endpoints, constrained,
     free, columns, all_edges) = example(extra_free_edge)
    n, m = b + t, len(all_edges)
    demands = tuple(-weights[b + i] % 3 for i in range(b))
    for residues in product(range(3), repeat=len(columns)):
        if (max(Counter(residues).values()) <= b
                and column_sums(b, columns, residues, 3) == demands):
            break
    else:
        raise AssertionError('No balanced halfedge realization')

    pool = defaultdict(list)
    for label in range(3 * t + 1, m + 1):
        pool[label % 3].append(label)
    assert min(len(pool[r]) for r in range(3)) >= b
    labels = {}
    for e, residue in zip(constrained, residues):
        labels[e] = pool[residue].pop(0)
    leftover = sorted(label for values in pool.values() for label in values)
    assert len(leftover) == len(free)
    labels.update(zip(free, leftover))
    initial = weighted_sums(n, labels, weights)
    assert all(initial[y] % 3 == 0 for y in range(b, 2 * b))

    # The literal J has two parallel-edge components, one with an extra
    # edge.  Exhaustion supplies a concrete signing, independently of the
    # spanning-unicyclic existence argument in the manuscript.
    for signs in product((1, -1), repeat=t):
        center_residues = initial[:b]
        for (u, v), sign in zip(endpoints, signs):
            center_residues[u] += sign
            center_residues[v] -= sign
        if all(value % 3 != 0 for value in center_residues):
            break
    else:
        raise AssertionError('No control signing')

    ip, jp, constant = hall_permutations([initial[y] // 3 for y in leaves])
    for k, (y, (u, v), sign) in enumerate(zip(leaves, endpoints, signs)):
        positive, negative = (u, v) if sign == 1 else (v, u)
        labels[edge(y, positive)] = 3 * ip[k] - 2
        labels[edge(y, negative)] = 3 * jp[k] - 1
    partial = weighted_sums(n, labels, weights)

    # Exact small ordering-stars witness.  Its constrained vertices are
    # the four centers and the single ordinary leaf u, not the anchors.
    ordinary = [8]
    ordered_vertices = list(range(b)) + ordinary
    for ranks in permutations(range(1, t + 1)):
        ordered_scores = {v: partial[v] // 3 for v in ordered_vertices}
        for e, rank in zip(terminals, ranks):
            for v in e:
                if v in ordered_scores:
                    ordered_scores[v] += rank
        if len(set(ordered_scores.values())) == len(ordered_vertices):
            break
    else:
        raise AssertionError('No ordering-stars witness')
    labels.update((e, 3 * rank) for e, rank in zip(terminals, ranks))

    totals = weighted_sums(n, labels, weights)
    assert set(labels) == set(all_edges)
    assert sorted(labels.values()) == list(range(1, m + 1))
    assert len(set(totals)) == n
    assert len({totals[v] // 3 for v in ordered_vertices}) == len(ordered_vertices)
    assert len({totals[y] // 3 for y in leaves}) == t
    assert all(totals[y] % 3 == 0 for y in range(b, 2 * b))
    assert all(totals[x] % 3 != 0 for x in range(b))
    assert all((totals[y] // 3) % (t + 1) == (constant - 1 + rank) % (t + 1)
               for y, rank in zip(leaves, ranks))

    names = [f'x{i}' for i in range(b)] + [f'y{i}' for i in range(b)] + ['u']
    degrees = Counter(v for e in all_edges for v in e)
    return {'vertices': n, 'edges': m, 'centers': b, 'leaves': t,
            'residual_edges': len(constrained) + len(free),
            'constrained_edges': len(constrained), 'minimum_degree': min(degrees.values()),
            'extra_free_edge': extra_free_edge,
            'weights': dict(zip(names, weights)),
            'weighted_vertex_sums': dict(zip(names, totals)),
            'terminal_ranks_in_leaf_order': ranks,
            'hall_i': ip, 'hall_j': jp, 'hall_constant': constant,
            'edge_labels': [{'ends': [names[u], names[v]], 'label': label}
                            for (u, v), label in sorted(labels.items())],
            'all_distinct': True, 'labels_are_full_interval': True}


def main():
    fibers = census()
    kernels = kernel_checks()
    weightings = [[0] * 9,
                  [(-1 if v % 2 else 1) * (v * v + 3 * v + 2) for v in range(9)]]
    labelings = [construct_labeling(extra, weights)
                 for extra in (False, True) for weights in weightings]
    output = {'status': 'PASS',
              'scope': 'Finite diagnostics; the manuscript gives the all-order proofs.',
              'fiber_censuses': fibers,
              'total_incidence_instances': sum(r['instances'] for r in fibers),
              'total_incidence_assignments': sum(r['assignments'] for r in fibers),
              'kernel_checks': kernels,
              'complete_labelings': labelings}
    print(json.dumps(output, indent=2))


if __name__ == '__main__':
    main()
