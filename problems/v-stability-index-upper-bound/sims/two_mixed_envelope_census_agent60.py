#!/usr/bin/env python3
"""Exact envelope census for J+(u,v), J=(x_1^d,...,x_n^d).

Only the Python standard library is used.  The implementation follows the
finite residue-envelope/blocker classification recorded in
im-results/positive-defect-envelope-agent104.md.  It is research code, not a
formal proof of the global vstab <= R conjecture.
"""
from __future__ import annotations

import argparse
from functools import lru_cache
from itertools import combinations, product


@lru_cache(None)
def comps(total: int, n: int):
    """Weak compositions of total into n coordinates."""
    if n == 1:
        return ((total,),)
    out = []
    for x in range(total + 1):
        out.extend((x,) + tail for tail in comps(total - x, n - 1))
    return tuple(out)


def leq(a, b):
    return all(x <= y for x, y in zip(a, b))


def vmax(a, b):
    return tuple(max(x, y) for x, y in zip(a, b))


def minimal_vectors(vectors):
    vectors = set(vectors)
    return tuple(x for x in vectors
                 if not any(y != x and leq(y, x) for y in vectors))


def canonical_pairs(n: int, d: int, use_symmetry=True):
    mixed = tuple(x for x in comps(d, n) if max(x) < d)
    if not use_symmetry:
        return tuple(combinations(mixed, 2))
    reps = {}
    for u, v in combinations(mixed, 2):
        a = tuple(sorted(zip(u, v)))
        b = tuple(sorted(zip(v, u)))
        key = min(a, b)
        if key not in reps:
            reps[key] = (tuple(x for x, _ in key),
                         tuple(y for _, y in key))
    return tuple(reps.values())


def mixed_data(n, d, u, v):
    H = tuple(product(range(d), repeat=2))
    UH = {h: tuple(h[0] * u[j] + h[1] * v[j] for j in range(n))
          for h in H}
    return H, UH


def reduction_number(n, d, H, UH):
    irreducible = []
    for h in H:
        x = UH[h]
        reducible = False
        for g in H:
            if sum(g) >= sum(h):
                continue
            y = UH[g]
            if all(y[j] <= x[j] and (x[j] - y[j]) % d == 0
                   for j in range(n)):
                reducible = True
                break
        if not reducible:
            irreducible.append(h)
    return max(sum(h) for h in irreducible)


def pareto_states(states):
    """Keep the full Pareto frontier in (envelope, max-u-count, max-v-count)."""
    unique = {}
    for A, S, T, hs in states:
        unique.setdefault((A, S, T), hs)
    items = [(A, S, T, hs) for (A, S, T), hs in unique.items()]
    keep = []
    for A, S, T, hs in items:
        dominated = any(
            B != A or SB != S or TB != T
            for B, SB, TB, _ in items
            if leq(B, A) and SB <= S and TB <= T
        )
        if not dominated:
            keep.append((A, S, T, hs))
    return keep


def envelope_witnesses(n, d, E, H, UH):
    """Map each minimal envelope A to a witness minimizing S+T exactly."""
    req = [dict() for _ in range(n)]
    tails = comps(E, n - 1)
    for i in range(n):
        for h in H:
            base = UH[h]
            for tail in tails:
                ell = tail[:i] + (0,) + tail[i:]
                w = tuple(base[j] + ell[j] - (1 if j == i else 0)
                          for j in range(n))
                residue = tuple(x % d for x in w)
                req[i].setdefault(residue, {}).setdefault(w, set()).add(h)

    common = set(req[0])
    for i in range(1, n):
        common.intersection_update(req[i])

    out = {}
    for residue in common:
        lists = []
        for i in range(n):
            options = [(w, h) for w, hs in req[i][residue].items() for h in hs]
            # An option is redundant if another has no larger exponent vector
            # and no larger mixed-count pair.
            lists.append(tuple(
                (w, h) for w, h in options
                if not any(
                    w2 != w or h2 != h
                    for w2, h2 in options
                    if leq(w2, w) and h2[0] <= h[0] and h2[1] <= h[1]
                )
            ))

        cur = [(w, h[0], h[1], (h,)) for w, h in lists[0]]
        for L in lists[1:]:
            nxt = []
            for A, S, T, hs in cur:
                for w, h in L:
                    nxt.append((vmax(A, w), max(S, h[0]), max(T, h[1]), hs + (h,)))
            cur = pareto_states(nxt)

        for A, S, T, hs in cur:
            old = out.get(A)
            if old is None or (S + T, S, T) < (old[0] + old[1], old[0], old[1]):
                out[A] = (S, T, hs)
    return out


