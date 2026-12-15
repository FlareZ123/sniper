#!/usr/bin/env python3
"""Independent audit of the rank-nine one-node options and key-width repair.

Uses the paper's canonical beta(c) pair criterion and brute-force orders,
not the bit-mask partner routines in the transport C++ implementation.
"""
from collections import Counter
from itertools import combinations
from pathlib import Path
import argparse
import re


def earlier(a, b):
    return all(x <= y for x, y in zip(a, b))


def beta(c, n):
    occupied = set(c)
    complement = [v for v in range(n) if v not in occupied]
    return tuple(complement[1:2 * len(c):2])


def allowed(e, n):
    for t in range(1, n + 1):
        if 3 * sum(v < t for v in e) > t:
            return True
    return False


def pair_edge(e, c, n):
    # Lemma 4.2: e+c is a P edge iff e >= beta(c) or c >= beta(e).
    return earlier(beta(c, n), e) or earlier(beta(e, n), c)


def pair_edge_prefix(e, c, n):
    pe = pc = 0
    e_set, c_set = set(e), set(c)
    first = second = True
    for t in range(n):
        pe += t in e_set
        pc += t in c_set
        first = first and (2 * pe + pc <= t + 1)
        second = second and (pe + 2 * pc <= t + 1)
    return first or second


def suffix_orientation_partner(e, n, r):
    # Reverse scan of min_{v>=t}(v+1-2p_e(v)).
    p, h, chosen = n - 2 * r, r, []
    for t in range(n - 1, -1, -1):
        p += 1 if t in e else -1
        if p < 0:
            return None
        if p < h:
            chosen.append(t)
            h = p
    assert h == 0 and len(chosen) == r, (e, chosen, h)
    return tuple(sorted(chosen))


def single_star(s):
    return len(set(s) & {0, 1}) == 1


def double_star(s):
    return 0 in s and 1 in s


def earliest_orientation_partner(e, all_sets, n):
    candidates = [g for g in all_sets if earlier(beta(g, n), e)]
    if not candidates:
        return None
    least = [g for g in candidates if all(earlier(g, h) for h in candidates)]
    assert len(least) == 1, (e, least)
    return least[0]


def singleton_g_partner(e, all_sets, n):
    g = earliest_orientation_partner(e, all_sets, n)
    assert g == suffix_orientation_partner(e, n, len(e)), (e, g)
    if g is None:
        return None
    first_two = set(g) & {0, 1}
    if len(first_two) == 1:
        return g
    if len(first_two) == 0:
        return None
    replacement = next(v for v in range(2, n) if v not in g)
    return tuple(sorted((set(g) - {1}) | {replacement}))


def multiplicity_formula(e, n):
    if e[0] < 3 or e[-1] >= n - 1:
        return 0
    if any(e[i + 1] - e[i] < 2 for i in range(len(e) - 1)):
        return 0
    value = e[0] - 2
    for i in range(1, len(e)):
        value *= e[i] - e[i - 1] - 1
    value *= n - 1 - e[-1]
    return value


def latest_image_formula(e, n, r):
    q = [0] * r
    q[-1] = min(e[-1], n - 2)
    for i in range(r - 2, -1, -1):
        q[i] = min(e[i], q[i + 1] - 2)
    return tuple(q) if q[0] >= 3 else None


