"""Exact exhaustive M=7 path-fan cubic exclusion at n=5,6.

Every accepted mask has an exact algebraic certificate: balanced star,
constant-line first/second jet, private binomial monodromy, finite-field
absolute irreducibility, or projected private certificate. No sampling.
"""
from collections import Counter
from itertools import combinations
import sys

from bounded_fan60 import *
from branching_fan60 import balanced_conditions, balanced_fast

M = 7
BRANCHING = (2, 5, 6, 7, 10, 11, 16)
PATHS = (0, 1, 3, 4, 8, 9, 12, 13, 14, 15, 17, 18, 19, 20, 21)


def checked_fans():
    fs = fans(M)
    branching = []
    for i, P in enumerate(fs):
        triangles = geom(P)[2]
        if max(sum(len(set(t) & set(u)) == 2 for u in triangles if t != u)
               for t in triangles) > 2:
            branching.append(i)
    assert len(fs) == 22 and tuple(branching) == BRANCHING
    assert tuple(i for i in range(len(fs)) if i not in branching) == PATHS
    return fs


def run_shard(n, fi, cap, shard=None):
    P = checked_fans()[fi]
    ge = geom(P)
    st = Counter()
    bad = []
    sizes = range(3, cap + 1) if shard is None else (7,)
    for m in sizes:
        for si, ss in enumerate(combinations(range(2 * M), m)):
            if shard is not None and si % 2 != shard:
                continue
            if M not in ss or any(
                set(ss) <= set((a + j) % (2 * M) for j in range(M))
                for a in range(2 * M)
            ):
                continue
            cond = None
            for fs, on, wf, pf, tf in model(P, ss, ge):
                if cond is None:
                    cond = balanced_conditions(P, ss, ge, wf, pf, tf)
                st["patterns"] += 1
                if balanced_fast(cond, on):
                    st["balanced_star"] += 1
                    continue
                c = constant_jet(fs, n)
                if c:
                    st[c + "_jet"] += 1
                    continue
                key = tuple(sorted(fs.items()))
                c = private_certificate(key, n)
                if c:
                    st["private_" + c] += 1
                    continue
                if ff_certificate(fs, n):
                    st["finite_field"] += 1
                    continue
                c = private_search(key, n)
                if c:
                    st["projected_" + c[1]] += 1
                    continue
                st["unresolved"] += 1
                if len(bad) < 5:
                    bad.append((P, ss, fs))
    print("SHARD", n, fi, cap, shard, dict(st), flush=True)
    assert not st["unresolved"], (n, fi, shard, bad)
    return st


def run_path(fi):
    assert fi in PATHS
    n5 = run_shard(5, fi, 6)
    n6 = run_shard(6, fi, 6)
    n6.update(run_shard(6, fi, 7, 0))
    n6.update(run_shard(6, fi, 7, 1))
    assert n5["patterns"] > 0 and n6["patterns"] > 0
    print("FAN", fi, "n=5", dict(n5), "n=6", dict(n6), flush=True)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: seven_path_fan60.py FAN_INDEX")
    run_path(int(sys.argv[1]))
