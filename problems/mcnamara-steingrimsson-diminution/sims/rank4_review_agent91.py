#!/usr/bin/env python3
"""Independent audit of the rank-four RCO construction and its rigidity premise."""
from argparse import ArgumentParser
from itertools import combinations

from rank4_rco30 import (
    above_coatoms, bad_bottoms, children, interval_below, local_order,
    pats, proper_connected, rco, sep, verify,
)


def standardize(values):
    ranks = {value: i + 1 for i, value in enumerate(sorted(values))}
    return tuple(ranks[value] for value in values)


def embeddings(pattern, permutation):
    return [
        positions
        for positions in combinations(range(len(permutation)), len(pattern))
        if standardize([permutation[i] for i in positions]) == pattern
    ]


def explicit_r2_checks(bottom, top, order):
    """Check R2 directly from its quantifiers, not via the set-inclusion shortcut."""
    earlier_elements = set()
    checks = 0
    for later in order:
        common = interval_below(bottom, later) & earlier_elements
        for x in common:
            witnesses = above_coatoms(x, later) & earlier_elements
            if not witnesses:
                raise AssertionError(
                    f"R2 failure: bottom={bottom}, top={top}, "
                    f"later={later}, common_lower={x}, order={order}"
                )
            checks += 1
        earlier_elements.update(interval_below(bottom, later))
    return checks


def safe_full_child_rigidity(bottom, top):
    """In a safe interval, a large root child is used wholly in every embedding or none."""
    _, root_children = children(top)
    spans = []
    offset = 0
    for child in root_children:
        spans.append((offset, offset + len(child)))
        offset += len(child)

    occurrences = embeddings(bottom, top)
    if not occurrences:
        raise AssertionError(f"missing embedding: {bottom} <= {top}")

    for child_index, child in enumerate(root_children):
        if len(child) < 3:
            continue
        lo, hi = spans[child_index]
        uses_whole_child = [
            all(lo <= position < hi for position in occurrence)
            for occurrence in occurrences
        ]
        if any(uses_whole_child) and not all(uses_whole_child):
            raise AssertionError(
                "safe-interval rigidity failure: "
                f"bottom={bottom}, top={top}, child={child}, "
                f"embeddings={occurrences}, full-use={uses_whole_child}"
            )
    return len(occurrences)


def diagnostic_unsafe_example():
    # 231 embeds as the whole first child and as a proper pattern of the second.
    bottom = (2, 3, 1)
    top = (2, 3, 1, 5, 6, 7, 4)       # 231 (+) 2341
    duplicated = (2, 3, 1, 5, 6, 4)  # 231 (+) 231

    occurrences = embeddings(bottom, top)
    assert (0, 1, 2) in occurrences
    assert (4, 5, 6) in occurrences
    assert duplicated in pats(top)
    assert bottom in pats(duplicated)
    assert not proper_connected(bottom, duplicated)
    assert bottom in bad_bottoms(top)
    return len(occurrences)


def main(maxn):
    # Existing exact R1/R2 and overlap-localization regression.
    verify(maxn)

    safe_intervals = 0
    explicit_r2 = 0
    embeddings_checked = 0
    for n in range(1, maxn + 1):
        for top in sep(n):
            unsafe_bottoms = bad_bottoms(top)
            for bottom in pats(top):
                if len(top) - len(bottom) != 4 or bottom in unsafe_bottoms:
                    continue
                order = local_order(bottom, top)
                if order is None:
                    order = rco(bottom, top)
                if order is None:
                    raise AssertionError(
                        f"no RCO for safe rank-four interval [{bottom}, {top}]"
                    )
                explicit_r2 += explicit_r2_checks(bottom, top, order)
                embeddings_checked += safe_full_child_rigidity(bottom, top)
                safe_intervals += 1

    diagnostic_embeddings = diagnostic_unsafe_example()
    print(
        "PASS: "
        f"maxn={maxn}; safe rank-four intervals={safe_intervals}; "
        f"explicit R2 obligations={explicit_r2}; "
        f"embeddings checked={embeddings_checked}; "
        f"unsafe duplicate-block diagnostic embeddings={diagnostic_embeddings}"
    )


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--maxn", type=int, default=7)
    main(parser.parse_args().maxn)
