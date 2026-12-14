#!/usr/bin/env python3
"""Literal reproduction of the connected C4 selector-family obstruction.

This verifies geometry and exact projected languages of an explicit infinite
family. The universal proof is in median_subset_obstruction45.md. The lower
bound concerns deterministic width: NFA/UFA width and connection rank are m+1.

Run from any directory with Python 3.10+:
    python research45/median_subset_obstruction45.py
Dependencies are the adjacent, independently checked prefix_closure45.py and
prefix_live_closure45.py. No external packages or network access are used.
"""

from __future__ import annotations

import json
from itertools import product
from math import prod
from pathlib import Path

from prefix_closure45 import Vertex, edge, literal_models
from prefix_live_closure45 import LiveMedianCompiler


def selector_family(m):
    """Return the representation, B/P split, and explicit vertex names."""
    assert m >= 1
    vertices, names = [], []
    for i in range(1, m + 1):
        a = 4 * i - 1
        vertices.extend((
            Vertex(4 * (m - i) + 2, a, (1, 2)),
            Vertex(4 * (m - i) + 1, a, (0, 1)),
            Vertex(8 * m + 4 * (m - i) + 3, 6 * m + 2 - i, (1, 2)),
            Vertex(4 * (m - i) + 3, 5 * m - i, (0, 1)),
        ))
        names.extend((f"x{i}", f"y{i}", f"b{i}", f"a{i}"))
    split = len(vertices)
    for i in range(m, 0, -1):
        vertices.append(Vertex(4 * (m - i) + 4, len(vertices), (1, 2)))
        names.append(f"P{i}")
    vertices.append(Vertex(4 * m + 1, len(vertices), (1,)))
    names.append("R1")
    vertices.append(Vertex(4 * m + 2, len(vertices), (2,)))
    names.append("R2")
    for i in range(m, 0, -1):
        vertices.append(Vertex(8 * m + 4 * (m - i) + 4, len(vertices), (0, 2)))
        names.append(f"Q{i}")
    assert len(vertices) == 6 * m + 2
    assert len(set(v.height for v in vertices)) == len(vertices)
    assert all(i <= v.reach < len(vertices) for i, v in enumerate(vertices))
    return vertices, split, names


def predicted_edges(m, names):
    """Independent symbolic statement of every present edge."""
    loc = {name: i for i, name in enumerate(names)}
    wanted = set()

    def add(a, b):
        wanted.add(tuple(sorted((loc[a], loc[b]))))

    for i in range(1, m + 1):
        for u, v in (("a", "x"), ("x", "b"), ("b", "y"), ("y", "a")):
            add(f"{u}{i}", f"{v}{i}")
        add(f"a{i}", f"P{i}")
        add(f"b{i}", f"Q{i}")
        for j in range(1, i):
            add(f"a{j}", f"b{i}")
    return wanted


def explicit_models(m):
    """Signal zero, followed by each unique positive signal."""
    models = []
    for selected in range(m + 1):
        word = []
        for i in range(1, m + 1):
            # Anchor order x_i,y_i,b_i,a_i.
            word.extend((2, 0, 1, 1) if selected == i else (1, 1, 2, 0))
        models.append(tuple(word))
    return models


def geometry_audit(last_m=60):
    pairs = 0
    for m in range(1, last_m + 1):
        vertices, split, names = selector_family(m)
        actual = {(i, j) for i in range(len(vertices))
                  for j in range(i + 1, len(vertices)) if edge(vertices, i, j)}
        wanted = predicted_edges(m, names)
        assert actual == wanted, (m, actual - wanted, wanted - actual)
        pairs += len(vertices) * (len(vertices) - 1) // 2
        reached, todo = {0}, [0]
        while todo:
            u = todo.pop()
            for v in range(split):
                if v not in reached and edge(vertices, u, v):
                    reached.add(v)
                    todo.append(v)
        assert len(reached) == split
        long = [v for v in vertices[:split] if v.reach >= split]
        assert len(long) == 2 * m
        assert len({v.reach for v in long}) == 2 * m
        assert sum(v.reach < split - 1 for v in vertices[:split]) == 2 * m - 2
        assert (min(v.height for v in long), max(v.height for v in long)) == (3, 12 * m - 1)
    brute = []
    for m in range(1, 5):
        vertices, split, _ = selector_family(m)
        models = literal_models(vertices, split)
        assert set(models) == set(explicit_models(m))
        brute.append({"m": m, "list_assignments_enumerated": 2 ** (4 * m),
                      "proper_B_colorings": len(models)})
    return {"m_range": [1, last_m], "unordered_pairs_checked": pairs,
            "B_connected_including_m1": True, "independent_B_enumeration": brute}


