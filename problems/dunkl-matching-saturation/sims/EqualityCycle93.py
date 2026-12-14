#!/usr/bin/env python3
"""Finite Garnir certificates for the equality-case six-cycle lemma.

Only exact bit masks and the integral 3-term matching identity are used.
Run with Python >= 3.10, no dependencies. The checked implications are
sufficient for the analytic proof; failure to close is never a rank claim.
"""
from collections import deque
from itertools import combinations, combinations_with_replacement


def matchings(v):
    if not v:
        yield ()
        return
    a, *rest = v
    for b in rest:
        for m in matchings([x for x in rest if x != b]):
            yield ((a, b),) + m


class Garnir:
    def __init__(self, n):
        self.edges = {e: 1 << i for i, e in enumerate(combinations(range(n), 2))}
        self.ms = list(matchings(list(range(n))))
        self.masks = [self.mask(m) for m in self.ms]
        idx = {m: i for i, m in enumerate(self.masks)}
        self.rel = [[] for _ in self.ms]
        for i, m in enumerate(self.ms):
            for (a, b), (c, d) in combinations(m, 2):
                rest = self.masks[i] ^ self.mask(((a, b), (c, d)))
                j = idx[rest | self.mask(((a, c), (b, d))) ]
                k = idx[rest | self.mask(((a, d), (b, c))) ]
                self.rel[i].append((j, k))
        self.canon = []
        for i in range(6):
            m = ((i, (i+1)%6), ((i+2)%6, (i+4)%6), ((i+5)%6, (i+3)%6))
            m += tuple((j, j+1) for j in range(6, n, 2))
            self.canon.append(idx[self.mask(m)])

    def mask(self, edges):
        result = 0
        for a, b in edges:
            result |= self.edges[tuple(sorted((a, b)))]
        return result

    def eliminates(self, forbidden):
        """True only if an explicit sequence of Garnir steps eliminates a target."""
        known = [not (m & forbidden) for m in self.masks]
        todo = deque(i for i, v in enumerate(known) if v)
        while todo:
            i = todo.popleft()
            for j, k in self.rel[i]:
                if known[j] and not known[k]:
                    known[k] = True
                    todo.append(k)
                if known[k] and not known[j]:
                    known[j] = True
                    todo.append(j)
        return any(known[i] for i in self.canon)

    def core(self, profiles):
        h = self.mask((i, (i+1)%6) for i in range(6))
        for j, p in enumerate(profiles):
            h |= self.mask((i, 6+2*j+k) for k, m in enumerate(p)
                           for i in range(6) if (m >> i) & 1)
        return h


def main():
    g8 = Garnir(8)
    g10 = Garnir(10)
    assert len(g8.ms) == 105 and len(g10.ms) == 945
    admissible = []
    survivors = []
    for a, b in combinations_with_replacement(range(64), 2):
        if a.bit_count() + b.bit_count() != 4:
            continue
        s = [(a>>i&1)+(b>>i&1) for i in range(6)]
        if any(s[i]+s[(i+1)%6] < 1 for i in range(6)):
            continue
        admissible.append((a,b))
        if not g8.eliminates(g8.core([(a,b)])):
            survivors.append((a,b))
    mixed = [(0,27), (0,45), (0,54)]
    pure = [(5,17),(5,20),(5,40),(10,17),(10,34),
            (10,40),(17,20),(20,34),(34,40)]
    assert len(admissible) == 84
    assert survivors == mixed+pure
    print('single-pair profiles: 84 admissible; 12 survivors')
    cross = [(6+i,8+j) for i in range(2) for j in range(2)]
    missing = {5:4,17:2,20:0,10:5,34:3,40:1}
    # A mixed pair's four-neighbor endpoint must meet every differently
    # profiled outside pair. Test the maximal H omitting those two edges.
    count = 0
    for p in mixed:
        for q in survivors:
            if p == q:
                continue
            h = g10.core([p,q]) | g10.mask(cross[:2])
            assert g10.eliminates(h), (p,q)
            count += 1
    print('mixed-pair exclusions:', count)
    # For pure profiles, each pair of endpoints with adjacent missing core
    # labels must be joined in H. Test maximal H missing that one edge.
    count = 0
    for p, q in combinations_with_replacement(pure, 2):
        h = g10.core([p,q])
        for i, (a,b) in enumerate(cross):
            x,y = p[i//2], q[i%2]
            if (missing[x]-missing[y]) % 6 not in (1,5):
                continue
            assert g10.eliminates(h | g10.mask(e for e in cross if e != (a,b))), (p,q,a,b)
            count += 1
    print('pure-pair required edges:', count)
    # Among opposite-parity masks only the distance-three missing labels
    # can survive inside a matched pair; this is also part of the list.
    for p in pure:
        x,y = map(missing.__getitem__,p)
        assert (x-y)%2 == 0 or (x-y)%6 == 3
    print('PASS: equality-cycle local certificate')


if __name__ == '__main__':
    main()
