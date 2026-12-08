#!/usr/bin/env python3
"""Finite W6-to-singleton gluing experiment for the n=23 (1,5,17) profile.

This is an exploratory checker, not a proof for all 17-prism presentations.
It reproduces the first irreducible 17-prism sample and all 45x45 parity-
compatible insertion compositions for each of the two exceptional W6
boundaries found by Profile23Boundary99.cpp.
"""
from itertools import combinations, product

N17 = 17
W = tuple(range(17, 23))
C = tuple(range(17))
SAMPLE_BLUE = (0, 2, 4, 6, 8, 10, 12, 14, 16, 1, 3, 5, 7, 9, 11, 13, 15)
BLUE_BOUNDARIES = (
    (0, 3, 1, 4, 2, 5),
    (0, 2, 4, 1, 3, 5),
)


def odd_gap(order, subset):
    """True iff every cyclic gap between consecutive selected positions is odd."""
    positions = [i for i, label in enumerate(order) if label in subset]
    if not positions:
        return False
    n = len(order)
    # The sole cyclic gap of a singleton is n, not zero.
    gaps = [b - a for a, b in zip(positions, positions[1:] + [positions[0] + n])]
    return all(gap % 2 == 1 for gap in gaps)


class ParityDSU:
    def __init__(self, n):
        self.parent = list(range(n))
        self.size = [1] * n
        self.parity = [0] * n

    def find(self, x):
        if self.parent[x] == x:
            return x, 0
        root, p = self.find(self.parent[x])
        self.parity[x] ^= p
        self.parent[x] = root
        return root, self.parity[x]

    def join(self, x, y, value):
        rx, px = self.find(x)
        ry, py = self.find(y)
        if rx == ry:
            return (px ^ py) == value
        if self.size[rx] > self.size[ry]:
            rx, ry = ry, rx
        self.parent[rx] = ry
        self.parity[rx] = px ^ py ^ value
        self.size[ry] += self.size[rx]
        return True


def split_two(red, blue, remaining):
    """Find a two-class odd-gap partition of remaining, or return None.

    This is the parity-DSU criterion used by the existing n=17 catalogue
    refinement. It avoids enumerating all 2^(|remaining|) partitions.
    """
    if not remaining or len(remaining) % 2:
        return None
    n = len(red)
    constraints = {v: [] for v in remaining}
    for order in (red, blue):
        positions = [i for i, v in enumerate(order) if v in remaining]
        k = len(positions)
        gaps = [
            (positions[(i + 1) % k] - positions[i]) % n
            for i in range(k)
        ]
        phases = {i % 2 for i, gap in enumerate(gaps) if gap % 2 == 0}
        if len(phases) != 1:
            return None
        phase = next(iter(phases))
        for i in range(phase, k, 2):
            x = order[positions[i]]
            y = order[positions[(i + 1) % k]]
            required_xor = 1 - gaps[i] % 2
            constraints[x].append((y, required_xor))
            constraints[y].append((x, required_xor))

    dsu = ParityDSU(n)
    for x in remaining:
        for y, value in constraints[x]:
            if not dsu.join(x, y, value):
                return None
    bits = {}
    for x in remaining:
        root, parity = dsu.find(x)
        bits[x] = parity
    first = {x for x in remaining if bits[x] == 0}
    second = set(remaining) - first
    if not all(odd_gap(order, part)
               for order in (red, blue) for part in (first, second)):
        return None
    return first, second


def five_class_partitions(blue):
    """All (three singleton labels, two larger classes) partitions of C17."""
    red = tuple(range(N17))
    vertices = set(red)
    result = []
    for singletons in combinations(red, 3):
        split = split_two(red, blue, vertices - set(singletons))
        if split:
            result.append((singletons, split))
    return result


def compositions_eeo(total=N17):
    """Three nonnegative block sizes with parity even, even, odd."""
    return [
        (a, b, total - a - b)
        for a in range(total + 1)
        for b in range(total - a + 1)
        if a % 2 == 0 and b % 2 == 0 and (total - a - b) % 2 == 1
    ]


