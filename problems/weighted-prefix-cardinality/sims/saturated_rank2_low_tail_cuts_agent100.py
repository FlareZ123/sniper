#!/usr/bin/env python3
"""Necessary low-tail core cuts from a saturated singleton-b rank-two family.

Applicable when t>=5 and the first-deficit equations force one rank-two word
w_s=b^l_s a b^s a b^r_s for every s<t.  The functions below filter A=4,5
words with B<=4 using only normalized-list collisions with w_s,w_r and the
unique one-a marker M=b^i a b^j.  These are necessary UD conditions, not a
complete UD test.
"""


def gaps(word):
    parts = word.split("a")
    if len(parts) < 3:
        return ()
    return tuple(len(x) for x in parts[1:-1])


def rank4_core_allowed(core, left, right):
    """A=4 core (u,v,w): w_u b^g w_w forbids v>=r_u+l_w."""
    u, v, w = core
    for s in range(5):
        for r in range(5):
            if u == s and w == r and v >= right[s] + left[r]:
                return False
    return True


def rank5_core_allowed(core, i, j, left, right):
    """A=5 core (u,v,w,x), avoiding all six orders of M,w_s,w_r."""
    u, v, w, x = core
    for s in range(5):
        for r in range(5):
            # M, w_s, w_r
            if v == s and x == r and u >= j + left[s] and w >= right[s] + left[r]:
                return False
            # M, w_r, w_s
            if v == r and x == s and u >= j + left[r] and w >= right[r] + left[s]:
                return False
            # w_s, M, w_r
            if u == s and x == r and v >= right[s] + i and w >= j + left[r]:
                return False
            # w_s, w_r, M
            if u == s and w == r and v >= right[s] + left[r] and x >= right[r] + i:
                return False
            # w_r, M, w_s
            if u == r and x == s and v >= right[r] + i and w >= j + left[s]:
                return False
            # w_r, w_s, M
            if u == r and w == s and v >= right[r] + left[s] and x >= right[s] + i:
                return False
    return True


def filter_low_tail(words, i, j, left, right):
    """Filter A=4,5 words with B<=4; t>=5 and arrays cover gaps 0,...,4."""
    if len(left) != 5 or len(right) != 5:
        raise ValueError("left/right must give the first five rank-two exteriors")
    kept, rejected = [], []
    for word in words:
        a = word.count("a")
        b = word.count("b")
        if b > 4 or a not in (4, 5):
            kept.append(word)
            continue
        core = gaps(word)
        ok = (rank4_core_allowed(core, left, right) if a == 4 else
              rank5_core_allowed(core, i, j, left, right))
        (kept if ok else rejected).append(word)
    return kept, rejected
