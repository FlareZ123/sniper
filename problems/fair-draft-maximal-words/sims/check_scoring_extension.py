#!/usr/bin/env python3
"""Exact independent diagnostics for paired drafts and fixed scoring rules.

No author implementation is imported. Perfect matchings are enumerated directly;
the Borda arc formula is compared with the source's reverse walk formula. Small
general-score claims are checked by all observer-admissible rank permutations.
The theorem is analytic; these are finite diagnostics, not its proof.
"""
from collections import Counter
from fractions import Fraction
from itertools import permutations
from math import factorial
import json


def matchings(xs):
    if not xs:
        yield ()
        return
    x = xs[0]
    for z, y in enumerate(xs[1:], 1):
        rest = xs[1:z] + xs[z + 1:]
        for tail in matchings(rest):
            yield ((x, y),) + tail


def double_factorial_odd(k):
    v = 1
    for x in range(1, k + 1, 2):
        v *= x
    return v


def threshold_count(n, c):
    c = min(c, 2*n-1)
    if c < 1:
        return 0
    h = c//2
    return c**(n-h) * double_factorial_odd(2*h-1)


def score_count(scores):
    m = len(scores)
    assert m % 2 == 0
    a = sum(2*s >= scores[0] for s in scores)
    if a < m//2:
        return 0
    result = double_factorial_odd(2*a-m-1)
    for j in range(m-1, a-1, -1):
        d = sum(scores[i]+scores[j] >= scores[0] for i in range(a))
        result *= max(0, d-(m-1-j))
    return result


def word_from_matching(pairs):
    m = 2*len(pairs)
    w = [None]*m
    for i, pair in enumerate(pairs):
        for t in pair:
            w[t-1] = i
    return w


def reverse_defect(w, i, j):
    d = u = 0
    target_seen = False
    for k, letter in enumerate(reversed(w), 1):
        if letter == i:
            d -= k
            u = max(u-1, 0)
        elif letter == j:
            if target_seen:
                d += k
                u += 1
            target_seen = True
        else:
            d += u
    return d


def pair_defect(pairs, i, j):
    m = 2*len(pairs)
    x, y = pairs[i]
    q, _ = pairs[j]
    if q < x:
        return x+y-m-2
    if q < y:
        return y-m-2
    return x-m-2


def admissible(rank, own):
    return all(rank[p-1] < rank[t-1]
               for p in own for t in range(p+1, len(rank)+1))


def exact_score_defect(pairs, i, j, scores):
    best = None
    own = pairs[i]
    for rank in permutations(range(len(scores))):
        if not admissible(rank, own):
            continue
        own_value = sum(scores[rank[p-1]] for p in own)
        target_value = max(scores[rank[p-1]] for p in pairs[j])
        value = target_value - own_value
        if best is None or value > best:
            best = value
    return best


def main():
    report = {"matching_rows": [], "arc_cases": 0,
              "general_score_rows": 0, "admissible_ranking_arc_cases": 0}
    for n in range(2, 8):
        m = 2*n
        hist = Counter()
        pairs_list = list(matchings(tuple(range(1, m+1))))
        for pairs in pairs_list:
            r = max(sum(p) for p in pairs[1:])-m-2
            hist[r] += 1
            if n <= 6:
                w = word_from_matching(pairs)
                for i in range(n):
                    for j in range(n):
                        if i == j:
                            continue
                        assert pair_defect(pairs, i, j) == reverse_defect(w, i, j)
                        report["arc_cases"] += 1
                assert max(reverse_defect(w,i,j) for i in range(n)
                           for j in range(n) if i != j) == r
        for c in range(1, m+1):
            got = sum(value for r, value in hist.items() if r <= c-2)
            expected = threshold_count(n, c)
            assert got == expected, (n, c, got, expected)
        assert hist[-1] == 1 and hist[0] == 2**(n-1)-1
        report["matching_rows"].append({"n": n, "matchings": len(pairs_list),
            "max_defect_histogram": dict(sorted(hist.items()))})
        # A deterministic variety of strict positive score sequences, including
        # convex, concave, strongly unequal, and affine-shifted vectors.
        score_vectors = [tuple(Fraction((m+1-t)**p) for t in range(1,m+1))
                         for p in (1,2,3)]
        score_vectors += [tuple(Fraction(m-t) for t in range(1,m+1))]
        score_vectors += [tuple(Fraction(1,t) for t in range(1,m+1)),
                          tuple(Fraction(2)**(m-t) for t in range(1,m+1))]
        score_vectors += [tuple(Fraction(2*(m+1-t)+b,2) for t in range(1,m+1))
                          for b in (-2, -1, 0, 1, 2, 3, 5, 11)]
        for scores in score_vectors:
            expected = score_count(scores)
            actual = sum(all(scores[x-1]+scores[y-1] >= scores[0] for x,y in p)
                         for p in pairs_list)
            assert actual == expected, (n,scores,actual,expected)
            snake_ok = all(scores[i]+scores[m-1-i] >= scores[0] for i in range(n))
            assert (actual > 0) == snake_ok
            report["general_score_rows"] += 1
            if n == 3:
                for pairs in pairs_list:
                    for i in range(n):
                        for j in range(n):
                            if i == j:
                                continue
                            exact = exact_score_defect(pairs,i,j,scores)
                            x,y = pairs[i]
                            q,_ = pairs[j]
                            if q < x:
                                predicted = scores[0]-scores[x-1]-scores[y-1]
                                assert exact == predicted
                            else:
                                assert exact < 0
                            report["admissible_ranking_arc_cases"] += 1
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
