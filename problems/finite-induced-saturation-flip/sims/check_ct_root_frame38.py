#!/usr/bin/env python3
"""Exact regression for the C_t root-coordinate-frame mask algebra."""

def masks_for_t(t: int) -> list[int]:
    out: list[int] = []
    for plane in range(2 * t):
        x = 1 << (2 * plane)
        y = 1 << (2 * plane + 1)
        out.extend((x, y, x | y))
    return out


def rank_gf2(vectors: list[int]) -> int:
    basis: dict[int, int] = {}
    for value in vectors:
        x = value
        while x:
            pivot = x.bit_length() - 1
            if pivot in basis:
                x ^= basis[pivot]
            else:
                basis[pivot] = x
                break
    return len(basis)


def check_rank_and_plane_obstruction(t: int) -> None:
    masks = masks_for_t(t)
    dimension = 4 * t
    assert len(masks) == 6 * t and len(set(masks)) == len(masks)
    for omitted, _ in enumerate(masks):
        selected = masks[:omitted] + masks[omitted + 1 :]
        assert len(selected) == 6 * t - 1
        assert rank_gf2(selected) == dimension
        full_planes = sum(
            all(v in selected for v in masks[3 * p : 3 * p + 3])
            for p in range(2 * t)
        )
        assert full_planes == 2 * t - 1


def check_all_row_codes(t: int) -> int:
    masks = masks_for_t(t)
    rows = 1 << (4 * t)
    checked = 0
    for omitted, _ in enumerate(masks):
        selected = masks[:omitted] + masks[omitted + 1 :]
        words = set()
        for row in range(rows):
            word = 0
            for j, mask in enumerate(selected):
                word |= ((row & mask).bit_count() & 1) << j
            words.add(word)
        assert len(words) == rows, (t, omitted, len(words), rows)
        checked += rows
    return checked


def main() -> None:
    for t in range(1, 21):
        check_rank_and_plane_obstruction(t)
    total_rows = sum(check_all_row_codes(t) for t in (1, 2, 3, 4))
    for t in range(2, 101):
        assert 12 * t - 1 < (1 << (4 * t - 1))
    print("CT_ROOT_FRAME_PASS", "rank_parameters=1..20",
          "exhaustive_row_maps=1..4", f"row_omission_checks={total_rows}",
          "degree_gap=2..100")


if __name__ == "__main__":
    main()
