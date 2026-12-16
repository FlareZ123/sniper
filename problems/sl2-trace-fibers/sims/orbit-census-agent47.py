#!/usr/bin/env python3
"""Direct PGL2(F5)-orbit census for the P2750 trace-profile problem.

This is an exact orbit-marking computation, not a stabilizer-weighted count.
Matrices in sl2 are encoded by (a,b,c) for [[a,b],[c,-a]], and each
projective GL2 element is normalized by its first nonzero matrix entry.
Only Python's standard library is required.
"""
from collections import Counter
from itertools import product

Q = 5
VEC_COUNT = Q ** 3
TUPLE_COUNT = VEC_COUNT ** 3


def matmul(x, y):
    a, b, c, d = x
    e, f, g, h = y
    return (
        (a * e + b * g) % Q,
        (a * f + b * h) % Q,
        (c * e + d * g) % Q,
        (c * f + d * h) % Q,
    )


def inverse(x):
    a, b, c, d = x
    determinant = (a * d - b * c) % Q
    assert determinant
    unit = pow(determinant, -1, Q)
    return (
        d * unit % Q,
        -b * unit % Q,
        -c * unit % Q,
        a * unit % Q,
    )


def encode(vector):
    a, b, c = vector
    return a * Q * Q + b * Q + c


def decode(code):
    return code // (Q * Q), (code // Q) % Q, code % Q


def matrix(vector):
    a, b, c = vector
    return a, b, c, (-a) % Q


def make_projective_group():
    # One representative of each scalar class in GL2(F5).
    group = []
    for g in product(range(Q), repeat=4):
        if not any(g) or next(x for x in g if x) != 1:
            continue
        a, b, c, d = g
        if (a * d - b * c) % Q:
            group.append(g)
    assert len(group) == Q * (Q * Q - 1) == 120
    assert len(set(group)) == len(group)
    return group


def make_actions(group):
    actions = []
    for g in group:
        gi = inverse(g)
        table = []
        for code in range(VEC_COUNT):
            image = matmul(matmul(g, matrix(decode(code))), gi)
            a, b, c, d = image
            assert (a + d) % Q == 0
            table.append(encode((a, b, c)))
        assert len(set(table)) == VEC_COUNT
        actions.append(table)
    return actions


def gram(x, y):
    return (2 * x[0] * y[0] + x[1] * y[2] + x[2] * y[1]) % Q


def profile(codes):
    x, y, z = (decode(code) for code in codes)
    pair_traces = (
        gram(x, x), gram(y, y), gram(z, z),
        gram(x, y), gram(x, z), gram(y, z),
    )
    # tr(XYZ) is the alternating volume form with tr(H E12 E21)=1.
    triple_trace = (
        x[0] * (y[1] * z[2] - y[2] * z[1])
        - x[1] * (y[0] * z[2] - y[2] * z[0])
        + x[2] * (y[0] * z[1] - y[1] * z[0])
    ) % Q
    return pair_traces + (triple_trace,)


def decode_tuple(key):
    return key // (Q ** 6), (key // (Q ** 3)) % VEC_COUNT, key % VEC_COUNT


def tuple_key(codes):
    return (codes[0] * Q ** 3 + codes[1]) * Q ** 3 + codes[2]


def main():
    group = make_projective_group()
    actions = make_actions(group)
    seen = bytearray(TUPLE_COUNT)
    profile_orbits = Counter()
    orbit_size_histogram = Counter()
    zero_profile_representatives = []

    for key in range(TUPLE_COUNT):
        if seen[key]:
            continue
        codes = decode_tuple(key)
        orbit = {
            tuple_key((action[codes[0]], action[codes[1]], action[codes[2]]))
            for action in actions
        }
        assert 0 < len(orbit) <= len(group)
        target_profile = profile(codes)
        for member in orbit:
            assert not seen[member]
            # This also checks the trace-coordinate implementation on every tuple.
            assert profile(decode_tuple(member)) == target_profile
            seen[member] = 1
        profile_orbits[target_profile] += 1
        orbit_size_histogram[len(orbit)] += 1
        if target_profile == (0,) * 7:
            zero_profile_representatives.append(key)

    assert all(seen)
    fiber_histogram = Counter(profile_orbits.values())
    assert len(profile_orbits) == 15_625
    assert sum(profile_orbits.values()) == 16_400
    assert fiber_histogram == Counter({1: 15_562, 13: 62, 32: 1})
    assert orbit_size_histogram == Counter({
        1: 1, 20: 62, 24: 31, 30: 62, 120: 16_244
    })
    assert profile_orbits[(0,) * 7] == 32
    assert max(profile_orbits.values()) == 32
    assert sum(value == 32 for value in profile_orbits.values()) == 1

    # The theorem's maximum-fiber representatives: zero and a*N for each
    # projective a in F5^3, with first nonzero coordinate normalized to 1.
    projective_vectors = [
        a for a in product(range(Q), repeat=3)
        if any(a) and next(x for x in a if x) == 1
    ]
    assert len(projective_vectors) == 31
    theorem_representatives = [(0, 0, 0)]
    theorem_representatives.extend(
        tuple(encode((0, scalar, 0)) for scalar in a)
        for a in projective_vectors
    )
    canonical_representatives = {
        min(tuple_key((action[codes[0]], action[codes[1]], action[codes[2]]))
            for action in actions)
        for codes in theorem_representatives
    }
    assert len(canonical_representatives) == 32
    assert canonical_representatives == set(zero_profile_representatives)

    assert sum(size * count for size, count in orbit_size_histogram.items()) == TUPLE_COUNT
    print(f"PGL2(F5) order: {len(group)}")
    print(f"tuples: {TUPLE_COUNT}; orbits: 16400; profiles: 15625")
    print(f"fiber histogram: {sorted(fiber_histogram.items())}")
    print(f"orbit-size histogram: {sorted(orbit_size_histogram.items())}")
    print("unique maximum profile: (0,0,0,0,0,0,0), fiber size 32")
    print("all 32 canonical representatives match the complete zero-profile orbit set")


if __name__ == "__main__":
    main()
