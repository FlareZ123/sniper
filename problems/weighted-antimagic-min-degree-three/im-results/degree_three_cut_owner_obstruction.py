#!/usr/bin/env python3
"""Exact degree-three owner obstruction and all 81 physical witnesses."""

from collections import Counter, defaultdict
from itertools import combinations, product
import json


EDGES = ((0, 1), (2, 3), (0, 2), (0, 3), (1, 2), (1, 3), (4, 5))
TARGETS = (1, 1, 2, 2, 2, 2, 2)


def tree_count(crossing, removed_class):
    adjacency = [[] for _ in range(6)]
    retained = [i for i in crossing if TARGETS[i] != removed_class]
    for i in retained:
        u, v = EDGES[i]
        adjacency[u].append(v)
        adjacency[v].append(u)
    unseen, total = set(range(6)), 0
    while unseen:
        todo, component = [min(unseen)], set()
        while todo:
            v = todo.pop()
            if v in component:
                continue
            component.add(v)
            todo.extend(adjacency[v])
        unseen -= component
        edge_count = sum(len(adjacency[v]) for v in component) // 2
        total += int(component <= set(range(4)) and edge_count == len(component) - 1)
    return total


def physical_witness(base, mixed, signs):
    baseline = [0] * 4
    for (u, v), target in zip(EDGES, TARGETS):
        for w in (u, v):
            if w < 4:
                baseline[w] += 2 * target
    original = [(base[v] - baseline[v]) % 3 for v in range(4)]
    chosen_signs = dict(zip(mixed, signs))
    pools = defaultdict(list)
    for label in range(1, 15):
        pools[label % 3].append(label)
    pairs = []
    final = list(original)
    for i, ((u, v), target) in enumerate(zip(EDGES, TARGETS)):
        sign = chosen_signs.get(i, 0)
        residues = ((2 * target + sign) % 3, (2 * target - sign) % 3)
        pair = [pools[r].pop(0) for r in residues]
        assert sum(pair) % 3 == target
        pairs.append(pair)
        if u < 4:
            final[u] += pair[0]
        if v < 4:
            final[v] += pair[1]
    assert sorted(label for pair in pairs for label in pair) == list(range(1, 15))
    assert all(value % 3 != 0 for value in final)
    return {'effective_base': base, 'original_base': original,
            'mixed_edges': mixed, 'mixed_signs_at_first_end': signs,
            'physical_label_pairs_in_edge_order': pairs,
            'constrained_final_residues': [value % 3 for value in final]}


def main():
    assert Counter(TARGETS) == {1: 2, 2: 5}
    assert Counter(label % 3 for label in range(1, 15)) == {0: 4, 1: 5, 2: 5}
    assert sum(TARGETS) % 3 == sum(range(1, 15)) % 3 == 0
    cuts = []
    for shore in ({0, 2, 4}, {0, 1, 4}, {0, 3, 4}):
        crossing = [i for i, (u, v) in enumerate(EDGES) if (u in shore) != (v in shore)]
        assert len(crossing) == 5
        tau = (tree_count(crossing, 1), tree_count(crossing, 2))
        assert tau in ((2, 2), (0, 4))
        assert tau[0] > 1 or tau[1] > 3
        cuts.append({'shore': sorted(shore), 'crossing_edge_indices': crossing,
                     'tree_counts_classes_1_2': tau})

    orientations = []
    for i in (0, 1):
        for js in combinations(range(2, 7), 3):
            mixed = (i,) + js
            for signs in product((1, -1), repeat=4):
                contribution = [0] * 4
                for ei, sign in zip(mixed, signs):
                    u, v = EDGES[ei]
                    if u < 4:
                        contribution[u] += sign
                    if v < 4:
                        contribution[v] -= sign
                orientations.append((mixed, signs, contribution))
    assert len(orientations) == 20 * 16
    witnesses = []
    for base in product(range(3), repeat=4):
        for mixed, signs, contribution in orientations:
            if all((a + c) % 3 != 0 for a, c in zip(base, contribution)):
                witnesses.append(physical_witness(base, mixed, signs))
                break
        else:
            raise AssertionError(('Uncovered effective base', base))
    assert len(witnesses) == 81
    print(json.dumps({'status': 'PASS', 'scope': 'Strategy obstruction only; all 81 bases feasible.',
                      'edges': EDGES, 'targets': TARGETS, 'mixed_quotas': [0, 1, 3],
                      'maximum_cuts': cuts, 'support_choices': 20,
                      'sign_choices_per_support': 16, 'effective_bases_covered': 81,
                      'physical_witnesses': witnesses}, indent=2))


if __name__ == '__main__':
    main()