def literal_supports(vertices, split, models, singleton):
    """Per-letter compatible-model sets, computed from literal geometry."""
    result = []
    for p in range(split, len(vertices)):
        available = sum(1 << c for c in vertices[p].palette)
        masks = [1 << c for c in vertices[p].palette] if singleton else [
            mask for mask in range(1, 8) if mask & ~available == 0]
        neighbors = [v for v in range(split) if edge(vertices, v, p)]
        row = []
        for mask in masks:
            compatible = sum(1 << k for k, model in enumerate(models)
                             if all(not (mask >> model[v] & 1) for v in neighbors))
            row.append((mask, compatible))
        result.append(row)
    return result


def exact_word_audit(m, singleton):
    vertices, split, _ = selector_family(m)
    models = explicit_models(m)
    letters = literal_supports(vertices, split, models, singleton)
    rows = {e: set() for e in range(1 << m)}
    accepted = completions = tested = 0
    for word in product(*letters):
        masks = [x[0] for x in word]
        allowed = (1 << len(models)) - 1
        for _, support in word:
            allowed &= support
        E = sum(1 << (i - 1) for i in range(1, m + 1)
                if masks[m - i] & (1 << 1))
        D = sum(1 << (i - 1) for i in range(1, m + 1)
                if masks[2 * m + 2 - i] & (1 << 2))
        expected = D.bit_count() <= 1 and E & D == 0
        multiplicity = ((m + 1 - E.bit_count()) if D == 0 else int(expected))
        assert bool(allowed) == expected, (m, masks, E, D)
        assert allowed.bit_count() == multiplicity
        accepted += bool(allowed)
        completions += allowed.bit_count()
        tested += 1
        if allowed:
            rows[E].add(D)
    assert len({frozenset(row) for row in rows.values()}) == 2 ** m
    if singleton:
        assert tested == 4 ** m
        assert accepted == (m + 2) * 2 ** (m - 1)
        assert completions == (m + 1) * 2 ** m
    else:
        assert tested == 9 ** m
        assert accepted == (2 * m + 3) * 3 ** (m - 1)
        assert completions == (m + 1) * 3 ** m
    return {"m": m, "alphabet": "singleton" if singleton else "nonempty masks",
            "complete_words_checked": tested, "distinct_accepted_words": accepted,
            "B_completion_multiplicity": completions,
            "distinct_suffix_languages": len(rows)}


def rank_and_fooling_certificate(m):
    full = (1 << m) - 1
    E = [full] + [full ^ (1 << i) for i in range(m)]
    D = [0] + [1 << i for i in range(m)]
    matrix = [[int(d.bit_count() <= 1 and e & d == 0) for d in D] for e in E]
    assert all(matrix[i][i] for i in range(m + 1))
    assert all(not (matrix[i][j] and matrix[j][i])
               for i in range(m + 1) for j in range(i + 1, m + 1))
    reduced = [matrix[0]] + [[v - w for v, w in zip(row, matrix[0])]
                             for row in matrix[1:]]
    assert reduced == [[int(i == j) for j in range(m + 1)] for i in range(m + 1)]
    completion_matrix = [[1 + m - e.bit_count()] + row[1:] for e, row in zip(E, matrix)]
    completion_reduced = [completion_matrix[0]] + [
        [v - 2 * w for v, w in zip(row, completion_matrix[0])]
        for row in completion_matrix[1:]]
    assert completion_reduced == reduced
    return {"m": m, "NFA_fooling_set_size": m + 1,
            "nonsingular_connection_minor_size": m + 1,
            "feasibility_and_completion_minors_have_integer_determinant": 1}


