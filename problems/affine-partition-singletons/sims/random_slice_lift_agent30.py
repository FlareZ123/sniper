"""Exact F3 diagnostic for the arbitrary one-step singleton-preserving lift.
No external packages; this is a finite illustration, not the general proof.
"""
from collections import Counter
from itertools import product

q = 3
F = range(q)


def add(a, b):
    return tuple((x+y) % q for x, y in zip(a, b))


def mul(t, a):
    return tuple(t*x % q for x in a)


def sub(a, b):
    return add(a, mul(-1, b))


def span(basis, d):
    out = {(0,)*d}
    for v in basis:
        out = {add(x, mul(t, v)) for x in out for t in F}
    return frozenset(out)


def line(a, v):
    return frozenset(add(a, mul(t, v)) for t in F)


def direction(L):
    a = min(L)
    return frozenset(sub(x, a) for x in L)


def vec(L):
    return min(direction(L) - {(0,)*len(min(L))})


def M2(z):  # alpha^2 = -1
    return (-z[1] % q, z[0])


def M3(z):  # alpha^3 = alpha + 1
    a, b, c = z
    return (c, (a+c) % q, b)


def T(t, z, M):
    return add(z, mul(t, M(z)))


def translate(L, a):
    return frozenset(add(x, a) for x in L)


def base_partition():
    E = list(product(F, repeat=2))
    u = (1, 0)
    a1 = line((0, 0), u)
    a2 = line((0, 0), add(u, M2(u)))
    A = a1 | a2
    blocks = [frozenset((t,)+T(t, z, M2) for t in F)
              for z in E if z not in A]
    for t in F:
        restored = a1 if t == 0 else a2
        blocks.append(frozenset((t,)+T(t, z, M2) for z in restored))
        blocks += [frozenset({(t,)+T(t, z, M2)}) for z in A-restored]
    return blocks


def standard_spread():
    return [frozenset((t,)+T(t, z, M2) for t in F)
            for z in product(F, repeat=2)]


J0 = line((0, 0, 0), (1, 0, 0))


def matvec(columns, x):
    result = (0, 0, 0)
    for a, v in zip(x, columns):
        result = add(result, mul(a, v))
    return result


def stabilizer():
    V = list(product(F, repeat=3))
    for lam in (1, 2):
        e = (lam, 0, 0)
        for b in V:
            if b in J0:
                continue
            W = span([e, b], 3)
            for c in V:
                if c in W:
                    continue
                for s in F:
                    yield (e, b, c), (s, 0, 0)


def conjugate(spread, g):
    columns, a = g
    return [frozenset(add(a, matvec(columns, x)) for x in L)
            for L in spread]


def coordinate_map(J):
    a = min(J)
    w = vec(J)
    V = list(product(F, repeat=3))
    u = next(x for x in V if x not in direction(J))
    W = span([w, u], 3)
    v = next(x for x in V if x not in W)
    return (w, u, v), a


def proper_flats(d):
    V = set(product(F, repeat=d))
    subspaces = {frozenset({(0,)*d})}
    for rank in range(1, d):
        subspaces = {frozenset(add(x, mul(t, v)) for x in W for t in F)
                     for W in subspaces for v in V-W}
        for W in subspaces:
            unseen = set(V)
            while unseen:
                a = min(unseen)
                S = translate(W, a)
                unseen -= S
                yield S


def verify_partition(blocks, d):
    V = set(product(F, repeat=d))
    union = set()
    for L in blocks:
        assert len(L) in (1, q)
        if len(L) == q:
            assert L == line(min(L), vec(L))
        assert union.isdisjoint(L)
        union.update(L)
    assert union == V
    assert any(len(L) == 1 for L in blocks)
    blockset = set(blocks)
    total = 0
    for S in proper_flats(d):
        total += 1
        if S not in blockset:
            assert any(S & B and not B <= S for B in blocks), S
    return total


def run():
    base = base_partition()
    assert len(base) == 13
    assert sum(len(L) == 1 for L in base) == 6
    base_flats = verify_partition(base, 3)
    spread = standard_spread()
    assert len(spread) == 9 and J0 in spread
    assert len({direction(L) for L in spread}) == 9
    # Count the entire stabilizer and every skew-line inclusion exactly.
    G = list(stabilizer())
    hit = Counter()
    for g in G:
        S = conjugate(spread, g)
        assert J0 in S
        hit.update(L for L in S if L != J0)
    all_skew = {S for S in proper_flats(3) if len(S) == q
                and S.isdisjoint(J0) and direction(S) != direction(J0)}
    assert len(G) == 2592 and len(all_skew) == 72
    assert set(hit) == all_skew and set(hit.values()) == {288}
    # Lift the exact base.  Fix slice 1, use only slice 2 to avoid
    # every candidate transverse plane determined by a base block line.
    L = next(B for B in base if len(B) == q)
    J = {t: frozenset(T(t, z, M3) for z in L) for t in F}
    maps = {t: coordinate_map(J[t]) for t in (1, 2)}
    S1 = conjugate(spread, maps[1])
    S1 = [B for B in S1 if B != J[1]]
    by_dir = {direction(B): B for B in S1}
    forbidden = set()
    for B0 in base:
        if B0 == L or len(B0) != q:
            continue
        B1 = by_dir.get(direction(B0))
        if B1 is not None:
            a = min(B0)
            b = sub(min(B1), a)
            forbidden.add(translate(B0, mul(2, b)))
    assert len(forbidden) <= 6
    for index, g in enumerate(G):
        S2 = conjugate(conjugate(spread, g), maps[2])
        S2 = [B for B in S2 if B != J[2]]
        if forbidden.isdisjoint(S2):
            break
    else:
        raise AssertionError('no conjugate avoiding candidates')
    blocks = [frozenset((t,)+T(t, z, M3) for t in F) for z in L]
    blocks += [frozenset((0,)+z for z in B) for B in base if B != L]
    for t, S in ((1, S1), (2, S2)):
        blocks += [frozenset((t,)+z for z in B) for B in S]
    assert sum(len(B) == 1 for B in blocks) == 6
    assert sum(len(B) == q for B in blocks) == 25
    lift_flats = verify_partition(blocks, 4)
    print(f'PASS: stabilizer={len(G)}, skew lines={len(all_skew)}, hit multiplicity={next(iter(hit.values()))}; '
          f'base proper positive-dimensional flats={base_flats}, lift flats={lift_flats}, '
          f'forbidden candidates={len(forbidden)}, conjugate index={index}, 25 lines + 6 holes')


if __name__ == '__main__':
    run()
