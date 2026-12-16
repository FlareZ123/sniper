#!/usr/bin/env python3
"""A68 identity-palette and aggregate-balance coupling for A37 endpoint masks.

This generator adds only necessary consequences of the full five-sage
histogram-separation model to EqualityCNF. By default it focuses on observer
identities that occur as centers of the selected constant-endpoint triples.
All view indexing is inherited from endpoint_sat37.py.
"""
from equality_sat37 import *
from itertools import combinations
import argparse
import hashlib

OWNER = [p[0] for p in P] + [p[1] for p in P] + [t[1] for t in T]
BYOWNER = [[v for v in range(100) if OWNER[v] == i] for i in range(5)]
assert [len(x) for x in BYOWNER] == [20] * 5


def pair_views(seat, a, b):
    z = tuple(v for v in V[seat] if OWNER[v] in (a, b))
    assert len(z) == 2 and OWNER[z[0]] != OWNER[z[1]]
    return z


def at_most(q, xs, k):
    """Bubble sorting network on Boolean literals; enforce at most k true."""
    arr = list(xs)
    n = len(arr)
    if k >= n:
        return
    for end in range(n-1, 0, -1):
        for j in range(end):
            a, b = arr[j], arr[j+1]
            hi, lo = q.var(), q.var()
            # hi <-> (a or b), lo <-> (a and b)
            q.add(-a, hi)
            q.add(-b, hi)
            q.add(-hi, a, b)
            q.add(-lo, a)
            q.add(-lo, b)
            q.add(lo, -a, -b)
            arr[j], arr[j+1] = hi, lo
    q.add(-arr[k])


