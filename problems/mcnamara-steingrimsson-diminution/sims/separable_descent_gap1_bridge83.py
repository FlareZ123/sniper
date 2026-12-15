#!/usr/bin/env python3
"""Test a proposed descent-gap-one bridge property on safe separable intervals.

For des(t)=des(s)+1, every x in [s,t] with des(x)=des(s) and rank(t,x)>=3
is tested against every upper-descent coatom c_q containing x. The conjectured
bridge is a lower-descent coatom c_r such that x remains in t with q and r
both deleted. A failure refutes this sufficient bridge property, not
shellability.
"""
from separable_interval_obstructions83 import standardize, downset, bad_lowers, sep


def desc(p):
    return sum(a > b for a, b in zip(p, p[1:]))


def delete_positions(t, deleted):
    return standardize(tuple(v for i, v in enumerate(t) if i not in deleted))


def census(maxn=8):
    tested_intervals = 0
    tested_x = 0
    for n in range(4, maxn + 1):
        intervals = 0
        xs = 0
        for t in sep(n):
            dt = desc(t)
            ds = downset(t)
            unsafe = bad_lowers(t, False)
            coatoms = tuple((i, delete_positions(t, {i})) for i in range(n))
            lower = tuple((i, c) for i, c in coatoms if desc(c) == dt - 1)
            for s in ds - unsafe:
                if dt - desc(s) != 1 or n - len(s) < 3:
                    continue
                intervals += 1
                for x in ds:
                    if s not in downset(x) or desc(x) != desc(s):
                        continue
                    if n - len(x) < 3:
                        continue
                    tested_x += 1
                    xs += 1
                    for q, cq in coatoms:
                        if desc(cq) != dt or x not in downset(cq):
                            continue
                        bridge = False
                        for r, cr in lower:
                            if r == q:
                                continue
                            if x in downset(delete_positions(t, {q, r})):
                                bridge = True
                                break
                        if not bridge:
                            print("COUNTEREXAMPLE",
                                  "n=", n, "s=", s, "x=", x, "t=", t,
                                  "upper_delete=", q, "upper_coatom=", cq,
                                  "lower_coatoms=", lower, flush=True)
                            return False, tested_intervals, tested_x
        tested_intervals += intervals
        print("PASS n=", n, "gap1_intervals=", intervals,
              "lower_x_cases=", xs, flush=True)
    return True, tested_intervals, tested_x


if __name__ == "__main__":
    import argparse
    p = argparse.ArgumentParser()
    p.add_argument("--maxn", type=int, default=8)
    a = p.parse_args()
    print("SUMMARY", census(a.maxn), flush=True)
