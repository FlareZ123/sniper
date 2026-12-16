#!/usr/bin/env python3
"""Exact rank-palette search for fixed-degree block-bearing contexts.

At height h, retain K+(H-h)(b-1) highest normalized-count shapes per
root degree in the <=h and =h height categories. The proof in the dossier
shows why this is sufficient even with arbitrary equal-shape orbit quotients.
No external libraries. --self-test checks ranks and context maxima against
literal exhaustive trees at small heights, not previously computed rate tables.
"""
from __future__ import annotations
from dataclasses import dataclass
from functools import lru_cache, cmp_to_key
from itertools import combinations, combinations_with_replacement, permutations, product
from math import factorial
import argparse
import json


@dataclass(frozen=True)
class Shape:
    sid: int
    children: tuple[int, ...]
    degree: int
    height: int
    size: int
    count: int


@lru_cache(None)
def partitions(n: int):
    if n == 0:
        return ((),)
    result = []
    for p in partitions(n - 1):
        result.append(p + ((n - 1,),))
        for i in range(len(p)):
            result.append(p[:i] + (p[i] + (n - 1,),) + p[i + 1:])
    return tuple(result)


@lru_cache(None)
def fixed_partitions(delta: int, degrees: tuple[int, ...], perm: tuple[int, ...]):
    return sum(
        all(len(g) + degrees[i] <= delta for g in p for i in g)
        and tuple(sorted(tuple(sorted(perm[i] for i in g)) for g in p)) == p
        for p in partitions(len(degrees))
    )


def cycle_count(p: tuple[int, ...]) -> int:
    seen = set()
    count = 0
    for i in range(len(p)):
        if i not in seen:
            count += 1
            j = i
            while j not in seen:
                seen.add(j)
                j = p[j]
    return count


class Model:
    def __init__(self, b: int):
        if b < 2:
            raise ValueError("b=Delta-1 must be at least 2")
        self.b = b
        self.delta = b + 1
        self.shapes = [Shape(0, (), 0, 0, 1, 1)]
        self.ids = {(): 0}

    @lru_cache(None)
    def orbit(self, exact: tuple[int, ...], generic: tuple[int, ...] = ()) -> int:
        """Burnside local count; generic occurrences are all distinguished."""
        n = len(exact) + len(generic)
        ds = tuple(self.shapes[i].degree for i in exact) + generic
        groups: list[list[int]] = []
        for i, sid in enumerate(exact):
            if i and exact[i - 1] == sid:
                groups[-1].append(i)
            else:
                groups.append([i])
        group_order = 1
        for g in groups:
            group_order *= factorial(len(g))
        result = 0
        for ps in product(*(permutations(range(len(g))) for g in groups)):
            perm = list(range(n))
            term = 1
            for g, local in zip(groups, ps):
                for i, j in enumerate(local):
                    perm[g[i]] = g[j]
                term *= self.shapes[exact[g[0]]].count ** cycle_count(local)
            result += term * fixed_partitions(self.delta, ds, tuple(perm))
        q, rem = divmod(result, group_order)
        assert rem == 0 and q > 0
        return q

    def make(self, children: tuple[int, ...]) -> int:
        ch = tuple(sorted(children))
        if ch in self.ids:
            return self.ids[ch]
        if not 1 <= len(ch) <= self.b:
            raise ValueError("invalid outdegree")
        ts = [self.shapes[i] for i in ch]
        sid = len(self.shapes)
        self.shapes.append(Shape(sid, ch, len(ch), 1 + max(t.height for t in ts),
                                 1 + sum(t.size for t in ts), self.orbit(ch)))
        self.ids[ch] = sid
        return sid


@dataclass(frozen=True)
class Radical:
    w: int
    c: int
    def __post_init__(self):
        if self.w <= 0 or self.c <= 0:
            raise ValueError("positive radical required")

    def cmp(self, a: tuple[int, int], b: tuple[int, int]) -> int:
        """Compare a[0]/x^a[1] and b[0]/x^b[1] exactly."""
        u, m = a
        v, n = b
        left, right = u ** self.c, v ** self.c
        if m < n:
            left *= self.w ** (n - m)
        elif n < m:
            right *= self.w ** (m - n)
        return (left > right) - (left < right)


