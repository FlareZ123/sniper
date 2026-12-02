#!/usr/bin/env python3
"""Exact radial/apolar Hilbert profiles via symmetric blocks of the dual.

Input: positive block sizes and rank table of a matroid on block labels.
Supports parallel extensions and partition-matroid truncations, or any
block-symmetric dual rank table. The primal must be simple. No floating/modular rank decisions.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb
from collections import defaultdict
import argparse
import json


def rank_uniform(p, q):
    return [min(q, a.bit_count()) for a in range(1 << p)]


def parallel_rank(s, table):
    p = len(s)
    assert len(table) == 1 << p
    return {a: table[sum(1 << i for i,t in enumerate(a) if t)]
            for a in product(*(range(si + 1) for si in s))}


def partition_dual_rank(s, caps, r):
    """Dual of the rank-r truncation of a direct sum of uniform matroids."""
    assert len(s) == len(caps) and all(0 <= c <= si for si,c in zip(s,caps))
    assert 0 <= r <= sum(caps)
    return {a: sum(a) - r + min(r, sum(min(c, si-t) for si,c,t in zip(s,caps,a)))
            for a in product(*(range(si + 1) for si in s))}


def add(a, i, step=1):
    return a[:i] + (a[i] + step,) + a[i+1:]


def validate(s, rank):
    p = len(s)
    assert p and all(type(t) is int and t > 0 for t in s)
    assert len(rank) == __import__('math').prod(si + 1 for si in s)
    assert rank[(0,)*p] == 0
    for a in product(*(range(si + 1) for si in s)):
        missing = [i for i in range(p) if a[i] < s[i]]
        for i in missing:
            ai = add(a, i)
            assert rank[ai] - rank[a] in (0, 1)
            for j in missing:
                if i < j or (i == j and ai[i] < s[i]):
                    aj = add(a, j)
                    assert rank[ai] + rank[aj] >= rank[a] + rank[add(ai, j)]
        if sum(s) - sum(a) <= 2:
            assert rank[a] == rank[s]  # dual simplicity


def cyclic_core(a, rank):
    r = rank[a]
    return tuple(0 if t and rank[add(a,i,-1)] < r else t
                 for i,t in enumerate(a))


class Basis:
    def __init__(self, n):
        self.n = n
        self.rows = {}
        self.chosen = []

    def insert(self, v):
        if len(self.rows) == self.n:
            return
        x = list(map(Q, v))
        for i in range(self.n):
            if not x[i]:
                continue
            if i not in self.rows:
                self.rows[i] = tuple(t / x[i] for t in x[i:])
                self.chosen.append(tuple(v))
                return
            a = x[i]
            for j, b in enumerate(self.rows[i], i):
                if b:
                    x[j] -= a * b

    def __len__(self):
        return len(self.rows)


def mult(s, j):
    z = 1
    for si, ji in zip(s, j):
        z *= comb(si, ji) - (comb(si, ji - 1) if ji else 0)
    return z


def compressed_profiles(s, rank):
    s = tuple(s)
    validate(s, rank)
    p, n = len(s), sum(s)
    r = n - rank[s]
    states = [defaultdict(list) for _ in range(r + 1)]
    pred = {}
    for a in product(*(range(si + 1) for si in s)):
        if cyclic_core(a, rank) != a:
            continue
        k = sum(a) - rank[a]
        for j in product(*(range(min(t, si - t) + 1) for t, si in zip(a, s))):
            states[k][j].append(a)
        if k:
            for i, t in enumerate(a):
                if t:
                    b = list(a)
                    b[i] -= 1
                    b = cyclic_core(tuple(b), rank)
                    assert sum(b) - rank[b] == k - 1
                    pred[a, i] = b

    def calculate(radial):
        jzero = (0,) * p
        old = {jzero: Basis(1)}
        old[jzero].insert([Q(1)])
        profile = [1]
        for k in range(1, r + 1):
            nxt = {}
            loc = {j: {a: i for i, a in enumerate(aa)}
                   for j, aa in states[k - 1].items()}
            for j, aa in states[k].items():
                B = nxt[j] = Basis(len(aa))
                for i, ji in enumerate(j):
                    for l in (ji - 1, ji):
                        if not 0 <= 2*l < s[i]:
                            continue
                        den = s[i] - 2*l
                        for jf in (l, l + 1):
                            if 2*jf > s[i]:
                                continue
                            jp = j[:i] + (jf,) + j[i+1:]
                            if jp not in old or len(B) == len(aa):
                                continue
                            src = loc[jp]
                            matrix = []
                            for a in aa:
                                b = pred.get((a, i))
                                if b not in src:
                                    matrix.append(None)
                                    continue
                                c = Q(a[i] - l, den) if ji == l else Q(1)
                                if jf == l + 1:
                                    c *= Q(l - b[i], den)
                                matrix.append((src[b], c))
                            for v in old[jp].chosen:
                                B.insert([Q(0) if t is None else v[t[0]] * t[1]
                                          for t in matrix])
                                if len(B) == len(aa):
                                    break
                if radial and j in old and len(B) < len(aa):
                    src = loc[j]
                    matrix = [[(src[b], Q(a[i] - j[i], sum(a)))
                               for i in range(p)
                               if (b := pred.get((a, i))) in src]
                              for a in aa]
                    for v in old[j].chosen:
                        B.insert([sum((v[z] * c for z, c in row), Q(0)) for row in matrix])
                        if len(B) == len(aa):
                            break
            profile.append(sum(mult(s, j) * len(B) for j, B in nxt.items()))
            old = nxt
        return profile

    return calculate(False), calculate(True)


def direct_profiles(s, rank):
    """Independent exact enumeration of cyclic sets and full coordinate operators."""
    s = tuple(s)
    validate(s, rank)
    n = sum(s)
    r = n - rank[s]
    labels = [i for i, t in enumerate(s) for _ in range(t)]
    counts = [(0,)*len(s)] * (1 << n)
    for a in range(1,1 << n):
        low = a & -a
        counts[a] = add(counts[a ^ low],labels[low.bit_length()-1])
    rs = [rank[t] for t in counts]


    def core(a):
        x = a
        return x ^ sum(1 << i for i in range(n)
                       if x >> i & 1 and rs[x ^ (1 << i)] < rs[x])

    layers = [[] for _ in range(r + 1)]
    for a in range(1 << n):
        if core(a) == a:
            layers[a.bit_count() - rs[a]].append(a)

    def calculate(radial):
        old = Basis(1)
        old.insert([Q(1)])
        h = [1]
        for k in range(1, r + 1):
            src = {a: i for i, a in enumerate(layers[k - 1])}
            aa = layers[k]
            maps = [[src[core(a ^ (1 << i))] if a >> i & 1 else -1 for a in aa]
                    for i in range(n)]
            nxt = Basis(len(aa))
            for m in maps:
                for v in old.chosen:
                    nxt.insert([Q(0) if z < 0 else v[z] for z in m])
                    if len(nxt) == len(aa):
                        break
                if len(nxt) == len(aa):
                    break
            if radial and len(nxt) < len(aa):
                for v in old.chosen:
                    nxt.insert([sum((v[m[j]] for m in maps if m[j] >= 0), Q(0)) / a.bit_count()
                                for j, a in enumerate(aa)])
                    if len(nxt) == len(aa):
                        break
            h.append(len(nxt))
            old = nxt
        return h

    return calculate(False), calculate(True)


def tests():
    from itertools import combinations_with_replacement
    count = 0
    for p, q in [(2, 1), (3, 2), (4, 2), (4, 3)]:
        for s in combinations_with_replacement(range(1, 5), p):
            if sum(s) > 10 or sum(s) - sum(s[-(q-1):] if q > 1 else ()) < 3:
                continue
            rank = parallel_rank(s, rank_uniform(p, q))
            a = compressed_profiles(s, rank)
            b = direct_profiles(s, rank)
            assert a == b, (s, rank, a, b)
            count += 1
    # Loop block and disconnected duals, including splitting a parallel class.
    extra = [((3, 2, 2, 2), [min(2, (a & 7).bit_count()) for a in range(16)]),
             ((3, 4), [a.bit_count() for a in range(4)]),
             ((3, 3, 1, 2), [(a & 3 != 0) + (a & 12 != 0) for a in range(16)])]
    for s, table in extra:
        rank = parallel_rank(s, table)
        a, b = compressed_profiles(s, rank), direct_profiles(s, rank)
        assert a == b, (s, rank, a, b)
        count += 1
    for s in [(3,3),(3,4),(2,3,3),(2,2,2,3)]:
        for caps in product(*(range(2,si+1) for si in s)):
            for r in range(3,sum(caps)+1):
                rank = partition_dual_rank(s,caps,r)
                a,b = compressed_profiles(s,rank),direct_profiles(s,rank)
                assert a==b,(s,caps,r,a,b)
                count+=1
    print('EXACT DIRECT/COMPRESSED PASS', count)


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--test', action='store_true')
    ap.add_argument('--uniform-rank', type=int)
    ap.add_argument('--ranks', help='JSON rank table of block labels')
    ap.add_argument('--partition-rank', type=int)
    ap.add_argument('--caps', help='JSON list of partition capacities')
    ap.add_argument('sizes', nargs='*', type=int)
    args = ap.parse_args()
    if args.test:
        tests()
    else:
        if args.partition_rank is not None:
            rank = partition_dual_rank(args.sizes,json.loads(args.caps),args.partition_rank)
        else:
            rank = parallel_rank(args.sizes,json.loads(args.ranks) if args.ranks else rank_uniform(len(args.sizes),args.uniform_rank))
        h0, hb = compressed_profiles(args.sizes, rank)
        print(json.dumps({'h0': h0, 'hb': hb, 'defect': [b-a for a,b in zip(h0,hb)]}))