def blocker_vectors(n, d, E, H, UH, A):
    """Minimal pure-lift thresholds c for all defect-(E-1) products."""
    if E == 0:
        return ()
    out = set()
    for h in H:
        base = UH[h]
        for ell in comps(E - 1, n):
            B = tuple(base[j] + ell[j] for j in range(n))
            if not all((B[j] - A[j]) % d == 0 for j in range(n)):
                continue
            c = tuple(max(0, (B[j] - A[j]) // d) for j in range(n))
            out.add(c)
    return tuple(out)


def classify_envelope(n, d, E, H, UH, A):
    blockers = blocker_vectors(n, d, E, H, UH, A)
    zero = (0,) * n
    if zero in blockers:
        return ("invalid", None)

    axis = [None] * n
    for c in blockers:
        support = [j for j, x in enumerate(c) if x > 0]
        if len(support) == 1:
            j = support[0]
            axis[j] = c[j] if axis[j] is None else min(axis[j], c[j])

    if any(x is None for x in axis):
        return ("ray", None)

    # Every axis is blocked.  The allowed pure lifts lie in this finite box.
    M = 0
    for p in product(*(range(x) for x in axis)):
        if not any(all(c[j] <= p[j] for j in range(n)) for c in blockers):
            M = max(M, sum(p))
    return ("finite", M)


def exact_vstab(n, d, u, v, all_envelope_bound=False):
    H, UH = mixed_data(n, d, u, v)
    R = reduction_number(n, d, H, UH)
    finite_lower = []
    envelope_bound_failures = []
    for E in range((n - 1) * (d - 1) + 1):
        witnesses = envelope_witnesses(n, d, E, H, UH)
        rays, finite = [], []
        for A, (S, T, hs) in witnesses.items():
            numerator = sum(A) + 1 - E
            if numerator < 0 or numerator % d:
                continue
            K = numerator // d
            if K < 1:
                continue
            if K > S + T - 1:
                envelope_bound_failures.append((E, K, S, T, A, hs))
            kind, M = classify_envelope(n, d, E, H, UH, A)
            if kind == "ray":
                rays.append((K, S, T, A, hs))
            elif kind == "finite":
                finite.append((K, M, S, T, A, hs))

        if rays:
            Kstar = min(x[0] for x in rays)
            first = [x for x in rays if x[0] == Kstar]
            witness = min(first, key=lambda x: x[1] + x[2])
            last_lower = max((K + M for K, M, *_ in finite_lower), default=0)
            return {
                "R": R,
                "E_star": E,
                "K_star": Kstar,
                "vstab": max(Kstar, last_lower + 1),
                "last_lower": last_lower,
                "first_ray_S_plus_T": witness[1] + witness[2],
                "first_ray_witness": witness[4],
                "envelope_bound_failures": envelope_bound_failures,
            }
        finite_lower.extend(finite)

        if not all_envelope_bound:
            # For vstab, only defects below the first persistent ray matter.
            continue

    return {
        "R": R,
        "E_star": None,
        "K_star": None,
        "vstab": None,
        "last_lower": max((K + M for K, M, *_ in finite_lower), default=0),
        "first_ray_S_plus_T": None,
        "first_ray_witness": (),
        "envelope_bound_failures": envelope_bound_failures,
    }


def run_case(n, d, symmetry=True):
    pairs = canonical_pairs(n, d, use_symmetry=symmetry)
    unknown = counterexamples = 0
    maxdiff = -10**9
    first_ray_failures = []
    envelope_failures = []
    by_E = {}
    for u, v in pairs:
        r = exact_vstab(n, d, u, v)
        if r["E_star"] is None:
            unknown += 1
            continue
        by_E[r["E_star"]] = by_E.get(r["E_star"], 0) + 1
        diff = r["vstab"] - r["R"]
        maxdiff = max(maxdiff, diff)
        if diff > 0:
            counterexamples += 1
        if r["first_ray_S_plus_T"] > r["R"] + 1:
            first_ray_failures.append((u, v, r))
        if r["envelope_bound_failures"]:
            envelope_failures.append((u, v, r["envelope_bound_failures"][:3]))
    return {
        "n": n, "d": d, "pairs": len(pairs), "unknown": unknown,
        "counterexamples": counterexamples, "max_vstab_minus_R": maxdiff,
        "first_ray_bound_failures": len(first_ray_failures),
        "envelope_bound_failures": len(envelope_failures),
        "by_first_defect": by_E,
        "examples": {
            "first_ray": first_ray_failures[:3],
            "envelope": envelope_failures[:3],
        },
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("cases", nargs="+", help="n,d pairs, e.g. 3,5 5,4")
    parser.add_argument("--all-labelled", action="store_true",
                        help="do not quotient by variable permutations and u/v swap")
    args = parser.parse_args()
    for item in args.cases:
        n, d = map(int, item.split(","))
        result = run_case(n, d, symmetry=not args.all_labelled)
        print(result)


if __name__ == "__main__":
    main()
