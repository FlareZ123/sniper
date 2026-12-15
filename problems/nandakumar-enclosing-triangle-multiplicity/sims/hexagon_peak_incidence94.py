"""Exhaustive incidence-only check of the two six-label short-arc patterns.

No trigonometric or perimeter claim is decided by this script.
"""
from itertools import permutations

def arc(word, a, b):
    i = word.index(a)
    out = []
    for k in range(1, len(word)):
        v = word[(i+k) % len(word)]
        if v == b:
            return set(out)
        out.append(v)
    raise AssertionError

def canonical(word):
    variants = []
    for exchange in (False, True):
        for flip in (False, True):
            w = tuple(reversed(word)) if flip else tuple(word)
            if exchange:
                w = tuple("B"+v[1:] if v[0]=="A" else "A"+v[1:]
                          if v[0]=="B" else v for v in w)
            # Ignore orientation of matched pair and names of two extra labels.
            w = tuple(v[0] if v[0] in "AB" else "X" for v in w)
            variants.extend(w[i:]+w[:i] for i in range(len(w)))
    return min(variants)

overlap = set()
disjoint = set()
for w in permutations(("A1","A2","B1","B2","C","D")):
    ia, ib = arc(w,"A1","A2"), arc(w,"B1","B2")
    A, B, extras = {"A1","A2"}, {"B1","B2"}, {"C","D"}
    # Both arcs contain exactly one foreign endpoint, no other labels.
    if len(ia & B)==1 and len(ib & A)==1 and not (ia|ib)&extras:
        overlap.add(canonical(w))
    # Neither contains a foreign endpoint, each contains an unmatched one.
    if not ia & B and not ib & A and ia & extras and ib & extras:
        disjoint.add(canonical(w))
assert overlap == {canonical(("A1","B1","A2","B2","C","D"))}, overlap
assert disjoint == {canonical(("A1","C","A2","B1","D","B2"))}, disjoint
print("720 directed labeled cyclic orders: both exact incidence types verified")
