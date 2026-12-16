#!/usr/bin/env python3
"""Exact local obstruction tables; no graph search and no numerical-prime cutoff.

For common support, a present refining coordinate always preserves the state.
An absent refining coordinate preserves the actual trace, its own unordered
residue pair, and moves both grades by at most two. Enumerate the only unequal
states that these facts alone can leave. In degree five, a separated absent
prime excludes C1/M2 and M1/C3 globally, for either value of sigma.
"""
import itertools as it
import json


def partitions(d):
    out = []
    def rec(a):
        if len(a) == d:
            if max(a) > 0:
                out.append(a)
            return
        for x in range(max(a) + 2):
            rec(a + (x,))
    rec((0,))
    return tuple(out)


def states(d):
    return tuple((i, i) if k % 2 == 0 else (i, i + 1)
                 for k in range(2*d - 1) for i in [k//2 + 1])


def state_name(s):
    return ("C" if s[0] == s[1] else "M") + str(s[0])


def block_name(t):
    return "|".join("".join(str(i+1) for i, x in enumerate(t) if x == c)
                    for c in range(max(t)+1))


def candidates(d, step=2):
    return tuple((a, b) for a, b in it.combinations(states(d), 2)
                 if max(abs(x-y) for x, y in zip(a, b)) <= step
                 and not (set(a) & set(b))
                 and not (a[0] == a[1] and b[0] == b[1]))


def residue_pair(t, s):
    return sorted(t[i-1] for i in s)


def eligible(t, sigma):
    # Nonseparated: f1=f2. Separated projector: f3=f_sigma.
    return t[0] == t[1] or t[sigma-1] == t[2]


def table(d, sigma, separated_absent_exists=True):
    pairs = candidates(d)
    if separated_absent_exists:
        pairs = tuple(x for x in pairs if x not in
                      (((1, 1), (2, 3)), ((1, 2), (3, 3))))
    return {block_name(t): [state_name(a) + "/" + state_name(b)
                           for a, b in pairs
                           if residue_pair(t, a) == residue_pair(t, b)]
            for t in partitions(d) if eligible(t, sigma)}


def main():
    for d in range(3, 11):
        assert candidates(d, 1) == ()
        assert len(candidates(d)) == 3*d - 7
    all_tables = {}
    for sigma in (1, 2):
        tab = {t: p for t, p in table(5, sigma).items() if p}
        assert len(tab) == (9 if sigma == 1 else 10)
        top = {t: [p for p in ps if "5" in p or "M4" in p]
               for t, ps in tab.items()}
        top = {t: ps for t, ps in top.items() if ps}
        assert len(top) == (6 if sigma == 1 else 4)
        assert all(t.count("|") == 1 for t in top)
        all_tables[str(sigma)] = dict(all_changes=tab, top_changes=top)
    # The top-state conclusion needs no separated-absent assumption.
    for sigma in (1, 2):
        for t in partitions(5):
            if not eligible(t, sigma):
                continue
            for a, b in candidates(5):
                if max(a[1], b[1]) == 5 and residue_pair(t, a) == residue_pair(t, b):
                    assert max(t) == 1
    print(json.dumps(dict(degree=5, proper_types=51,
                         absent_eligible_types={str(s): sum(eligible(t, s) for t in partitions(5))
                                                for s in (1, 2)},
                         raw_state_pairs=[[state_name(a), state_name(b)] for a, b in candidates(5)],
                         tables=all_tables), sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
