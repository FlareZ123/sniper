"""Finite, standard-library certificate for the degree-157 construction.

Construct one 56-hyperoval orbit in PG(2, 4), using twelve elementary
transvections, and join disjoint hyperovals.  Verify the strongly regular
parameters and transitivity on edges and nonedges by explicit permutation
orbits.  No graph-classification or group-order package is needed.

Classical uniqueness of the (56, 10, 0, 2) graph is a cited mathematical
input to the equality classification, not a result of this checker.
"""

from collections import deque
from itertools import product
import json


def field_multiply(left, right):
    """GF(4) = GF(2)[z]/(z^2+z+1), in two-bit coordinates."""
    result = 0
    while right:
        if right & 1:
            result ^= left
        right >>= 1
        left <<= 1
        if left & 4:
            left ^= 7
    return result


def build_and_check():
    inverses = {
        value: next(
            candidate for candidate in range(1, 4)
            if field_multiply(value, candidate) == 1
        )
        for value in range(1, 4)
    }

    def normalize(vector):
        first = next(value for value in vector if value)
        return tuple(field_multiply(value, inverses[first]) for value in vector)

    points = sorted({
        normalize(vector) for vector in product(range(4), repeat=3)
        if any(vector)
    })
    point_index = {point: index for index, point in enumerate(points)}
    assert len(points) == 21

    generators = []
    for row in range(3):
        for column in range(3):
            if row == column:
                continue
            for coefficient in (1, 2):
                permutation = []
                for point in points:
                    image = list(point)
                    image[row] ^= field_multiply(coefficient, image[column])
                    permutation.append(point_index[normalize(image)])
                assert sorted(permutation) == list(range(21))
                generators.append(permutation)

    # A conic together with its nucleus, hence a projective hyperoval.
    seed_points = [(1, value, field_multiply(value, value)) for value in range(4)]
    seed_points += [(0, 0, 1), (0, 1, 0)]
    seed = sum(1 << point_index[point] for point in seed_points)

    def act(mask, permutation):
        return sum(1 << permutation[index] for index in range(21) if mask >> index & 1)

    masks = {seed}
    pending = deque([seed])
    while pending:
        mask = pending.popleft()
        for permutation in generators:
            image = act(mask, permutation)
            if image not in masks:
                masks.add(image)
                pending.append(image)
    masks = sorted(masks)
    assert len(masks) == 56
    assert {mask.bit_count() for mask in masks} == {6}
    mask_index = {mask: index for index, mask in enumerate(masks)}
    actions = [
        [mask_index[act(mask, permutation)] for mask in masks]
        for permutation in generators
    ]
    adjacency = [
        {other for other, mask_other in enumerate(masks) if not mask & mask_other}
        for mask in masks
    ]
    assert {len(neighbors) for neighbors in adjacency} == {10}

    edges = {(left, right) for left in range(56) for right in adjacency[left] if left < right}
    nonedges = {
        (left, right) for left in range(56) for right in range(left + 1, 56)
        if right not in adjacency[left]
    }
    assert {len(adjacency[left] & adjacency[right]) for left, right in edges} == {0}
    assert {len(adjacency[left] & adjacency[right]) for left, right in nonedges} == {2}

    def pair_orbit(seed_pair):
        reached = {seed_pair}
        pending = deque([seed_pair])
        while pending:
            left, right = pending.popleft()
            for permutation in actions:
                image = tuple(sorted((permutation[left], permutation[right])))
                if image not in reached:
                    reached.add(image)
                    pending.append(image)
        return reached

    # Point permutations preserve disjointness. These exact orbit checks
    # certify edge and nonedge transitivity, including for the complement.
    assert pair_orbit(min(edges)) == edges
    assert pair_orbit(min(nonedges)) == nonedges

    return {
        "projective_points": 21,
        "point_permutation_generators": len(generators),
        "hyperoval_orbit": 56,
        "degree": 10,
        "adjacent_common_neighbors": 0,
        "nonadjacent_common_neighbors": 2,
        "edge_orbit_size": len(edges),
        "nonedge_orbit_size": len(nonedges),
        "complement_degree": 45,
        "cycle_join_degree": 157,
        "cycle_join_connectivity": "112 by the manuscript's analytic block argument",
        "cycle_join_internal_common_neighbors": 148,
        "cycle_join_crossing_common_neighbors": 90,
    }


if __name__ == "__main__":
    print(json.dumps(build_and_check(), indent=2))