def compiler_audit(m):
    vertices, split, names = selector_family(m)
    compiler = LiveMedianCompiler(vertices, split)
    assert compiler.base_sat and len(compiler.components) == 1
    component = compiler.components[0]
    cut = m + 2
    future = compiler.live[0][cut]
    expected_future = sum(3 << (2 * component.local[names.index(f"b{i}")])
                          for i in range(1, m + 1))
    assert future == expected_future
    for i in range(1, m + 1):
        b = names.index(f"b{i}")
        singleton = 1 << (2 * component.local[b] + vertices[b].palette.index(2))
        assert component.atom[m - i][1] & future == singleton
        assert component.atom[m - i][2] & future == 0
    chains = compiler.live_chains[0][cut]
    assert len(chains) == m and all(len(chain) == 1 for chain in chains)
    states = {compiler.initial}
    for layer in range(cut):
        states = {dest for state in states for color in vertices[split + layer].palette
                  if (dest := compiler.step(layer, state, 1 << color)) is not None}
    assert len(states) == 2 ** m
    records = {state[0] for state in states}
    assert records == {(4 * m + 2, 2, 4 * m + 1, 1)}
    assert compiler.critical(cut, 4 * m + 1) == 0
    singleton_count, widths = compiler.count(singletons=True)
    mask_count, mask_widths = compiler.count()
    assert widths[cut] == mask_widths[cut] == 2 ** m
    assert singleton_count == (m + 2) * 2 ** (m - 1)
    assert mask_count == (2 * m + 3) * 3 ** (m - 1)
    return {"m": m, "N": len(vertices), "B_models_q": m + 1,
            "long_expiries_t": 2 * m, "common_B_cut_exceptions_s": 2 * m - 2,
            "fixed_record_cut_layer": cut,
            "top_two_records": [4 * m + 2, 2, 4 * m + 1, 1],
            "DFA_states_at_cut": len(states), "future_profile_chain_width": len(chains),
            "future_chain_product_at_cut": prod(len(chain) + 1 for chain in chains),
            "singleton_distinct_count": singleton_count,
            "mask_distinct_count": mask_count,
            "max_singleton_compiler_width": max(widths),
            "max_mask_compiler_width": max(mask_widths)}


def audit():
    return {
        "family": "connected C4 selectors with fixed median records",
        "claim_scope": "exponential deterministic residual width; linear NFA/UFA width and rank over every field",
        "geometry": geometry_audit(),
        "literal_word_enumerations": [exact_word_audit(m, singleton)
            for singleton, last in ((True, 8), (False, 5)) for m in range(1, last + 1)],
        "future_projection_compiler": [compiler_audit(m) for m in (1, 2, 3, 4, 6, 8, 10, 12)],
        "NFA_and_rank_certificates": [rank_and_fooling_certificate(m) for m in (1, 2, 8, 32, 96)],
        "general_formulas": {
            "vertices": "6m+2", "B_models": "m+1", "long_expiries": "2m",
            "deterministic_cut_width_lower_bound": "2^m",
            "NFA_and_UFA_cut_width": "m+1", "connection_rank_over_every_field": "m+1",
            "singleton_projected_words": "(m+2)2^(m-1)",
            "nonempty_mask_projected_words": "(2m+3)3^(m-1)",
            "singleton_B_extension_multiplicity": "(m+1)2^m",
            "mask_B_extension_multiplicity": "(m+1)3^m",
        },
    }


if __name__ == "__main__":
    result = audit()
    path = Path(__file__).with_name("median_subset_obstruction45_results.json")
    path.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
