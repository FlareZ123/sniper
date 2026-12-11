"""Exhaustive GL(3,2), GL(4,2) subset orbit and embedding census."""
from collections import Counter
from math import prod


def rank(xs, d):
    b = [0]*d
    for x in xs:
        while x:
            i = x.bit_length()-1
            if b[i]:
                x ^= b[i]
            else:
                b[i] = x
                break
    return sum(bool(x) for x in b)


def v2(x):
    assert x > 0
    return (x & -x).bit_length()-1


def masks(d):
    return 1 << ((1 << d)-1)


def vecs(s):
    return [i+1 for i in range(s.bit_length()) if s >> i & 1]


def allbases(d):
    def rec(b, s):
        if len(b) == d:
            yield b
        else:
            for x in range(1, 1 << d):
                if x not in s:
                    yield from rec(b+[x], s | {x^y for y in s})
    return rec([], {0})


def permutation(b):
    p = [0]
    for x in b:
        p += [x^y for y in p]
    return p


def census(d):
    N = masks(d)
    order = prod((1 << d)-(1 << i) for i in range(d))
    # Elementary transvections generate GL_d(F2) by elimination.
    pm = []
    for i in range(d):
        for j in range(d):
            if i == j:
                continue
            p = [x ^ ((1 << i) if x >> j & 1 else 0)
                 for x in range(1, 1 << d)]
            m = [0]*N
            for s in range(1, N):
                b = s & -s
                m[s] = m[s^b] | (1 << (p[b.bit_length()-1]-1))
            pm.append(m)
    orb = [-1]*N
    reps, sizes, ranks, aut = [], [], [], []
    for s in range(N):
        if orb[s] >= 0:
            continue
        i = len(reps)
        reps.append(s)
        q = [s]
        orb[s] = i
        for t in q:
            for p in pm:
                u = p[t]
                if orb[u] < 0:
                    orb[u] = i
                    q.append(u)
                else:
                    assert orb[u] == i
        assert order % len(q) == 0
        sizes.append(len(q))
        ranks.append(rank(vecs(s), d))
        aut.append(order//len(q))
    assert sum(sizes) == N and min(orb) >= 0
    # Independent direct orbit/stabilizer check by all ordered bases.
    perms = [permutation(b) for b in allbases(d)]
    assert len(perms) == order
    for i, s in enumerate(reps):
        images = Counter(sum(1 << (p[x]-1) for x in vecs(s)) for p in perms)
        assert len(images) == sizes[i] and images[s] == aut[i]
        assert all(orb[t] == i and count == aut[i] for t,count in images.items())
    mins = {}
    for i, s in enumerate(reps):
        if ranks[i] != d:
            continue
        counts = Counter()
        t = s
        while True:
            if ranks[orb[t]] == d:
                counts[orb[t]] += 1
            if t == 0:
                break
            t = (t-1)&s
        mins[s] = min(v2(aut[j]*c) for j,c in counts.items())
    return reps, sizes, ranks, aut, mins


if __name__ == '__main__':
    r3,sz3,k3,a3,m3 = census(3)
    assert all(v >= 1 for v in m3.values())
    assert {a for a,k in zip(a3,k3) if k == 3} == {6,8,24,168}
    r4,sz4,k4,a4,m4 = census(4)
    assert len(r4) == 46 and len(m4) == 36
    assert min(m4.values()) == 2
    assert {s for s,v in m4.items() if v == 2} == {0x8f,0x1ad,0x3bf,0xbdf}
    assert sum(v >= 3 for v in m4.values()) == 32
    print('GL3 full rank stabilizers:', sorted({a for a,k in zip(a3,k3) if k == 3}))
    print('GL4 rank4 supports (hex mask, minimum v2 embedding count):')
    print(' '.join(f'{s:x}:{v}' for s,v in m4.items()))
    print('PASS: all subset masks and independent ordered-basis checks')
