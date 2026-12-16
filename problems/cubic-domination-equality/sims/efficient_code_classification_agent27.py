#!/usr/bin/env python3
"""Finite local replay for the efficient-code cubic equality classification.

Only cycles of length <=13 and four-position external windows are enumerated.
No external libraries, random choices, or graph-isomorphism assumptions.
"""
from collections import Counter
from itertools import product


def state(word, mask):
    """Return (selected multiplicities, critical labels, cardinality), or None."""
    n = len(word)
    selected, critical = Counter(), set()
    for i, a in enumerate(word):
        x = (mask >> i) & 1
        b = ((mask >> ((i-1) % n)) & 1) + ((mask >> ((i+1) % n)) & 1)
        if b > 1+x:
            return None
        if x:
            selected[a] += 1
        if b == 1+x:
            critical.add(a)
    if any(v > 2-int(a in critical) for a, v in selected.items()):
        return None
    return selected, critical, mask.bit_count()


def positive(*states):
    selected, critical, size = Counter(), set(), 0
    for s, r, m in states:
        selected.update(s)
        critical.update(r)
        size += m
    return size > len(critical) and all(v <= 2-int(a in critical)
                                         for a,v in selected.items())


def tilings(n):
    if n == 0:
        yield ()
    for d in (1, 2):
        if n >= d:
            for t in tilings(n-d):
                yield (d,) + t


def cycle_words(n):
    """Canonical overcover of words starting with two distinct doublets."""
    for rest in tilings(n-4):
        t = (2,2) + rest
        dlabels = {i:j for j,i in enumerate(i for i,d in enumerate(t) if d==2)}
        k = len(dlabels)
        red = {dlabels[i] for i,d in enumerate(t) if d==2 and
               (t[(i-1)%len(t)]==2 or t[(i+1)%len(t)]==2)}
        singletons = t.count(1)

        def assignments(j, used, labels):
            if j < singletons:
                for a in range(k):
                    if a not in used:
                        yield from assignments(j+1,used|{a},labels+(a,))
                # A singleton not belonging to a doublet in this cycle has a
                # distinct new label, determined by its singleton index.
                yield from assignments(j+1,used,labels+(k+j,))
                return
            if n >= 8 and not red <= used:
                return
            word = []
            it = iter(labels)
            for i,d in enumerate(t):
                word.extend([dlabels[i]]*2 if d==2 else [next(it)])
            if any(word[i]==word[(i+h)%n] for i in range(n) for h in (2,3)):
                return
            if n >= 8:
                for a in red:
                    p = [i for i,x in enumerate(word) if x==a]
                    assert len(p)==3
                    gaps = sorted((p[(j+1)%3]-p[j])%n for j in range(3))
                    if gaps[0]!=1 or not (4<=gaps[1]<=6 and 4<=gaps[2]<=6):
                        return
            yield tuple(word)

        yield from assignments(0,set(),())


def cycle_states(word):
    return [s for mask in range(1<<len(word)) if (s:=state(word,mask)) is not None]


def external_windows(word):
    """Window anchored at the external singleton of label 0."""
    counts = Counter(word)
    k = len(counts)
    assert set(counts) == set(range(k)) and counts[0] == 2
    seen = set()
    for tail in product(range(1,k+3),repeat=3):
        w = (0,) + tail
        if any(w[i]==w[j] for i in range(4) for j in range(i+2,4)):
            continue
        if any(c > 3 for c in (counts+Counter(w)).values()):
            continue
        new = {}
        w = tuple(a if a<k else new.setdefault(a,k+len(new)) for a in w)
        if w in seen:
            continue
        seen.add(w)
        s,r = Counter(w[1:3]), {w[0],w[3]}
        if any(v>2-int(a in r) for a,v in s.items()):
            continue
        yield w,(s,r,2)


def main():
    expected_counts = [0,1,2,3,0,1,9,40,45,15]
    expected_survivors = [(0,0,1,1,2),(0,0,1,1,2,3),
                          (0,0,1,1,2,2),(0,0,1,1,2,3,4)]
    survivors = []
    for n,expected in zip(range(4,14),expected_counts):
        words = list(cycle_words(n))
        assert len(words)==len(set(words))==expected
        bad = [w for w in words if not any(positive(s) for s in cycle_states(w))]
        survivors.extend(bad)
        print('cycle',n,'words',len(words),'survivors',len(bad))
    assert survivors==expected_survivors
    for w in survivors:
        ss = cycle_states(w)
        windows = list(external_windows(w))
        bad = [u for u,z in windows if not any(positive(s,z) for s in ss)]
        expected = [(0,1,2,3),(0,2,1,3)] if w==(0,0,1,1,2,2) else []
        assert bad==expected
        print('external',w,'windows',len(windows),'survivors',bad)
    print('PASS: all red-adjacent doublet cycles excluded by the local proof')


if __name__ == '__main__':
    main()
