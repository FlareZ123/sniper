"""Exact degree-two common-neighbor reservoir, A20. Offsets in Z/4."""
from itertools import product, combinations_with_replacement


def repair(a, U, V, eligible):
    """Return row bits and flipped row; baseline row low 0, hubs low 1."""
    n = len(a)
    assert (sum(a) + U + V) % 2 == 1
    for i in eligible:
        even = [j for j in range(n) if j != i and a[j] % 2 == 0]
        odd = [j for j in range(n) if j != i and a[j] % 2 == 1]
        for z in range(2):
            w = z ^ (1 ^ (a[i] % 2))
            h = (a[i] + z + w + 2) % 4
            for X in range(min(len(even), 3) + 1):
                for Y in range(min(len(odd), 3) + 1):
                    if (U + z + X + Y) % 4 != h:
                        continue
                    if (V + w + X + len(odd) - Y) % 4 != h:
                        continue
                    bits = [None] * n
                    bits[i] = (z, w)
                    for group, count, p in ((even, X, 0), (odd, Y, 1)):
                        for k, j in enumerate(group):
                            q = int(k < count)
                            bits[j] = (q, q ^ p)
                    return i, bits
    return None


def valid(a, U, V, eligible, result):
    if result is None:
        return False
    i, bits = result
    u = (U + sum(z for z, _ in bits)) % 4
    v = (V + sum(w for _, w in bits)) % 4
    r = [(x + z + w) % 4 for x, (z, w) in zip(a, bits)]
    return (i in eligible and u % 2 == v % 2 == 1
            and all(x % 2 == (j == i) and x != u and x != v
                    for j, x in enumerate(r)))


def literal(a, U, V, eligible):
    """Independent row-bit enumeration, no count compression."""
    for bits in product(tuple(product(range(2), repeat=2)), repeat=len(a)):
        u = (U + sum(z for z, _ in bits)) % 4
        v = (V + sum(w for _, w in bits)) % 4
        if u % 2 != 1 or v % 2 != 1:
            continue
        r = [(x + z + w) % 4 for x, (z, w) in zip(a, bits)]
        f = [j for j, x in enumerate(r) if x % 2]
        if len(f) == 1 and f[0] in eligible and all(x != u and x != v for x in r):
            return True
    return False


def main():
    for n, m in ((3, 3), (4, 4), (5, 2)):
        good = bad = 0
        for x in combinations_with_replacement(range(4), m):
            for y in combinations_with_replacement(range(4), n-m):
                a = x + y
                for U, V in product(range(4), repeat=2):
                    if (sum(a) + U + V) % 2 != 1:
                        continue
                    result = repair(a, U, V, range(m))
                    yes = valid(a, U, V, range(m), result)
                    assert yes == literal(a, U, V, range(m))
                    good += yes
                    bad += not yes
        print(n, m, good, bad)
    assert repair((0, 1, 1, 1), 0, 0, range(4)) is None
    for k in range(1, 101):
        assert repair((1,) + (0,)*(k-1), 0, 2, (0,)) is None
    print('PASS exact literal profile comparisons and fixed-center obstructions')


if __name__ == '__main__':
    main()
