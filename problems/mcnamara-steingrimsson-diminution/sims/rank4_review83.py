#!/usr/bin/env python3
"""Independent review of the rank-four separable-interval argument.

Checks the mandatory-fragment equivalence for every child replacement,
safety inheritance and rigidity for every intermediate pattern in safe
intervals, and the cross-child common-lower-coatom localization.  Then
replays the existing exact rank-four RCO census (including all same-child
common lower coatoms and the actual R1/R2 sets).
"""
import argparse
from itertools import combinations

from coatom_cut30 import occurrences, sep, std
from rank4_rco30 import (
    bad_bottoms, children, coatoms, join, mandatory, pats, verify as verify_rank4,
)


def review_local_lemmas(maxn):
    totals = {"tops": 0, "mandatory_cases": 0, "safe_intervals": 0,
              "rigidity_cases": 0, "cross_child_common_lower": 0,
              "local_safety_cases": 0}

    for n in range(2, maxn + 1):
        for t in sep(n):
            totals["tops"] += 1
            q, parts = children(t)
            all_t = pats(t)
            occ = occurrences(t)
            bad = bad_bottoms(t)
            starts = []
            offset = 0
            for part in parts:
                starts.append(offset)
                offset += len(part)

            # The mandatory fragment is necessary and sufficient for every
            # replacement of every q-child, not just for the bottom s.
            for x in all_t:
                for i, T in enumerate(parts):
                    b = mandatory(x, q, parts, i)
                    assert len(T) - len(b) <= len(t) - len(x), (t, x, i, b)
                    for Y in pats(T):
                        replaced = join(q, parts[:i] + (Y,) + parts[i + 1:])
                        lhs = x in pats(replaced)
                        rhs = b in pats(Y)
                        assert lhs == rhs, (t, x, i, Y, b, lhs, rhs)
                        totals["mandatory_cases"] += 1
                    for s in pats(x):
                        bs = mandatory(s, q, parts, i)
                        assert bs in pats(b), (t, s, x, i, bs, b)

            # Safety and the all-intermediate-pattern form of rigidity.
            for s in all_t:
                if s in bad:
                    continue
                totals["safe_intervals"] += 1
                large = [i for i, T in enumerate(parts) if len(T) >= 3]
                for i in large:
                    b = mandatory(s, q, parts, i)
                    assert b not in bad_bottoms(parts[i]), (t, s, i, b)
                    totals["local_safety_cases"] += 1

                for x in all_t:
                    if s not in pats(x):
                        continue
                    masks = occ.get(x, ())
                    for i in large:
                        child_mask = ((1 << len(parts[i])) - 1) << starts[i]
                        uses_whole_child = any((mask & child_mask) == 0 for mask in masks)
                        if uses_whole_child:
                            assert all((mask & child_mask) == 0 for mask in masks), (
                                t, s, x, i, masks
                            )
                            totals["rigidity_cases"] += 1

                # Cross-child lemma: every common lower coatom containing s
                # is obtained by deleting inside the unchanged child h of c.
                for i in large:
                    cset = {
                        join(q, parts[:i] + (Y,) + parts[i + 1:])
                        for Y in coatoms(parts[i])
                        if s in pats(join(q, parts[:i] + (Y,) + parts[i + 1:]))
                    }
                    for h in large:
                        if h == i:
                            continue
                        eset = {
                            join(q, parts[:h] + (Z,) + parts[h + 1:])
                            for Z in coatoms(parts[h])
                            if s in pats(join(q, parts[:h] + (Z,) + parts[h + 1:]))
                        }
                        h_start = starts[h] - (1 if i < h else 0)
                        for c in cset:
                            for e in eset:
                                assert c != e, (t, s, i, h, c)
                                for z in set(coatoms(c)) & set(coatoms(e)):
                                    if s not in pats(z):
                                        continue
                                    found = any(
                                        std(c[:p] + c[p + 1:]) == z
                                        for p in range(h_start, h_start + len(parts[h]))
                                    )
                                    assert found, (t, s, i, h, c, e, z)
                                    totals["cross_child_common_lower"] += 1

        print(f"review lemmas n={n}: tops={totals['tops']}, "
              f"mandatory={totals['mandatory_cases']}, "
              f"safe={totals['safe_intervals']}, "
              f"rigidity={totals['rigidity_cases']}, "
              f"cross-child={totals['cross_child_common_lower']}, "
              f"local-safety={totals['local_safety_cases']}", flush=True)

    print("PASS independent local-lemma review:", totals, flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--maxn", type=int, default=7)
    args = parser.parse_args()
    # The targeted all-intermediate-pattern checks are intentionally bounded
    # at six; the broader exact rank-four census runs through the requested n.
    review_local_lemmas(min(args.maxn, 6))
    verify_rank4(args.maxn)