def shape_cmp(model: Model, x: Radical, i: int, j: int) -> int:
    a, b = model.shapes[i], model.shapes[j]
    c = x.cmp((a.count, a.size), (b.count, b.size))
    if c:
        return -c
    return (a.size > b.size) - (a.size < b.size) or (i > j) - (i < j)


def top_by_degree(model: Model, x: Radical, ids, k: int):
    groups = [[] for _ in range(model.b + 1)]
    for sid in set(ids):
        groups[model.shapes[sid].degree].append(sid)
    return [sorted(g, key=cmp_to_key(lambda i, j: shape_cmp(model, x, i, j)))[:k]
            for g in groups]


def flatten(groups, k=None):
    return sorted({sid for group in groups for sid in group[:k]})



def compositions(total: int, k: int):
    if k == 1:
        if total >= 1:
            yield (total,)
        return
    for a in range(1, total-k+2):
        for tail in compositions(total-a, k-1):
            yield (a,) + tail


def rank_limited_multisets(groups, total: int, rank: int):
    """For each degree/height category with k distinct chosen shapes,
    maximum chosen rank <= k+rank-1. Top-rank dominance remains exact.
    Rank=1 is the prefix property for a single maximum.
    """
    groups = tuple(tuple(g) for g in groups if g)
    @lru_cache(None)
    def local(g, t):
        if t == 0:
            return ((),)
        out = []
        for k in range(1, min(t, len(g))+1):
            for choice in combinations(g[:k+rank-1], k):
                for mult in compositions(t, k):
                    out.append(tuple(sid for sid, m in zip(choice, mult) for _ in range(m)))
        return tuple(out)
    def rec(i, remaining, chosen):
        if i == len(groups):
            if remaining == 0:
                yield tuple(sorted(chosen))
            return
        for t in range(remaining+1):
            for here in local(groups[i], t):
                yield from rec(i+1, remaining-t, chosen+here)
    yield from rec(0, total, ())


def palettes(model: Model, x: Radical, height: int, rank: int):
    """Return degreewise top-rank lists for height<=height and height==height.

    The stored lists of all earlier heights have increasing rank budgets.
    Exact-height construction distinguishes tall/short child categories.
    """
    if height < 0 or rank < 1:
        raise ValueError("invalid height or rank")
    b = model.b
    upto = [top_by_degree(model, x, [0], rank + height*(b-1))]
    exact = [upto[0]]
    generated = 0
    for h in range(1, height + 1):
        k = rank + (height - h) * (b-1)
        need = k + b-1
        tall_groups = [g[:need] for g in exact[-1]]
        short_groups = [g[:need] for g in upto[-2]] if h >= 2 else []
        tall = set(flatten(tall_groups))
        groups = tall_groups + short_groups
        parents = []
        for p in range(1, b+1):
            for ch in rank_limited_multisets(groups, p, k):
                if any(i in tall for i in ch):
                    parents.append(model.make(ch))
        generated += len(parents)
        e = top_by_degree(model, x, parents, k)
        a = top_by_degree(model, x, flatten(upto[-1], k)+flatten(e), k)
        exact.append(e)
        upto.append(a)
    return upto[-1], exact[-1], generated


def exhaustive(model: Model, height: int):
    all_ids = [0]
    for _ in range(height):
        new = [0]
        for p in range(1, model.b+1):
            new.extend(model.make(ch) for ch in combinations_with_replacement(all_ids, p))
        all_ids = sorted(set(new))
    return all_ids


def max_patterns(model: Model, x: Radical, pool: list[int], all_generic=False, prefix=True):
    """Max normalized coefficient for each (parent degree, generic degree multiset).

    Result values (weight,cost,exact-side IDs). Empty generic sets excluded.
    """
    result = {}
    groups = top_by_degree(model, x, pool, len(pool))
    side_lists = {t: list(rank_limited_multisets(groups, t, 1)) if prefix else
                  list(combinations_with_replacement(pool, t)) for t in range(model.b)}
    for p in range(1, model.b+1):
        for m in range(1, p+1 if all_generic else 2):
            for ds in combinations_with_replacement(range(1, model.b+1), m):
                best = None
                for sides in side_lists[p-m]:
                    w = model.orbit(sides, ds)
                    c = 1 + sum(model.shapes[s].size for s in sides)
                    if best is None or x.cmp((w, c), best[:2]) > 0:
                        best = (w, c, sides)
                assert best is not None
                result[p, ds] = best
    return result