def next_mask(x):
    u = x & -x
    v = x + u
    return v + (((v ^ x) // u) >> 2)


def check_rank(r):
    n = 3 * r + 1
    all_sets = list(combinations(range(n), r))
    stars = [s for s in all_sets if 0 in s or 1 in s]
    singles = [s for s in stars if single_star(s)]
    doubles = [s for s in stars if double_star(s)]
    outside = [e for e in all_sets
               if 0 not in e and 1 not in e and allowed(e, n)]

    fibres = Counter()
    for s in doubles:
        image = beta(s, n)
        if allowed(image, n):
            fibres[image] += 1

    images = [e for e in outside if fibres[e] > 0]
    sources = [e for e in outside if fibres[e] == 0]

    for e in outside:
        assert fibres[e] == multiplicity_formula(e, n), (
            r, e, fibres[e], multiplicity_formula(e, n))

    for e in sources:
        f = beta(e, n)
        assert single_star(f) and pair_edge(e, f, n), (r, e, f, "F")
        g = singleton_g_partner(e, all_sets, n)
        if g is not None:
            assert single_star(g) and pair_edge(e, g, n), (r, e, g, "G1")
        orientation_stars = [s for s in singles if earlier(beta(s, n), e)]
        if g is None:
            assert not orientation_stars, (r, e, orientation_stars[:3])
        else:
            assert all(earlier(g, s) for s in orientation_stars), (
                r, e, g, orientation_stars[:3])
        l = latest_image_formula(e, n, r)
        predecessors = [image for image in images if earlier(image, e)]
        if predecessors:
            latest = [image for image in predecessors
                      if all(earlier(other, image) for other in predecessors)]
            assert len(latest) == 1, (r, e, latest)
            assert l == latest[0], (r, e, l, latest[0])
        else:
            assert l is None, (r, e, l, "spurious image predecessor")
        for s in singles:
            canonical = pair_edge(e, s, n)
            assert canonical == pair_edge_prefix(e, s, n), (
                r, e, s, "canonical/prefix mismatch")
            if canonical:
                assert earlier(f, s) or (g is not None and earlier(g, s)), (
                    r, e, s, f, g)

    # The eliminated double-star deficit y_beta(s) respects cross-layer P rows.
    for s in doubles:
        image = beta(s, n)
        for a in singles:
            if earlier(s, a):
                assert pair_edge(image, a, n), (r, s, image, a)

    # beta reverses the order on the double-star fibre domain.
    for s in doubles:
        for t in doubles:
            if earlier(s, t):
                assert earlier(beta(t, n), beta(s, n)), (r, s, t)

    print(f"PASS r={r} n={n} allowed_outside={len(outside)} "
          f"double_stars={len(doubles)} images={len(images)} "
          f"positive_sources={len(sources)} active_fibre_mass={sum(fibres.values())}")


def check_rank_nine_key_witness():
    n, r = 28, 9
    e = tuple(range(2, 11))
    f = beta(e, n)
    expected_f = (1, 12, 14, 16, 18, 20, 22, 24, 26)
    expected_alias = (1, 2, 12, 13, 14, 19, 21, 22, 24)
    assert e == (2, 3, 4, 5, 6, 7, 8, 9, 10)
    assert allowed(e, n) and multiplicity_formula(e, n) == 0
    assert f == expected_f and pair_edge(e, f, n)
    assert suffix_orientation_partner(e, n, r) is None
    assert latest_image_formula(e, n, r) is None

    f_mask = sum(1 << v for v in f)
    all_mask = (1 << n) - 1
    mask = (1 << r) - 1
    star_index = 0
    f_index = alias = None
    while mask <= all_mask:
        if (mask & 3) in (1, 2):
            if star_index == 862631:
                alias = tuple(v for v in range(n) if (mask >> v) & 1)
            if mask == f_mask:
                f_index = star_index
            star_index += 1
        if f_index is not None and alias is not None:
            break
        mask = next_mask(mask)

    assert f_index == 1911207, f_index
    assert alias == expected_alias, alias
    assert not pair_edge(e, alias, n)
    pe = sum(v <= 2 for v in e)
    pa = sum(v <= 2 for v in alias)
    assert 2 * pe + pa > 3 and pe + 2 * pa > 3

    old_key = ((f_index + 1) << 44) & ((1 << 64) - 1)
    old_decoded = ((old_key >> 44) & ((1 << 22) - 1)) - 1
    assert old_decoded == 862631
    new_key = (f_index + 1) << 35
    new_decoded = ((new_key >> 35) & ((1 << 22) - 1)) - 1
    assert new_decoded == f_index

    source = Path("problems/bence-muk-matching-lp-q62/sims/"
                  "single_option_transport_agent64.cpp").read_text(encoding="utf-8")
    assert "uint64_t(fi+1)<<35" in source
    assert "uint64_t(gi+1)<<13" in source
    assert "keys[i]>>35" in source and "keys[i]>>13" in source
    assert "keys[i]>>44" not in source
    print("PASS rank-nine key witness: old 66-bit packing aliases a non-P star; "
          "22/22/13-bit repair round-trips the F index")


def check_rank_nine_flow_log(path):
    text = Path(path).read_text(encoding="utf-8")
    expected = {
        "stars": 3124550,
        "images": 8008,
        "image_capacity": 452452,
        "total_right_capacity": 3577002,
        "positive_sources": 2425852,
        "G1_present": 1768052,
        "L_present": 983752,
    }
    pattern = (r"rank=9\s+stars=(\d+)\s+images=(\d+)\s+image_capacity=(\d+)"
               r"\s+total_right_capacity=(\d+)\s+positive_sources=(\d+)"
               r"\s+groups=(\d+)\s+G1_present=(\d+)\s+L_present=(\d+)"
               r"\s+vertices=(\d+)\s+edges=(\d+)")
    match = re.search(pattern, text)
    assert match, "missing rank-nine census line"
    values = list(map(int, match.groups()))
    actual = dict(zip(expected, values[:5] + values[6:7] + values[7:8]))
    assert actual == expected, (actual, expected)
    groups, vertices, edges = values[5], values[8], values[9]
    assert groups > 0 and edges > 0
    assert vertices == expected["stars"] + expected["images"] + groups + 2
    assert ("VERIFIED integral flow=cut 2425852; sourceFlow=2425852 "
            "demand=2425852; allSaturated=1; balance and every edge capacity PASS") in text
    assert "ONE_NODE_FLOW 2425852 / 2425852 deficit=0" in text
    print(f"PASS corrected rank-nine flow: groups={groups} vertices={vertices} "
          f"edges={edges}; all 2,425,852 source units saturated and min-cut verified")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--flow-log")
    args = parser.parse_args()
    for rank in range(2, 5):
        check_rank(rank)
    check_rank_nine_key_witness()
    if args.flow_log:
        check_rank_nine_flow_log(args.flow_log)
