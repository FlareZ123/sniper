#!/usr/bin/env python3
"""Exact F5 two-pencil collision certificate. No external dependencies."""
from itertools import product

P = 5
NZ = range(1, P)
D5 = tuple((1, t) for t in range(P))
D6 = D5 + ((0, 1),)


def add(a, b):
    return tuple((x + y) % P for x, y in zip(a, b))


def vsum(vs, mask):
    out = (0,) * len(vs[0])
    for i, v in enumerate(vs):
        if mask >> i & 1:
            out = add(out, v)
    return out


def zero_free(vs):
    return all(vsum(vs, m) != (0,) * len(vs[0])
               for m in range(1, 1 << len(vs)))


def vectors(ds, cs):
    return [tuple(c * x % P for x in d) for d, c in zip(ds, cs)]


def five_orbit(cs):
    out = set()
    for alpha in NZ:
        for beta in range(P):
            for delta in NZ:
                image = [None] * 5
                for t, c in enumerate(cs):
                    image[(beta + delta * t) * pow(alpha, -1, P) % P] = alpha * c % P
                out.add(tuple(image))
    return out


def six_orbit(cs):
    out = set()
    for a, b, c, d in product(range(P), repeat=4):
        if (a * d - b * c) % P == 0:
            continue
        image = [None] * 6
        for i, (x0, y0) in enumerate(D6):
            x = (a * x0 + b * y0) * cs[i] % P
            y = (c * x0 + d * y0) * cs[i] % P
            j = next(j for j, (u, v) in enumerate(D6) if (x * v - y * u) % P == 0)
            u, v = D6[j]
            image[j] = (x * pow(u, -1, P) % P if u else y * pow(v, -1, P) % P)
        out.add(tuple(image))
    return out


def main():
    valid = set()
    for cs in product(NZ, repeat=5):
        vs = vectors(D5, cs)
        if zero_free(vs):
            valid.add(cs)
            assert {s for s in NZ if any(vsum(vs, m) == (0, s) for m in range(1, 32))} == set(NZ)
    assert len(valid) == 360
    unseen, reps = set(valid), []
    while unseen:
        rep = min(unseen)
        orb = five_orbit(rep)
        assert orb <= valid and orb <= unseen
        unseen -= orb
        reps.append((rep, len(orb)))
    assert not unseen and len(reps) == 6
    assert sorted(n for _, n in reps) == [20, 20, 80, 80, 80, 80]
    print("five-direction: 1024 cases, 360 zero-sum-free, 6 orbits")
    for rep, size in sorted(reps):
        vs = vectors(D5, rep)
        masks = [next(m for m in range(1, 32) if vsum(vs, m) == (0, s)) for s in NZ]
        print("  ", size, rep, masks)

    all6 = set(product(NZ, repeat=6))
    unseen, reps6 = set(all6), []
    while unseen:
        rep = min(unseen)
        orb = six_orbit(rep)
        assert orb <= all6 and orb <= unseen
        unseen -= orb
        reps6.append((rep, len(orb)))
    assert not unseen and len(reps6) == 10
    assert sorted(n for _, n in reps6) == [96, 160] + [480] * 8
    for rep, _ in reps6:
        vs = vectors(D6, rep)
        assert not zero_free(vs)
    print("six-direction: 4096 cases, 10 GL(2,5) orbits")
    for rep, size in sorted(reps6):
        vs = vectors(D6, rep)
        mask = next(m for m in range(1, 64) if vsum(vs, m) == (0, 0))
        print("  ", size, rep, mask)
    print("PASS")


if __name__ == "__main__":
    main()