def add_good_color_balance(q, good, o, d, e):
    """A good view contributes four occurrences of each color in its 12 d/e slots.

    Across all 20 observer views, each of the 40 d/e view variables occurs
    exactly six times. Hence 6*M_c >= 4*G for every color c, where G is the
    number of good views and M_c counts color c among those 40 variables.
    Together with G <= 14, encode G >= k -> M_c >= ceil(2k/3), k=1..14.
    """
    good_th = thresholds(q, good, 14)
    complement_views = BYOWNER[d] + BYOWNER[e]
    assert len(complement_views) == 40
    for w in complement_views:
        multiplicity = sum(1 for v in BYOWNER[o] for s in O[v] if w in V[s])
        assert multiplicity == 6, (o, w, multiplicity)
    for c in range(3):
        color_th = thresholds(q, [q.X[v][c] for v in complement_views], 10)
        for k in range(1, 15):
            q.add(-good_th[k], color_th[(2*k+2)//3])


def add_identity_palette(q, observers):
    """For each (observer, fixed pair), at most 14/20 residual pairs are good.

    A good flag means that the six unordered color pairs of the complementary
    two identities are pairwise distinct across the six seatings compatible
    with this observer view. This is the necessary condition from the A68
    fixed-identity pair-palette theorem.
    """
    good_map = {}
    for o in observers:
        others = [a for a in range(5) if a != o]
        for a, b in combinations(others, 2):
            d, e = [x for x in others if x not in (a, b)]
            good = []
            for v in BYOWNER[o]:
                pairs = [pair_views(s, d, e) for s in O[v]]
                assert len(pairs) == 6
                eqs = [q.eqpair(pairs[i], pairs[j])
                       for i, j in combinations(range(6), 2)]
                g = q.var()
                for z in eqs:
                    q.add(-g, -z)
                q.add(g, *eqs)
                good.append(g)
                good_map[(o, a, b, v)] = g
            at_most(q, good, 14)
            add_good_color_balance(q, good, o, d, e)
    return good_map


def add_local_pair_obstruction(q, observers, good_map):
    """At one observer view, at most one fixed identity pair is constant.

    A constant pair also forces the complementary pair to be good.
    """
    for o in observers:
        others = [a for a in range(5) if a != o]
        for v in BYOWNER[o]:
            constants = []
            for a, b in combinations(others, 2):
                pairs = [pair_views(s, a, b) for s in O[v]]
                eqs = [q.eqpair(pairs[0], pairs[i]) for i in range(1, 6)]
                z = q.var()
                for e in eqs:
                    q.add(-z, e)
                q.add(z, *(-e for e in eqs))
                q.add(-z, good_map[(o, a, b, v)])
                constants.append(z)
            for x, y in combinations(constants, 2):
                q.add(-x, -y)


def add_no_two_constant_identities(q):
    """A redundant propagation consequence: at most one globally fixed sage."""
    fixed = []
    for a in range(5):
        by_color = []
        for c in range(3):
            z = q.var()
            for v in BYOWNER[a]:
                q.add(-z, q.X[v][c])
            q.add(z, *(-q.X[v][c] for v in BYOWNER[a]))
            by_color.append(z)
        fixed.append(by_color)
    for a, b in combinations(range(5), 2):
        for c in range(3):
            for d in range(3):
                q.add(-fixed[a][c], -fixed[b][d])


def _clause(q, *lits):
    if any(x is True for x in lits):
        return
    q.add(*(x for x in lits if x is not False))


def _neg(x):
    if x is True:
        return False
    if x is False:
        return True
    return -x


def thresholds(q, xs, kmax):
    """Exact unary thresholds: result[j] iff at least j inputs are true."""
    prev = [True] + [False] * kmax
    for x in xs:
        curr = [True] + [False] * kmax
        for j in range(1, kmax+1):
            a, b = prev[j], prev[j-1]
            z = q.var()
            # z <-> a or (x and b)
            _clause(q, _neg(a), z)
            _clause(q, _neg(x), _neg(b), z)
            _clause(q, _neg(z), a, x)
            _clause(q, _neg(z), a, b)
            curr[j] = z
        prev = curr
    return prev


def add_observer_aggregate_balance(q, observers):
    """Sum the 20 local 160-profile inequalities for each selected observer."""
    for o in observers:
        views = [v for v in range(100) if OWNER[v] != o]
        assert len(views) == 80
        # Each non-o view appears exactly six times among the 20*6*4 slots.
        for w in views:
            multiplicity = sum(1 for v in BYOWNER[o] for s in O[v] if w in V[s])
            assert multiplicity == 6, (o, w, multiplicity)
        th = [thresholds(q, [q.X[v][c] for v in views], 44) for c in range(3)]
        for c in range(3):
            q.add(th[c][4])
        for c in range(3):
            for d in range(3):
                if c == d:
                    continue
                # 3 M_c + M_d >= 44.
                for i in range(15):
                    q.add(th[c][i+1], th[d][44-3*i])
                # 3 M_c + 2 M_d >= 67.
                for i in range(23):
                    q.add(th[c][i+1], th[d][(67-3*i+1)//2])


def build(mask, observers=None, sym=True, aggregate=True):
    if observers is None:
        observers = sorted({T[j][1] for j in range(60) if mask >> j & 1})
    observers = sorted(set(observers))
    q = EqualityCNF().build(mask, sym=sym, exact=True, table=True, normalize=True)
    good_map = add_identity_palette(q, observers)
    add_local_pair_obstruction(q, observers, good_map)
    add_no_two_constant_identities(q)
    if aggregate:
        add_observer_aggregate_balance(q, observers)
    return q, observers


def main():
    p = argparse.ArgumentParser()
    p.add_argument("k", type=int)
    p.add_argument("representative", type=int)
    p.add_argument("output")
    p.add_argument("--observers", default="", help="comma-separated observer identities")
    p.add_argument("--all-observers", action="store_true")
    p.add_argument("--no-aggregate", action="store_true")
    p.add_argument("--no-sym", action="store_true")
    a = p.parse_args()
    mask = representatives(a.k)[a.representative]
    observers = list(range(5)) if a.all_observers else (
        [int(x) for x in a.observers.split(",") if x] or None)
    q, observers = build(mask, observers, not a.no_sym, not a.no_aggregate)
    q.write(a.output)
    digest = hashlib.sha256(open(a.output, "rb").read()).hexdigest()
    print("representative", a.representative, "mask", mask,
          "observers", observers, "variables", q.n,
          "clauses", len(q.cl), "sha256", digest, flush=True)


if __name__ == "__main__":
    main()
