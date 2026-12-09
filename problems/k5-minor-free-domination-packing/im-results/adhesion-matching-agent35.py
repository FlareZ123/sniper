#!/usr/bin/env python3
"""Independent exact test of the abstract packing-one adhesion lemma.
R[i] are boundary neighbors; C[i] are boundary vertices at distance <=2.
All T vertices are pairwise at distance <=2. No graph realizability is assumed.
"""
from itertools import product
from random import Random


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def matching(C, s, omit=-1):
    mt = [-1] * len(C)
    ms = [-1] * s
    def augment(i, seen):
        for j in bits(C[i]):
            if j in seen:
                continue
            seen.add(j)
            if ms[j] == -1 or augment(ms[j], seen):
                mt[i] = j
                ms[j] = i
                return True
        return False
    for i in range(len(C)):
        if i != omit:
            augment(i, set())
    return mt, ms


def certificate(R, C, s):
    t = len(R)
    zeros = [i for i in range(t) if not R[i]]
    if not zeros:
        return 0, (1 << s) - 1, []
    mt, ms = matching(C, s)
    A = {i for i in range(t) if mt[i] == -1}
    todo = list(A)
    B = 0
    while todo:
        i = todo.pop()
        for j in bits(C[i] & ~B):
            B |= 1 << j
            assert ms[j] != -1
            if ms[j] not in A:
                A.add(ms[j])
                todo.append(ms[j])
    exposed = [i for i in zeros if i in A]
    if exposed:
        x = exposed[0]
        _, new_ms = matching(C, s, omit=x)
        assert sum(i != -1 for i in new_ms) == sum(i != -1 for i in ms)
        groups = []
        remaining = set(range(t))
        for j in bits(C[x]):
            i = new_ms[j]
            assert i in remaining
            remaining.remove(i)
            groups.append((i, t + j))
        rest = sorted(remaining)
        groups += [tuple(rest[k:k+2]) for k in range(0, len(rest), 2)]
        return x, 0, groups
    x = zeros[0]
    groups = [(i, t + mt[i]) for i in range(t) if i not in A]
    used = {j for _, j in groups}
    groups += [(t+j,) for j in range(s) if not (B >> j & 1) and t+j not in used]
    return x, B, groups


def check(R, C, s):
    t = len(R)
    x, D, groups = certificate(R, C, s)
    assert R[x] & ~D == 0
    covered = {i for i in range(t) if R[i] & D}
    covered |= {t+j for j in bits(D)}
    for group in groups:
        assert len(group) in (1, 2)
        if len(group) == 2:
            i, j = group
            assert i < t and (j < t or (C[i] >> (j-t) & 1))
        covered.update(group)
    need = set(range(t)) | {t+j for j in bits(C[x])}
    assert need <= covered
    cost = D.bit_count() + len(groups)
    assert cost <= max(s, (t+s+1)//2)
    return cost


def main():
    total = 0
    for s in range(4):
        opts = [(r, c) for r in range(1 << s) for c in range(1 << s) if not r & ~c]
        for t in range(1, 7-s):
            count = 0
            worst = 0
            for rc in product(opts, repeat=t):
                R, C = zip(*rc)
                worst = max(worst, check(R, C, s))
                count += 1
            total += count
            print(f't={t} s={s}: {count} cases, maximum certificate cost {worst}')
    rng = Random(351206)
    for _ in range(20000):
        t, s = rng.randrange(1, 21), rng.randrange(21)
        C = [rng.getrandbits(s) for _ in range(t)]
        R = [c & rng.getrandbits(s) for c in C]
        check(R, C, s)
    print(f'PASS: {total} exhaustive cases and 20000 larger random cases')


if __name__ == '__main__':
    main()
