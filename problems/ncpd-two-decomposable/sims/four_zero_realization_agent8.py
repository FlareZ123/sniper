#!/usr/bin/env python3
"""Concrete four-zero star obstruction and positive signed-box certificate.
Only Python standard library. See realization-and-buffer-agent8.md.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations


def subsets(x):
    y = x
    while True:
        yield y
        if not y:
            break
        y = (y - 1) & x


def profiles(k):
    n = 1 << k
    sub = [tuple(subsets(i)) for i in range(n)]
    ds, cones = [], []
    for mask in range(1, 1 << n, 2):
        if any(mask >> i & 1 and any(not (mask >> j & 1) for j in sub[i])
               for i in range(n)):
            continue
        ds.append(mask)
        if any(all(not (mask >> j & 1) or mask >> (j | 1 << i) & 1
                   for j in range(n)) for i in range(k)):
            cones.append(mask)
    return ds, cones


def closure(gens):
    states = list(dict.fromkeys([0] + gens))
    seen = set(states)
    i = 1
    while i < len(states):
        x = states[i]
        for y in states[1:i]:
            z = x & y
            if z == 0:
                w = x | y
            elif z == x or z == y:
                w = x ^ y
            else:
                continue
            if w not in seen:
                seen.add(w)
                states.append(w)
        i += 1
    # Exhaustive closure, independently check every final pair.
    for x, y in combinations(states, 2):
        z = x & y
        if z == 0:
            assert x | y in seen
        if z == x or z == y:
            assert x ^ y in seen
    return seen


class Complex:
    def __init__(self):
        self.faces = set()
        self.mu = defaultdict(int)
        self.n = 4
        self.blocks = Counter()

    def add(self, faces):
        for x in set(faces) - self.faces:
            self.faces.add(x)
            for y in subsets(x):
                self.mu[y] += (-1) ** (x.bit_count() - y.bit_count())

    def fresh(self, n):
        out = [1 << i for i in range(self.n, self.n + n)]
        self.n += n
        return out

    def boundary(self, base, n):
        assert base in self.faces
        full = base | sum(self.fresh(n))
        self.add(y for y in subsets(full) if y != full)
        self.blocks['boundary'+str(n)] += 1

    def graph(self, vertices, edges):
        return {0, *vertices, *(u | v for u, v in edges)}

    def graph_plus(self):
        vv = self.fresh(4)
        return self.graph(vv, [e for e in combinations(vv, 2) if e != tuple(vv[:2])])

    def anchor_minus(self, i):
        v, w, z = self.fresh(3)
        self.add(self.graph([i, v, w, z], [(i, v), (v, w), (w, z), (z, v)]))
        self.blocks['anchor_minus'] += 1

    def anchor_plus(self, i):
        j = self.fresh(1)[0]
        self.add(y | z for y in self.graph_plus() for z in (0, i, j))
        self.blocks['anchor_plus'] += 1

    def independent_mu(self):
        out = defaultdict(int)
        for x in self.faces:
            for y in subsets(x):
                assert y in self.faces
                out[y] += (-1) ** (x.bit_count() - y.bit_count())
        assert dict(out) == dict(self.mu)
        return out


def main():
    A = 15
    ds, cones = profiles(4)
    assert len(ds) == 167 and len(cones) == 53
    I = Complex()
    I.add(subsets(A))
    witnesses = {}
    for p in cones:
        w = I.fresh(1)[0]
        I.add(w | j for j in range(16) if p >> j & 1)
        center = next(i for i in range(4) if all(
            not (p >> j & 1) or p >> (j | 1 << i) & 1 for j in range(16)))
        witnesses[p] = w | 1 << center
    original = set(I.faces)
    old_mask = (1 << I.n) - 1
    # Three odd-sized-boundary blocks per anchor face provide >=9 each
    # relative parity in every exact anchor signature. This is optional
    # for the obstruction; it ensures the full NCPD target is positive.
    for j in range(16):
        for _ in range(3):
            I.boundary(j, 3)
    for x in sorted(original, key=lambda x: (-x.bit_count(), x)):
        if x and x not in (1, 2, 4, 8) and I.mu[x] == 0:
            I.boundary(x, 2)
    for i in (1, 2, 4, 8):
        while I.mu[i] > 0:
            I.anchor_minus(i)
        while I.mu[i] < 0:
            I.anchor_plus(i)
        assert I.mu[i] == 0
    # Choose cancelling bottom. Both tuning operations have no new zero.
    while I.mu[0] > 0:
        I.add([0, I.fresh(1)[0]])
        I.blocks['bottom_minus'] += 1
    while I.mu[0] < 0:
        I.add(I.graph_plus())
        I.blocks['bottom_plus'] += 1
    mu = I.independent_mu()
    assert {x for x in I.faces if mu[x] == 0} == {0, 1, 2, 4, 8}
    assert {x for x in I.faces if x & old_mask == x} == original
    # Every old marked conical profile is preserved, and all actual
    # profiles on the zero-containing region are conical.
    def profile(x):
        return sum(1 << j for j in range(16) if x | j in I.faces)
    for p, w in witnesses.items():
        assert w in I.faces and w & A and profile(w) == p
    actual = {profile(x) for x in I.faces if x & A}
    assert actual == set(cones)
    cols = [sum(1 << j for j, p in enumerate(cones) if p >> k & 1)
            for k in range(1, 16)]
    reach = closure(cols)
    assert len(reach) == 150 and (1 << len(cones)) - 1 not in reach
    # Exact signed-quotient schedule. Sign is relative to the anchor
    # class minimum; this makes all anchor-union principal generators
    # positive unit downset vectors. Reconfiguration theorem realizes
    # every guarded numerical addition/subtraction as a legal tree.
    E, O = [0]*16, [0]*16
    for x in I.faces:
        (O if (x & ~A).bit_count() & 1 else E)[x & A] += 1
    t = [e-o for e,o in zip(E,O)]
    events = []
    for y in range(16):
        m = mu[y]
        assert m == sum((-1)**(z.bit_count()-y.bit_count()) * t[z]
                        for z in range(16) if z & y == y)
        for k in range(1, abs(m)+1):
            events.append((Fraction(2*k-1, 2*abs(m)), y, 1 if m>0 else -1))
    events.sort()
    x = [0]*16
    for _, y, sign in events:
        for j in subsets(y):
            x[j] += sign
            assert -O[j] <= x[j] <= E[j]
    assert x == t
    print('original faces', len(original), 'final faces',len(I.faces),'ground',I.n)
    print('blocks',dict(sorted(I.blocks.items())))
    print('zero faces',sorted(x for x in I.faces if mu[x]==0),'all other mu nonzero')
    print('profiles',len(actual),'star states',len(reach),'target absent')
    print('min parity capacities',min(E),min(O),'signed moves',len(events),'PASS')
    print('E',E,'O',O,'t',t,'mu anchors',[mu[y] for y in range(16)])

if __name__ == '__main__':
    main()
