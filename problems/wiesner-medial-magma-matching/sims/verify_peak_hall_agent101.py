"""Exact local checks for the peak receiver Hall theorem.

Uses only Python's standard library. This is not a full AA-table search.
"""

import itertools
import json


def matching_size(sets):
    """Independent exact subset DP; process each colour at most once."""
    reachable = {0}
    for rows in sets:
        after = set(reachable)
        for used in reachable:
            for row in rows:
                bit = 1 << row
                if not used & bit:
                    after.add(used | bit)
        reachable = after
    return max(used.bit_count() for used in reachable)


def forest_components(n, edges):
    parent = list(range(n))

    def root(x):
        while parent[x] != x:
            x = parent[x]
        return x

    for a, b in edges:
        ra, rb = root(a), root(b)
        if ra == rb:
            return None
        parent[ra] = rb
    components = {}
    for x in range(n):
        components.setdefault(root(x), []).append(x)
    return list(components.values())


def main():
    scalar_cases = 0
    equality_cases = 0
    for mask in range(1, 1 << 11):
        ranks = [r for r in range(11) if mask >> r & 1]
        t = len(ranks)
        gap = sum(ranks) - t * (t - 1) // 2
        assert gap >= 0
        # All candidate loops are absent: only a rank-zero loop has a
        # strictly negative diagonal cost.
        failed_cost = gap + int(0 in ranks)
        assert failed_cost >= 1
        expected_equality = ranks == list(range(t)) or ranks == [1]
        assert (failed_cost == 1) == expected_equality
        equality_cases += failed_cost == 1
        # Any zero reserved cost must have an initial rank segment and
        # must select the rank-zero loop. Other loop choices are irrelevant
        # to this reserved cost, because their omitted penalties are zero.
        for root_loop_selected in (False, True):
            cost = gap + int(0 in ranks and not root_loop_selected)
            assert (cost == 0) == (
                ranks == list(range(t)) and root_loop_selected
            )
        scalar_cases += 1

    forest_count = 0
    marked_forest_cases = 0
    maximum_defect = 0
    for n in range(1, 6):
        possible_edges = list(itertools.combinations(range(n), 2))
        for edge_mask in range(1 << len(possible_edges)):
            edges = [edge for j, edge in enumerate(possible_edges)
                     if edge_mask >> j & 1]
            components = forest_components(n, edges)
            if components is None:
                continue
            forest_count += 1
            for marks in itertools.product(range(3), repeat=n):
                colour_sets = [tuple(edge) for edge in edges]
                colour_sets += [(x,) for x in range(n) for _ in range(marks[x])]
                exact_defect = len(colour_sets) - matching_size(colour_sets)
                component_defect = sum(
                    max(sum(marks[x] for x in component) - 1, 0)
                    for component in components
                )
                assert exact_defect == component_defect
                maximum_defect = max(maximum_defect, exact_defect)
                marked_forest_cases += 1

    # Each endpoint has only one singleton mark, yet a tied split colour
    # connecting them creates a Hall deficit invisible to same-row counts.
    tied_path = [(0,), (1,), (0, 1)]
    assert len(tied_path) - matching_size(tied_path) == 1
    direct_singleton_pressure = sum(
        max(sum(s == (x,) for s in tied_path) - 1, 0) for x in range(2)
    )
    assert direct_singleton_pressure == 0

    # A two-edge tree has the same phenomenon with its marks farther apart.
    longer_path = [(0,), (2,), (0, 1), (1, 2)]
    assert len(longer_path) - matching_size(longer_path) == 1

    print(json.dumps({
        "status": "PASS",
        "rank_subsets": scalar_cases,
        "failed_unit_cost_equality_subsets": equality_cases,
        "unmarked_forests": forest_count,
        "marked_forest_cases": marked_forest_cases,
        "maximum_tested_hall_defect": maximum_defect,
        "tied_path_hall_defect": 1,
        "tied_path_same_row_singleton_pressure": direct_singleton_pressure,
        "scope": "exact peak-layer arithmetic and forest matching formula; no full table exclusion"
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
