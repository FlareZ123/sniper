#!/usr/bin/env python3
"""Independent direct PGL2 orbit census for the characteristic-two companion.

Supports F2 and F4 (F4 = F2[x]/(x^2+x+1)). This uses direct orbit marking,
not stabilizer weights. For a tuple, the trace-profile key is the zero marker
when all pairings vanish; otherwise it is all pairings plus the determinants.
Only the Python standard library is required.
"""
from collections import Counter
from itertools import product


def field_ops(q):
    def add(a, b):
        return a ^ b

    if q == 2:
        def mul(a, b):
            return a & b

        def inv(a):
            assert a == 1
            return 1
    elif q == 4:
        def mul(a, b):
            out = 0
            x, y = a, b
            while y:
                if y & 1:
                    out ^= x
                y >>= 1
                x <<= 1
                if x & 4:
                    x ^= 0b111
            return out & 3

        def inv(a):
            assert a
            return mul(a, a)  # a^2 = a^{-1} in F4^*
    else:
        raise ValueError("This exact checker supports q=2 and q=4 only.")
    return add, mul, inv


def census(q, m, expected_orbits, expected_profiles):
    add, mul, inv = field_ops(q)
    vector_count = q ** 3
    tuple_count = vector_count ** m

    def matmul(x, y):
        a, b, c, d = x
        e, f, g, h = y
        return (
            add(mul(a, e), mul(b, g)),
            add(mul(a, f), mul(b, h)),
            add(mul(c, e), mul(d, g)),
            add(mul(c, f), mul(d, h)),
        )

    def inverse(x):
        a, b, c, d = x
        determinant = add(mul(a, d), mul(b, c))
        assert determinant
        unit = inv(determinant)
        return (
            mul(d, unit), mul(b, unit),
            mul(c, unit), mul(a, unit),
        )

    def encode(v):
        a, b, c = v
        return a * q * q + b * q + c

    def decode(code):
        return code // (q * q), (code // q) % q, code % q

    def matrix(v):
        a, b, c = v
        return a, b, c, a

    # Scalar-normalized representatives of PGL2(Fq).
    group = []
    for g in product(range(q), repeat=4):
        if not any(g) or next(x for x in g if x) != 1:
            continue
        a, b, c, d = g
        if add(mul(a, d), mul(b, c)):
            group.append(g)
    assert len(group) == q * (q * q - 1)
    assert len(set(group)) == len(group)

    # Exact adjoint action lookup tables on sl2(Fq).
    actions = []
    for g in group:
        gi = inverse(g)
        table = []
        for code in range(vector_count):
            image = matmul(matmul(g, matrix(decode(code))), gi)
            a, b, c, d = image
            assert a == d
            table.append(encode((a, b, c)))
        assert len(set(table)) == vector_count
        actions.append(table)

    def decode_tuple(key):
        values = []
        for _ in range(m):
            values.append(key % vector_count)
            key //= vector_count
        return tuple(reversed(values))

    def tuple_key(codes):
        key = 0
        for code in codes:
            key = key * vector_count + code
        return key

    def profile(codes):
        vectors = [decode(code) for code in codes]
        pairings = tuple(
            add(mul(vectors[i][1], vectors[j][2]),
                mul(vectors[i][2], vectors[j][1]))
            for i in range(m) for j in range(i + 1, m)
        )
        # B=0 iff every nonempty-word trace is zero. Determinants are
        # visible in the trace profile only on the nonzero-B stratum.
        if not any(pairings):
            return ("zero",)
        determinants = tuple(
            add(mul(v[0], v[0]), mul(v[1], v[2])) for v in vectors
        )
        return ("nonzero", pairings, determinants)

    seen = bytearray(tuple_count)
    fibers = Counter()
    orbit_sizes = Counter()
    zero_representatives = []

    for key in range(tuple_count):
        if seen[key]:
            continue
        codes = decode_tuple(key)
        orbit = {
            tuple_key(tuple(action[codes[i]] for i in range(m)))
            for action in actions
        }
        target_profile = profile(codes)
        assert 0 < len(orbit) <= len(group)
        for member in orbit:
            assert not seen[member]
            assert profile(decode_tuple(member)) == target_profile
            seen[member] = 1
        fibers[target_profile] += 1
        orbit_sizes[len(orbit)] += 1
        if target_profile == ("zero",):
            zero_representatives.append(key)

    assert all(seen)
    projective_count = (q ** m - 1) // (q - 1)
    zero_fiber_size = q ** m * (1 + projective_count)
    assert sum(fibers.values()) == expected_orbits
    assert len(fibers) == expected_profiles
    assert fibers[("zero",)] == zero_fiber_size
    assert Counter(fibers.values()) == Counter({
        1: expected_profiles - 1,
        zero_fiber_size: 1,
    })
    assert sum(size * count for size, count in orbit_sizes.items()) == tuple_count

    # Canonical representatives lambda*I + t*N, where t=0 or is
    # normalized projectively; N=E12. Check the entire predicted zero fiber.
    lambdas = list(product(range(q), repeat=m))
    projective_vectors = [
        t for t in product(range(q), repeat=m)
        if any(t) and next(x for x in t if x) == 1
    ]
    representatives = []
    for lam in lambdas:
        representatives.append(tuple(
            encode((lam[i], 0, 0)) for i in range(m)
        ))
        for t in projective_vectors:
            representatives.append(tuple(
                encode((lam[i], t[i], 0)) for i in range(m)
            ))

    canonical = {
        min(tuple_key(tuple(action[codes[i]] for i in range(m)))
            for action in actions)
        for codes in representatives
    }
    assert len(representatives) == zero_fiber_size
    assert len(canonical) == zero_fiber_size
    assert canonical == set(zero_representatives)

    print(
        f"F{q}, m={m}: tuples={tuple_count}, orbits={sum(fibers.values())}, "
        f"profiles={len(fibers)}, zero-fiber={zero_fiber_size}, "
        f"fiber histogram={sorted(Counter(fibers.values()).items())}, "
        f"orbit-size histogram={sorted(orbit_sizes.items())}, "
        f"zero representatives={len(canonical)}"
    )


if __name__ == "__main__":
    for q, m, orbits, profiles in (
        (2, 1, 4, 1),
        (2, 2, 20, 5),
        (2, 3, 120, 57),
        (2, 4, 816, 561),
        (4, 1, 8, 1),
        (4, 2, 144, 49),
        (4, 3, 5440, 4033),
    ):
        census(q, m, orbits, profiles)
