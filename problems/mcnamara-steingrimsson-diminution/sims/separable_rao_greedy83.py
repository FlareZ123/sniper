#!/usr/bin/env python3
"""Test canonical recursive coatom orders on safe separable intervals.

Unlike separable_rao83.py, this uses no backtracking: at each recursive
state it takes the first coatom in the prescribed total order satisfying
(R2), then recursively applies the same rule. A failure refutes that
canonical-order conjecture only; it does not refute shellability.
"""
from functools import lru_cache
from separable_interval_obstructions83 import downset, bad_lowers, sep
from separable_rao83 import coatoms


@lru_cache(None)
def greedy_rao(s, t, required=frozenset(), reverse=False):
    if len(t) - len(s) <= 1:
        return (s,) if t != s else ()
    C = tuple(x for x in coatoms(t) if s in downset(x))
    if reverse:
        C = tuple(reversed(C))
    idx = {x: i for i, x in enumerate(C)}
    req = sum(1 << idx[x] for x in required)
    U = tuple(x for x in downset(t) if s in downset(x) and len(x) <= len(t)-1)
    ui = {x: i for i, x in enumerate(U)}

    def mask(x):
        return sum(1 << ui[y] for y in downset(x) if y in ui)

    masks = tuple(mask(x) for x in C)
    ch = tuple(tuple(x for x in coatoms(c) if s in downset(x)) for c in C)
    chm = tuple(tuple(mask(x) for x in xs) for xs in ch)
    allm = (1 << len(C)) - 1

    @lru_cache(None)
    def below(A):
        if not A:
            return 0
        z = A & -A
        return masks[z.bit_length()-1] | below(A ^ z)

    A = 0
    order = []
    while A != allm:
        allowed = (req & ~A) or (allm & ~A)
        earlier = below(A)
        chosen = None
        for j, c in enumerate(C):
            if not (allowed >> j) & 1:
                continue
            pref = frozenset(x for x in ch[j] if (earlier >> ui[x]) & 1)
            cover = 0
            for x, m in zip(ch[j], chm[j]):
                if x in pref:
                    cover |= m
            if (masks[j] & earlier) & ~cover:
                continue
            chosen = (j, c, pref)
            break
        if chosen is None:
            return None
        j, c, pref = chosen
        tail = greedy_rao(s, c, pref, reverse)
        if tail is None:
            return None
        order.append(c)
        A |= 1 << j
    return tuple(order)


def census(maxn=8, reverse=False):
    tested = 0
    for n in range(3, maxn+1):
        count = 0
        for t in sep(n):
            unsafe = bad_lowers(t, False)
            for s in downset(t) - unsafe:
                if not s or n-len(s) < 3:
                    continue
                tested += 1
                count += 1
                ans = greedy_rao(s, t, reverse=reverse)
                if ans is None:
                    print("COUNTEREXAMPLE", "reverse" if reverse else "forward",
                          "n=", n, "s=", s, "t=", t, flush=True)
                    return False, tested
        print("PASS", "reverse" if reverse else "forward",
              "n=", n, "intervals=", count, flush=True)
    return True, tested


if __name__ == "__main__":
    import argparse
    p = argparse.ArgumentParser()
    p.add_argument("--maxn", type=int, default=8)
    p.add_argument("--order", choices=("forward", "reverse", "both"), default="both")
    a = p.parse_args()
    outcomes = []
    if a.order in ("forward", "both"):
        outcomes.append(("forward", *census(a.maxn, False)))
    if a.order in ("reverse", "both"):
        outcomes.append(("reverse", *census(a.maxn, True)))
    print("SUMMARY", outcomes, flush=True)
