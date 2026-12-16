#!/usr/bin/env python3
"""Add source-size bounds to the exact t-point hitting-mask relaxation.

U and V are sets of DISTINCT incidence masks, not vertex multisets. A source
core of size b can therefore realize at most b selected U/V types. The
sequential counter below encodes at-most-k exactly; its recurrence and the
2-input Tseitin gates are checked in Cardinality46.lean.
"""
import argparse
from mask_hitting38 import gen


def atmost(F, xs, k):
    """Append an exact sequential-counter encoding of sum(xs) <= k."""
    xs = list(xs)
    if k >= len(xs):
        return None
    if k < 0:
        F.cl()
        return None
    false = F.var()
    F.cl(-false)
    # prev[j] is the gate for "at least j true inputs seen so far".
    # The zero-input state is false for every positive threshold.
    prev = [false] * (k + 2)
    for x in xs:
        cur = [false] * (k + 2)
        cur[1] = F.OR([prev[1], x])
        for j in range(2, k + 2):
            cur[j] = F.OR([prev[j], F.AND([prev[j - 1], x])])
        prev = cur
    # A true (k+1)-threshold would mean at least k+1 selected row types.
    F.cl(-prev[k + 1])
    return false


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("t", type=int)
    p.add_argument("d", type=int)
    p.add_argument("u_max", type=int)
    p.add_argument("v_max", type=int)
    p.add_argument("out")
    a = p.parse_args()
    F, ids = gen(a.t, a.d)
    if ids is None:
        F.write(a.out)
        print("immediate contradiction")
        return
    U, V = ids[0], ids[1]
    atmost(F, U.values(), a.u_max)
    atmost(F, V.values(), a.v_max)
    F.write(a.out)
    print("CNF", F.n, len(F.clauses), a.out,
          "types", len(U), len(V), "max", a.u_max, a.v_max, flush=True)


if __name__ == "__main__":
    main()
