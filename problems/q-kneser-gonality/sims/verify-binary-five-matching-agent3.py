#!/usr/bin/env python3
"""Exhaustive exact certificate for the binary k=5 no-sharp-matching theorem.
Only Python standard library. Run: python3 verify-binary-five-matching-agent3.py
"""
from collections import Counter
from itertools import permutations, product


def mul_theta(x):
    # Polynomial basis of F_8 with theta^3 = theta + 1.
    return (x << 1) ^ (11 if x & 4 else 0)


def dot(x, y):
    return (x & y).bit_count() & 1


def linear_map(columns):
    result = [0]
    for c in columns:
        result += [x ^ c for x in result]
    return tuple(result)


def main():
    perms = list(permutations(range(1, 8)))
    # Normalized complete mappings: sigma and x -> x+sigma(x) bijective.
    orthos = [(0,) + p for p in perms
              if len({i ^ v for i, v in enumerate((0,) + p)}) == 8]
    assert len(orthos) == 48
    assert all(p[i ^ j] == (p[i] ^ p[j]) for p in orthos
               for i in range(8) for j in range(8))

    matrices = [linear_map(cols) for cols in product(range(1, 8), repeat=3)
                if len(set(linear_map(cols))) == 8]
    assert len(matrices) == 168

    # N(a) is the unique nonzero coordinate vector orthogonal to a and theta*a.
    N = [0]
    for a in range(1, 8):
        normals = [z for z in range(1, 8) if not dot(z, a)
                   and not dot(z, mul_theta(a))]
        assert len(normals) == 1
        N.append(normals[0])
    assert sorted(N) == list(range(8))

    # For a prescribed map y -> l(y) between the seven nonzero vectors,
    # decide whether an invertible delta satisfies l(y).delta(y)=0 everywhere.
    admissible = set()
    count_deltas = Counter()
    for sig in perms:
        count = sum(all(not dot(M[y], ell) for y, ell in enumerate(sig, 1))
                    for M in matrices)
        if count:
            admissible.add(sig)
            count_deltas[count] += 1
    assert count_deltas == {3: 1344}

    # Label bijection pi fixing 0, after translation in the second code.
    # At every i the seven distinct j give y=N(pi(i)+pi(j)), ell=N(i+j).
    good_hist = Counter()
    for perm in perms:
        pi = (0,) + perm
        good = 0
        for i in range(8):
            sig = [0] * 7
            for j in range(8):
                if i != j:
                    y = N[pi[i] ^ pi[j]]
                    sig[y - 1] = N[i ^ j]
            assert sorted(sig) == list(range(1, 8))
            good += tuple(sig) in admissible
        good_hist[good] += 1
    assert sum(good_hist.values()) == 5040
    assert good_hist[8] == 0
    print('normalized complete mappings:', len(orthos), '(all linear)')
    print('invertible 3x3 matrices:', len(matrices))
    print('admissible point permutations:', len(admissible))
    print('number of admissible labels i -> number of pi:', sorted(good_hist.items()))
    print('PASS: no labeling is admissible at every i.')


if __name__ == '__main__':
    main()