def even_assignments():
    """Assignments of six W labels to three singleton classes, all sizes even."""
    result = []
    for assignment in product(range(3), repeat=6):
        masks = [0, 0, 0]
        for label, colour in enumerate(assignment):
            masks[colour] |= 1 << label
        if all(mask.bit_count() % 2 == 0 for mask in masks):
            result.append(tuple(masks))
    assert len(result) == 183
    return result


EVEN_ASSIGNMENTS = even_assignments()


def build_orders(blue_c, red_blocks, blue_blocks, blue_w):
    """Build the full 23-cycles from C17 orders and the W6 boundary."""
    red = []
    cursor = 0
    red_pairs = ((17, 18), (19, 20), (21, 22))
    for i, pair in enumerate(red_pairs):
        red.extend(pair)
        red.extend(blue_c[cursor:cursor + red_blocks[i]]
                   if False else C[cursor:cursor + red_blocks[i]])
        cursor += red_blocks[i]
    assert cursor == 17 and len(red) == 23

    blue = []
    cursor = 0
    for i in range(3):
        blue.extend((17 + blue_w[2 * i], 17 + blue_w[2 * i + 1]))
        blue.extend(blue_c[cursor:cursor + blue_blocks[i]])
        cursor += blue_blocks[i]
    assert cursor == 17 and len(blue) == 23
    return tuple(red), tuple(blue)


def extend_partition(red, blue, partitions):
    """Try to absorb W6 into the three singleton classes of a C17 partition."""
    for singletons, (large_a, large_b) in partitions:
        if not (odd_gap(red, large_a) and odd_gap(blue, large_a)
                and odd_gap(red, large_b) and odd_gap(blue, large_b)):
            continue
        allowed = []
        for singleton in singletons:
            good_masks = set()
            for masks in EVEN_ASSIGNMENTS:
                # A mask is tested below as one of the three disjoint groups.
                pass
            for mask in range(1 << 6):
                if mask.bit_count() % 2:
                    continue
                group = {17 + i for i in range(6) if mask >> i & 1}
                if (odd_gap(red, {singleton} | group)
                        and odd_gap(blue, {singleton} | group)):
                    good_masks.add(mask)
            allowed.append(good_masks)

        for masks in EVEN_ASSIGNMENTS:
            if all(masks[i] in allowed[i] for i in range(3)):
                classes = [
                    {singletons[i]} |
                    {17 + j for j in range(6) if masks[i] >> j & 1}
                    for i in range(3)
                ] + [set(large_a), set(large_b)]
                assert len(classes) == 5
                assert set().union(*classes) == set(range(23))
                assert sum(map(len, classes)) == 23
                assert all(odd_gap(order, cls)
                           for order in (red, blue) for cls in classes)
                return (singletons, masks, classes)
    return None


def main():
    red_c = tuple(range(N17))
    assert len(five_class_partitions(SAMPLE_BLUE)) == 47
    compositions = compositions_eeo()
    assert len(compositions) == 45

    total = 0
    for boundary_index, blue_w in enumerate(BLUE_BOUNDARIES):
        successes = 0
        for red_blocks in compositions:
            for blue_blocks in compositions:
                red, blue = build_orders(
                    SAMPLE_BLUE, red_blocks, blue_blocks, blue_w
                )
                partitions = five_class_partitions(SAMPLE_BLUE)
                witness = extend_partition(red, blue, partitions)
                total += 1
                if witness is not None:
                    successes += 1
        print(
            f"boundary {boundary_index}: {successes}/2025 extensions; "
            f"partitions={len(five_class_partitions(SAMPLE_BLUE))}"
        )
        assert successes == 2025
    print(f"total: {total}/4050 extensions")
    assert total == 4050


if __name__ == "__main__":
    main()
