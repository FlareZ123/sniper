#!/usr/bin/env python3
"""Independent exact finite audit of the antipodal-fiber ceiling (A106).

The universal result is analytic; these bounded tests independently exercise
its set identities, defect cover, edge budget, and transverse-layer accounting.
"""
import random


def add(a, b):
    return {x + y for x in a for y in b}


def neg(a):
    return {-x for x in a}


def check_core(a, t):
    assert t != 0 and a
    na = neg(a)
    e = a - na
    u = add(a, a) - add(a, na)
    d = add(a, {0, t}) - add(na, {0, t})
    b = {x for x in d if x in a and x - t in a}
    singles = d - b
    occupied = {x if x in a else x - t for x in singles}
    assert occupied <= e
    assert b <= e and {x - t for x in b} <= e
    cover = add(occupied, e) | {x + y - t for x in b for y in b}
    assert u <= cover | neg(cover), (a, t, u, cover, b, singles)
    assert len(u) <= 2 * len(singles) * len(e) + len(b) * (len(b) + 1)
    assert 2 * len(singles) * len(e) + len(b) * (len(b) + 1) <= 2 * len(d) * len(e)
    if b:
        assert len(b) + 1 <= len(e)
    assert len(u) <= len(e) * (len(e) + 1) // 2


def add_vec(a, b):
    return {tuple(x[i] + y[i] for i in range(len(x))) for x in a for y in b}


def neg_vec(a):
    return {tuple(-v for v in x) for x in a}


def check_fibers(a, ps):
    r = len(ps)
    z = set()
    penalties = []
    x = {(v,) + (0,) * r for v in a}
    for i, p in enumerate(ps):
        assert p
        axis = tuple(1 if j == i else 0 for j in range(r))
        x |= {(v,) + axis for v in p}
        x |= {(-v,) + tuple(-q for q in axis) for v in p}
        z |= add(p, neg(p))
        penalties.append(len(add(a, p) ^ add(neg(a), p)))
    c = len(add(a, a) | z) - len(add(a, neg(a)) | z)
    delta = len(add_vec(x, x)) - len(add_vec(x, neg_vec(x)))
    assert delta == c - sum(penalties), (a, ps, delta, c, penalties)
    if delta > 0:
        e = len(a - neg(a))
        r1 = sum(len(p) == 1 for p in ps)
        r2 = sum(len(p) == 2 for p in ps)
        assert e > r2 + 3 * r1, (a, ps, e, r1, r2)
        assert len(x) >= 5 * r + 1, (a, ps, len(x), r)


def main():
    line = list(range(-5, 6))
    core_cases = 0
    for mask in range(1, 1 << len(line)):
        a = {x for i, x in enumerate(line) if mask >> i & 1}
        for t in range(-5, 6):
            if t:
                check_core(a, t)
                core_cases += 1

    small = list(range(-2, 3))
    subsets = [{x for i, x in enumerate(small) if mask >> i & 1}
               for mask in range(1, 1 << len(small))]
    fiber_cases = 0
    for a in subsets:
        for p in subsets:
            check_fibers(a, [p])
            fiber_cases += 1
            for q in subsets:
                check_fibers(a, [p, q])
                fiber_cases += 1

    rng = random.Random(10626)
    for _ in range(2000):
        a = set(rng.sample(range(-12, 13), rng.randint(1, 15)))
        ps = [set(rng.sample(range(-8, 9), rng.randint(1, 5)))
              for _ in range(rng.randint(0, 4))]
        check_fibers(a, ps)
        fiber_cases += 1

    check_fibers({0, 3, 4, -4, 5, -5, 7, -7}, [{0, 4, 8}, {0, 4, 8}])
    fiber_cases += 1
    print(f"PASS: {core_cases} core/step cases; {fiber_cases} mixed-fiber cases")


if __name__ == "__main__":
    main()
