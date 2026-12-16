#!/usr/bin/env python3
"""Literal indexed-gap checks of the prefix-imbalance quotient and transport.

No maximum-only surrogate is used: every continuation retains its complete
high-position state.  The asserted comparisons are integer/rational exact.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, product


def states(m):
    return [s for s in combinations(range(1, 2*m+1), m)
            if all(p >= 2*j for j, p in enumerate(s, 1))]


@lru_cache(None)
def edges(s):
    m = len(s)
    return tuple(("A" if not s or g < s[0] else "B",
                  tuple(sorted([p+2*(p > g) for p in s] + [g+1, g+2])[1:]))
                 for g in range(2*m+1))


@lru_cache(None)
def count(s, w):
    if not w:
        return 1
    return sum(count(t, w[1:]) for a, t in edges(s) if a == w[0])


def defect(w):
    h = d = 0
    for a in w:
        h += 1 if a == "B" else -1
        d = max(d, h)
    return d


def retained(w, m):
    return min(m, 1+defect(w[:-1])) if w else 0


def factor(s, t, d):
    """Running-prefix displacement bound, with A32 minimal record times."""
    m = len(s)
    c = Fraction(1)
    for i in range(1, d+1):
        displacement = max((t[j]-s[j] for j in range(min(i, m))), default=0)
        c *= Fraction(m+i-1, m+i-1+displacement)
    return c


def trace(s, gaps):
    word = []
    for g in gaps:
        a, s = edges(s)[g]
        word.append(a)
    return "".join(word)


def check():
    equalities = transports = block_transports = traces = witnesses = 0
    strict_compressions = 0
    for m in range(1, 7):
        ss = states(m)
        maxlen = 6 if m <= 3 else 4
        for r in range(1, maxlen+1):
            for ww in product("AB", repeat=r):
                w = "".join(ww)
                h = retained(w, m)
                grouped = {}
                for s in ss:
                    c = count(s, w)
                    key = s[:h]
                    if key in grouped:
                        assert grouped[key] == c, ("quotient", m, w, key)
                        equalities += 1
                        if h < min(m, 1+w.count("B"), len(w)):
                            strict_compressions += 1
                    else:
                        grouped[key] = c
                if m <= 5 and r <= 4:
                    for s in ss:
                        for t in ss:
                            if all(a <= b for a, b in zip(s[:h], t[:h])):
                                c = factor(s, t, defect(w))
                                assert count(t, w)*c.denominator >= count(s, w)*c.numerator, ("transport", s, t, w, c)
                                transports += 1
        # Literal trace witness for every distinct retained prefix at d=0..m-1.
        for d in range(m):
            for s in ss:
                for t in ss:
                    if s[:d+1] == t[:d+1]:
                        continue
                    j = next(i for i in range(d+1) if s[i] != t[i])
                    gaps = tuple(2*(m+i) for i in range(j)) + (min(s[j], t[j]),)
                    x, y = trace(s, gaps), trace(t, gaps)
                    assert x != y and min(defect(x), defect(y)) <= d
                    assert x[:-1] == y[:-1] == "B"*j
                    witnesses += 1
        if m <= 4:
            # Exhaustive same-prefix equality of feasible labelled traces.
            for gaps in product(*(range(2*(m+i)+1) for i in range(3))):
                by_prefix = defaultdict(list)
                for s in ss:
                    w = trace(s, gaps)
                    by_prefix[s[:retained(w, m)]].append((s, w))
                    for t in ss:
                        if s[:retained(w, m)] == t[:retained(w, m)]:
                            assert trace(t, gaps) == w
                            traces += 1
        if m <= 5:
            for ee in product(range(3), repeat=2):
                expansions = ["".join(w) for w in product("AB", repeat=4)
                              if all(w[2*i:2*i+2].count("A") == e for i, e in enumerate(ee))]
                height = b = 0
                for e in ee:
                    height += 2*(e-1)
                    b = max(b, -height)
                h = min(m, b+2)
                for s in ss:
                    for t in ss:
                        if all(x <= y for x, y in zip(s[:h], t[:h])):
                            c = factor(s, t, b)
                            a = sum(count(s, w) for w in expansions)
                            z = sum(count(t, w) for w in expansions)
                            assert z*c.denominator >= a*c.numerator, ("block", s, t, ee, c)
                            block_transports += 1
    print("PASS literal count quotient comparisons:", equalities)
    print("PASS strict savings versus total-B/horizon retention:", strict_compressions)
    print("PASS literal labelled trace comparisons:", traces)
    print("PASS sharp-prefix exposure witnesses:", witnesses)
    print("PASS running-displacement sign-word inequalities:", transports)
    print("PASS truncated-order block inequalities:", block_transports)
    print("Example BA:", count((2,4,6), "BA"), count((2,5,6), "BA"),
          "new factor", factor((2,4,6), (2,5,6), 1), "old factor 3/4")
    print("Cached literal states:", edges.cache_info().currsize)


if __name__ == "__main__":
    check()
