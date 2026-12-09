#!/usr/bin/env python3
"""Finite-state W6 gluing check over all 24 irreducible C17 presentations.

This compresses each C17 singleton to (red block, blue block, red parity,
blue parity). For either exceptional W6 boundary, the extension question is
then a finite table on triples of 36 types and 183 even assignments.
"""
from itertools import combinations_with_replacement, product

from w6_singleton_gluing_agent95 import (
    BLUE_BOUNDARIES,
    EVEN_ASSIGNMENTS,
    compositions_eeo,
    five_class_partitions,
)

from w6_c17_inputs import decode_forward, presentations, relabel, load_presentations


def alternating_parities(ps):
    return (
        bool(ps)
        and len(ps) % 2 == 1
        and ps[0] == ps[-1]
        and all(ps[i] != ps[i + 1] for i in range(len(ps) - 1))
    )


def allowed_masks(singleton_type, blue_w):
    red_block, blue_block, red_parity, blue_parity = singleton_type
    red_sequence = [(i, i % 2) for i in range(6)]
    red_sequence.insert(2 * (red_block + 1), (6, red_parity))
    blue_sequence = [(w, i % 2) for i, w in enumerate(blue_w)]
    blue_sequence.insert(2 * (blue_block + 1), (6, blue_parity))

    result = set()
    for mask in range(1 << 6):
        if mask.bit_count() % 2:
            continue
        red_bits = [
            parity for label, parity in red_sequence
            if label == 6 or (mask >> label & 1)
        ]
        blue_bits = [
            parity for label, parity in blue_sequence
            if label == 6 or (mask >> label & 1)
        ]
        if alternating_parities(red_bits) and alternating_parities(blue_bits):
            result.add(mask)
    return result


def make_type_table(blue_w):
    types = list(product(range(3), range(3), range(2), range(2)))
    allowed = {t: allowed_masks(t, blue_w) for t in types}
    table = {}
    for triple in combinations_with_replacement(types, 3):
        table[triple] = any(
            all(masks[i] in allowed[triple[i]] for i in range(3))
            for masks in EVEN_ASSIGNMENTS
        )
    return table


def singleton_type(label, blue, red_blocks, blue_blocks):
    red_position = label
    blue_position = blue.index(label)
    red_block = (
        0 if red_position < red_blocks[0]
        else 1 if red_position < red_blocks[0] + red_blocks[1]
        else 2
    )
    blue_block = (
        0 if blue_position < blue_blocks[0]
        else 1 if blue_position < blue_blocks[0] + blue_blocks[1]
        else 2
    )
    return (
        red_block,
        blue_block,
        red_position % 2,
        blue_position % 2,
    )


def main():
    rows = load_presentations()

    compositions = compositions_eeo()
    assert len(compositions) == 45
    tables = [make_type_table(boundary) for boundary in BLUE_BOUNDARIES]

    total = 0
    for presentation_index, blue in enumerate(rows):
        partitions = five_class_partitions(blue)
        assert partitions, f"no three-singleton partition: {presentation_index}"
        for boundary_index, table in enumerate(tables):
            failures = []
            seen_types = set()
            for red_blocks in compositions:
                for blue_blocks in compositions:
                    found = False
                    for singletons, _ in partitions:
                        triple = tuple(sorted(
                            singleton_type(u, blue, red_blocks, blue_blocks)
                            for u in singletons
                        ))
                        seen_types.add(triple)
                        if table[triple]:
                            found = True
                            break
                    total += 1
                    if not found:
                        failures.append((red_blocks, blue_blocks))
            print(
                f"presentation={presentation_index} boundary={boundary_index} "
                f"partitions={len(partitions)} type_triples={len(seen_types)} "
                f"tested=2025 failures={len(failures)}"
            )
            if failures:
                print("first failure:", failures[0])
                raise SystemExit(1)
    assert total == 24 * 2 * 2025
    print(f"PASS: {total} lifts checked")
    

if __name__ == "__main__":
    main()
