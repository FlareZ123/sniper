#!/usr/bin/env python3
"""Exact all-horizon two-partition certificate, Agent58.
The analytic tail and Monge proof are in sorted-profile-mixtures-agent58.md.
No float arithmetic. With no arguments reproduce the completed maximal boxes.
With two arguments, test a new B,d box; a failure only refutes the sufficient test.
"""
import argparse
import collections
import itertools
from fractions import Fraction


def tail_cutoff(B, d):
    C = 128 * B**5 * d**4
    h = 2 * B * d
    while not (C * h**(2*d-2) * (B-1)**h < B**h
               and (h+1)**(2*d-2) * (B-1) <= h**(2*d-2) * B):
        h += 1
    return h


def sorted_pairs(k, l):
    v = [x for x in k if x for _ in range(x)]
    w = [y for y in l if y for _ in range(y)]
    assert len(v) == len(w)
    return tuple((x, y, n) for (x, y), n in
                 collections.Counter(zip(v, w)).items())


def build_profiles(B, d, cutoff):
    profiles = list(itertools.combinations_with_replacement(range(d+1), B))
    profiles.sort(key=lambda k: (sum(k), k))
    P = {}
    child = {}
    bym = collections.defaultdict(list)
    for k in profiles:
        m = sum(k)
        bym[m].append(k)
        child[k] = {x: tuple(sorted(k[:k.index(x)] + (x-1,) + k[k.index(x)+1:]))
                    for x in set(k) if x}
        if not m:
            P[k] = [B**h for h in range(cutoff+1)]
        else:
            c = collections.Counter(k)
            succ = [(n, P[child[k][x]]) for x, n in c.items() if x]
            a = [0] * (cutoff+1)
            I = c[0]
            for h in range(m-1, cutoff):
                a[h+1] = I*a[h] + sum(n*v[h] for n, v in succ)
            P[k] = a
    return P, child, bym


def exact_check(B, d, progress=False):
    if B < 3 or d < 2:
        raise ValueError("use B>=3,d>=2; smaller cases are analytic")
    cutoff = tail_cutoff(B, d)
    P, child, bym = build_profiles(B, d, cutoff)
    cnt = pairs = nontrivial = exact_fallback = max_terms = 0
    for m, ks in bym.items():
        if m == 0:
            continue
        for k, l in itertools.combinations(ks, 2):
            pairs += 1
            pair = sorted_pairs(k, l)
            I, J = k.count(0), l.count(0)
            if I + J:
                pair += ((0, 0, 1),)
            max_terms = max(max_terms, len(pair))
            for h in range(m, cutoff):
                R, S = P[k][h+1], P[l][h+1]
                nums = []
                neg = False
                for x, y, n in pair:
                    if x == 0:
                        u, v = P[k][h]*S, P[l][h]*R
                        z = (v-u)*(I*u-J*v)
                        den = max(u, v) if z >= 0 else min(u, v)
                    else:
                        u = P[child[k][x]][h]*S
                        v = P[child[l][y]][h]*R
                        z = n*(v-u)*(y*u-x*v)
                        den = x*y*(max(u, v) if z >= 0 else min(u, v))
                    assert den > 0
                    if z:
                        nums.append((z, den))
                        neg |= z < 0
                cnt += 1
                if neg:
                    nontrivial += 1
                    # Exact sum with common positive factor R*S removed.
                    # Floors are downward, including negative numerators.
                    if sum(z//den for z, den in nums) >= 0:
                        continue
                    exact_fallback += 1
                    total = sum((Fraction(z, den) for z, den in nums), Fraction(0))
                    if total < 0:
                        raise AssertionError((B, d, k, l, h, total))
        if progress:
            print("PROGRESS", B, d, m, cnt, flush=True)
    return dict(B=B, d=d, cutoff=cutoff, profiles=len(P), pairs=pairs,
                checks=cnt, nontrivial=nontrivial,
                exact_fallback=exact_fallback, max_terms=max_terms)


SUITE = [(3,14), (4,6), (5,5), (6,4), (7,3), (8,3), (9,2)]
EXPECTED = [(443,680,7662,3233364), (260,210,1191,295368),
            (290,252,1702,472305), (294,210,1191,335862),
            (269,120,390,100815), (320,165,680,209440),
            (252,55,70,17010)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("B", type=int, nargs="?")
    parser.add_argument("d", type=int, nargs="?")
    parser.add_argument("--progress", action="store_true")
    args = parser.parse_args()
    if (args.B is None) != (args.d is None):
        parser.error("provide both B and d, or neither")
    if args.B is not None:
        print("PASS", exact_check(args.B, args.d, args.progress), flush=True)
        return
    total = 0
    for (B, d), expected in zip(SUITE, EXPECTED):
        result = exact_check(B, d, args.progress)
        assert tuple(result[k] for k in ("cutoff", "profiles", "pairs", "checks")) == expected
        total += result["checks"]
        print("PASS", result, flush=True)
    assert total == 4664164
    print("ALL PASS", total, "finite comparisons; analytic tail applies", flush=True)


if __name__ == "__main__":
    main()
