#!/usr/bin/env python3
"""Exact combinatorial validation of a fan-balanced C(19,4) pair.

This verifies that the two encoded 105-face sets are valid triangulations
under the cyclic nonintertwining characterization, are disjoint, and have
combined vertex-incidence maximum 34. It does not compute flip distance.
"""
from itertools import combinations
import json

N = 19
K = 105
DIGITS = "0123456789abcdefghi"
A = """03d 03e 03f 04d 05d 06b 06c 06d 07a 07b 08a 08b 13d 13e 13f 13h 13i 14d 15a 15b 15c 15d 16a 16b 16c 16d 17a 17b 18a 1fh 1fi 1gi 24a 24b 24c 24d 25a 25b 25c 25d 26a 279 27a 28a 2fh 35a 369 36a 379 37a 3di 3ei 3fh 3fi 469 46a 479 4di 4eh 4ei 4fh 4fi 579 5di 5eg 5eh 5ei 5fh 6bi 6ch 6ci 6dg 6dh 6di 6eg 6eh 6ei 7bi 7cf 7cg 7ch 7ci 7df 7dg 7dh 7eg 8ah 8ai 8bh 8bi 8ce 8cf 8cg 8ch 8ci 8df 9bg 9bh 9ce 9cf 9cg 9ch ace acf acg"""
B = """024 025 026 06h 07h 08h 09f 09g 09h 0ae 0af 0ag 0ah 0bd 0be 0bf 0bg 0ce 0cf 0cg 16h 16i 17g 17h 18g 18h 19f 19g 19h 1ae 1af 1bd 1be 24i 25h 25i 26g 26h 26i 27g 27h 28g 29e 29f 29g 2ae 2af 2bd 2be 35h 35i 36g 36h 37g 38e 38f 38g 39e 39f 39g 3ad 3ae 3bd 3be 46g 46h 47f 47g 48b 48c 48d 48e 48f 48g 49b 49c 49d 49e 4ac 4ad 4ae 4bd 57b 57c 57d 57e 57f 57g 58b 58c 58d 58e 58f 59b 68b 69b 79b agi bgi cei cfi cgi dfh dfi dgi"""

def decode(encoded):
    out = set()
    for token in encoded.split():
        face = tuple(DIGITS.index(ch) for ch in token)
        assert len(face) == 3 and tuple(sorted(face)) == face
        out.add(face)
    return out

def separated(face):
    a, b, c = face
    return min(b - a, c - b, N + a - c) >= 2

def intertwines(a, b):
    return (
        a[0] < b[0] < a[1] < b[1] < a[2] < b[2]
        or b[0] < a[0] < b[1] < a[1] < b[2] < a[2]
    )

left, right = decode(A), decode(B)
assert len(left) == len(right) == K
for triangulation in (left, right):
    assert all(separated(face) for face in triangulation)
    assert all(not intertwines(x, y) for x, y in combinations(triangulation, 2))
assert left.isdisjoint(right)
incidence = [sum(v in face for face in left | right) for v in range(N)]
assert sum(incidence) == 6 * K == 630
assert max(incidence) == 34
assert 2 * K - max(incidence) == 176
print(json.dumps({
    "triangulations": 2,
    "faces_per_triangulation": K,
    "shared_faces": 0,
    "combined_incidence": incidence,
    "incidence_sum": sum(incidence),
    "maximum_incidence": max(incidence),
    "best_fan_route_length": 2 * K - max(incidence),
    "flip_distance": "unknown",
}, sort_keys=True))
