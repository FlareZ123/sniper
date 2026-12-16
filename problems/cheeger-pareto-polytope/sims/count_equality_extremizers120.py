#!/usr/bin/env python3
"""Exact enumeration implied by the all-order minimum-graph classification.

This derives the simultaneous S4 action on four vertex positions and six edge
positions directly. Rooted-tree counts use unordered branch multisets. A small
independent canonical-string enumeration checks the first three P palettes.
No graph counts are inferred from numerical experiments.
"""
from collections import Counter
from itertools import combinations, permutations
from pathlib import Path
import argparse
import json


def cycle_count(permutation):
    unseen = set(range(len(permutation)))
    answer = 0
    while unseen:
        answer += 1
        v = min(unseen)
        while v in unseen:
            unseen.remove(v)
            v = permutation[v]
    return answer


def cycle_index():
    pairs = list(combinations(range(4), 2))
    answer = Counter()
    for permutation in permutations(range(4)):
        edge_action = [pairs.index(tuple(sorted((permutation[i], permutation[j])))) for i, j in pairs]
        answer[cycle_count(permutation), cycle_count(edge_action)] += 1
    expected = {(4, 6): 1, (3, 4): 6, (2, 4): 3, (2, 2): 8, (1, 2): 6}
    assert dict(answer) == expected and sum(answer.values()) == 24
    return answer


def multiset_coefficient(weights, degree):
    """Coefficient of product (1-z^j)^(-weights[j]), exact integers."""
    coefficients = [1] + [0] * degree
    for size, types in sorted(weights.items()):
        for _ in range(types):
            for exponent in range(size, degree + 1):
                coefficients[exponent] += coefficients[exponent-size]
    return coefficients[degree]


def rooted_counts(maximum):
    counts = {}
    for order in range(1, maximum + 1):
        counts[order] = multiset_coefficient(counts, order-1)
    return counts


def branch_multisets(palette, remaining, first=0):
    if remaining == 0:
        yield ()
        return
    for index in range(first, len(palette)):
        size, code = palette[index]
        if size > remaining:
            continue
        for tail in branch_multisets(palette, remaining-size, index):
            yield (code,) + tail


def canonical_tree_check():
    trees = {}
    for order in range(1, 7):
        palette = sorted((size, code) for size, codes in trees.items() for code in codes)
        trees[order] = {"(" + "".join(sorted(branches)) + ")"
                        for branches in branch_multisets(palette, order-1)}
    assert {n:len(codes) for n,codes in trees.items()} == rooted_counts(6)
    answer = []
    for s in (1, 2, 3):
        palette = sorted((size, code) for size, codes in trees.items() if size <= 2*s for code in codes)
        codes = {"(" + "".join(sorted(branches)) + ")"
                 for branches in branch_multisets(palette, 4*s-1)}
        expected = multiset_coefficient({n:len(codes) for n,codes in trees.items() if n <= 2*s}, 4*s-1)
        assert len(codes) == expected
        answer.append({"s":s,"P_rooted_types":len(codes)})
    return answer


def run(maximum):
    index = cycle_index()
    counts = rooted_counts(2*maximum)
    rows = []
    for s in range(1, maximum+1):
        q = counts[2*s]
        p = multiset_coefficient({j:counts[j] for j in range(1,2*s+1)},4*s-1)
        numerator = q * sum(multiplicity * p**vertex_cycles * q**edge_cycles
                            for (vertex_cycles,edge_cycles),multiplicity in index.items())
        assert numerator % 24 == 0
        rows.append({"s":s,"order":30*s,"minimum_edges":30*s+7,
                     "P_rooted_types":p,"Q_H_rooted_types":q,
                     "minimum_graph_isomorphism_types":numerator//24})
    assert rows[0]["minimum_graph_isomorphism_types"] == 5
    return {"status":"PASS", "cycle_index":[[a,b,c] for (a,b),c in sorted(index.items())],
            "rooted_tree_counts":counts,"canonical_string_crosscheck":canonical_tree_check(),"rows":rows}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-s",type=int,default=5)
    parser.add_argument("--output",type=Path)
    arguments=parser.parse_args()
    assert 1 <= arguments.max_s <= 8
    report=run(arguments.max_s)
    print(json.dumps(report,indent=2,sort_keys=True))
    if arguments.output:
        arguments.output.write_text(json.dumps(report,indent=2,sort_keys=True)+"\n")