def best_cycle(model: Model, x: Radical, matrix):
    """Max normalized product among simple cycles using edge maxima at x."""
    best = None
    for k in range(1, model.b+1):
        for path in permutations(range(1, model.b+1), k):
            if path[0] != min(path):
                continue
            w, c = 1, 0
            edges = []
            for i, p in enumerate(path):
                q = path[(i+1) % k]
                e = matrix[p, (q,)]
                w *= e[0]
                c += e[1]
                edges.append((p, q, e))
            if best is None or x.cmp((w, c), best[:2]) > 0:
                best = (w, c, edges)
    assert best is not None
    return best


def bounded_rate(b: int, h: int, max_iterations: int = 100):
    """Exact max rate of cycles with side height <=h, if iteration terminates.

    Global rate only if h is at least the proved universal H, or an
    independently checked global upper certificate is supplied.
    """
    x = Radical(1, 1)
    for it in range(max_iterations):
        model = Model(b)
        upto, _, generated = palettes(model, x, h, b)
        mat = max_patterns(model, x, flatten(upto))
        w, c, edges = best_cycle(model, x, mat)
        if x.cmp((w, c), (1, 0)) <= 0:
            return {"status": "exact_bounded_height", "w": x.w, "c": x.c,
                    "iterations": it+1, "height": h, "last_candidates": generated}
        x = Radical(w, c)
    return {"status": "iteration_limit_lower_bound", "w": x.w, "c": x.c,
            "iterations": max_iterations, "height": h}


def assert_scores(model, x, got, want):
    assert len(got) == len(want), (len(got), len(want))
    for g, w in zip(got, want):
        a, b = model.shapes[g], model.shapes[w]
        assert x.cmp((a.count, a.size), (b.count, b.size)) == 0, (a, b, x)


def self_test():
    rank_checks = pattern_checks = boundary_checks = 0
    for b, maxh in [(2, 4), (3, 3), (4, 2)]:
        model = Model(b)
        for h in range(maxh+1):
            whole = exhaustive(model, h)
            tall = [i for i in whole if model.shapes[i].height == h]
            for x in [Radical(1,1), Radical(2,3), Radical(3,2), Radical(5,2)]:
                for k in [1, b, b+2]:
                    up, ex, _ = palettes(model, x, h, k)
                    eu = top_by_degree(model, x, whole, k)
                    ee = top_by_degree(model, x, tall, k)
                    for d in range(b+1):
                        assert_scores(model, x, up[d], eu[d])
                        assert_scores(model, x, ex[d], ee[d])
                        rank_checks += 2
                    if k == 1:
                        boundary_checks += b
                # For b=3 at h=3, the literal two-side pool has 35M pairs;
                # the lower-height mixed-pattern checks already exercise repeats.
                if (b == 2 and h <= 3) or (b == 3 and h <= 2) or (b == 4 and h <= 1):
                    up, _, _ = palettes(model, x, h, b)
                    got = max_patterns(model, x, flatten(up), True)
                    want = max_patterns(model, x, whole, True, prefix=False)
                    assert got.keys() == want.keys()
                    for key in got:
                        assert x.cmp(got[key][:2], want[key][:2]) == 0, key
                        pattern_checks += 1
    print(json.dumps({"status":"PASS", "rank_score_lists":rank_checks,
                      "mixed_pattern_maxima":pattern_checks,
                      "boundary_degree_maxima":boundary_checks}, sort_keys=True))


if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--self-test", action="store_true")
    ap.add_argument("--b", type=int, default=2)
    ap.add_argument("--height", type=int, default=2)
    ap.add_argument("--iterations", type=int, default=100)
    args = ap.parse_args()
    if args.self_test:
        self_test()
    else:
        print(json.dumps(bounded_rate(args.b, args.height, args.iterations), sort_keys=True))
