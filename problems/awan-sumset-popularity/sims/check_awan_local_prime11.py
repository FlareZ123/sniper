#!/usr/bin/env python3
"""Exact finite-field regression for the new p=11 local restriction."""
from itertools import product

P = 11

def A(n: int) -> int:
    return (n * n + 5 * n + 5) % P

image = {A(n) for n in range(P)}
square_image = {x * x % P for x in image}
allowed_square_pairs = {
    (x, y) for x, y in product(square_image, repeat=2)
    if (x + y) % P == 2
}
allowed_A_pairs = {
    (x, y) for x, y in product(image, repeat=2)
    if (x * x + y * y) % P == 2
}
assert image == {0, 1, 5, 7, 8, 10}, image
assert square_image == {0, 1, 3, 5, 9}, square_image
assert allowed_square_pairs == {(1, 1)}, allowed_square_pairs
assert allowed_A_pairs == {(1, 1), (1, 10), (10, 1), (10, 10)}, allowed_A_pairs

# Check arbitrary integer lifts, not only the 11 canonical residues.
limit = 11 * 50 + 11
for a in range(limit):
    for b in range(limit):
        if (A(a) ** 2 + A(b) ** 2) % P == 2:
            assert A(a) in {1, 10} and A(b) in {1, 10}

print({
    "prime": P,
    "A_image": sorted(image),
    "square_image": sorted(square_image),
    "admissible_square_pairs_for_sum_2": sorted(allowed_square_pairs),
    "admissible_A_pairs_for_square_sum_2": sorted(allowed_A_pairs),
    "integer_lifts_checked": limit * limit,
})
