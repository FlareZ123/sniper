#!/usr/bin/env python3
"""Exact diagnostics for correlated-tail-lower-agent47.md.

Run beside half_lower_bound_agent47.py. All checks use integer or Fraction
arithmetic. Finite cases diagnose the analytic identities, not the theorem.
"""

from fractions import Fraction as F
from half_lower_bound_agent47 import A, B, C, ARCS, multiset_words, tail_defects


def tail_charges(word, h):
    counts = [word.count(i) for i in range(3)]
    lifts = []
    for observer, target in ARCS:
        retained = counts[target] - h
        seen = value = 0
        walk = []
        for owner in word:
            if owner == observer:
                value -= 1
            elif owner == target:
                seen += 1
                value += seen <= retained
            walk.append(value)
        suffix = walk[-1]
        row = [0] * len(word)
        for t in range(len(word) - 1, -1, -1):
            suffix = max(suffix, walk[t])
            if word[t] not in (observer, target):
                row[t] = suffix - walk[t]
        lifts.append(row)
    return [sum(row[t] for row in lifts) for t in range(len(word))]


def pair_caps(defects):
    return (-defects[0] - defects[1], -defects[2] - defects[3])


def main():
    swap_cases = normalized_cases = score_cases = 0
    for h in (1, 2):
        for u in range(h + 1):
            for v in range(u + 1):
                for word in multiset_words((h, h + u, h + v)):
                    old, old_k = tail_defects(word, h)
                    old_pair = pair_caps(old)
                    b = 0
                    for t, owner in enumerate(word):
                        if owner != B:
                            continue
                        b += 1
                        if b > u and t and word[t - 1] != B:
                            moved = word[:t - 1] + (B, word[t - 1]) + word[t + 1:]
                            new, new_k = tail_defects(moved, h)
                            new_pair = pair_caps(new)
                            assert all(a <= b for a, b in zip(old_pair, new_pair))
                            assert new_k <= old_k
                            swap_cases += 1
                    head_len = 0
                    if u:
                        b = 0
                        for t, owner in enumerate(word):
                            b += owner == B
                            if b == u:
                                head_len = t + 1
                                break
                    normalized = (word[:head_len] + (B,) * h
                                  + tuple(t for t in word[head_len:] if t != B))
                    defects, k = tail_defects(normalized, h)
                    new_pair = pair_caps(defects)
                    assert all(a <= b for a, b in zip(old_pair, new_pair))
                    assert k <= old_k
                    charges = tail_charges(normalized, h)
                    head = normalized[:head_len]
                    a = c = b = ib = ic = 0
                    for owner in head:
                        if owner == A:
                            a += 1
                        elif owner == B:
                            b += 1
                            ib += a + c
                        else:
                            c += 1
                            if c <= v:
                                ic += a + b
                    assert b == u
                    assert sum(charges[:head_len]) >= ib - a * c
                    normalized_cases += 1
                    if c < v:
                        continue
                    assert ic <= a * v + v * (v + 1) // 2 + k * v
                    length = len(normalized)
                    db = (h * (length - head_len + 1)
                          - h * (h + 1) // 2)
                    rb = u * (length + 1) - u * (u + 1) // 2 - ib
                    rc = v * (length + 1) - v * (v + 1) // 2 - ic
                    total = length * (length + 1) // 2
                    assert sum(new_pair) == total + db - rb - rc - sum(charges)
                    bound = (total + db - (u + v) * (length + 1)
                             + u * (u + 1) // 2 + v * (v + 1)
                             + a * v + k * v + a * c)
                    assert sum(new_pair) <= bound
                    score_cases += 1

    sharp_cases = 0
    for h in range(1, 101):
        word = (B,) * h + (A, C) * h
        defects, k = tail_defects(word, h)
        assert k == 0
        sa, sc = pair_caps(defects)
        assert 2 * sa == 7*h*h + 3*h
        assert 2 * sc == 7*h*h + h
        sharp_cases += 1

    scalar_cases = 0
    for ix in range(65):
        x = F(ix, 64)
        for iy in range(ix + 1):
            y = F(iy, 64)
            base = 7+y-2*x+x*x+y*y/2
            maximum = base + (1-x)*max(0, x+y-1)
            for e in (F(0), 1-x):
                for f in (F(0), 1+y-x):
                    expression = base - (1-x-y)*e - (1-x)*f + e*f
                    assert expression <= maximum
            assert min(4-2*y, maximum/2) <= F(7, 2)
            if x+y <= 1:
                assert maximum <= 7
            scalar_cases += 1
        assert 19+10*x-x*x-F(7, 2)*(6+2*x) == -(1-x)*(2-x)
        assert ((5-2*x)*(11+3*x)-(38+23*x)
                == 17-30*x-6*x*x)
        if x <= F(1, 3):
            assert (F(43, 2)+3*x+3*x*x)/6 <= F(137, 36)
        for id_ in range(65):
            d = F(id_, 64)
            y = x+d
            for z in (F(0), (1-x)/2, 1-x):
                for area in (F(0), x*x/2):
                    pair_bound = 7+2*y-2*x*z-x*x/2-area
                    center_bound = F(3, 2)+x+y+x*y+area+(1+x)*z
                    joint = F(31, 2)+6*x+5*d+x*d+(1-3*x)*z-area
                    assert 2*pair_bound+center_bound == joint
                    scalar_cases += 1
    assert 23*11-3*38 == 139
    assert 15*15 + 6*17 == 327
    print({"status": "PASS", "pair_monotone_swaps": swap_cases,
           "normalized_head_product_cases": normalized_cases,
           "finite_score_bound_cases": score_cases,
           "sharp_face_cases": sharp_cases,
           "rational_scalar_cases": scalar_cases})


if __name__ == "__main__":
    main()
