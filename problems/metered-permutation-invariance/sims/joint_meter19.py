#!/usr/bin/env python3
"""Exact packed classical patterns and terminal-factor enumeration.
All schedules are fixed sets of active previous indices at each arrival.
No external libraries. Run --max-m 5 for quick exhaustive tests.
"""
from collections import Counter
from itertools import permutations, product, combinations
from math import comb
import argparse
import random


def meter(m, t):
    return tuple(tuple(range(max(0, j-t), j)) for j in range(m))


def trace(word, schedule):
    out = []
    for j, a in enumerate(word):
        occ = {out[i] for i in schedule[j]}
        x = a
        while x in occ:
            x += 1
        out.append(x)
    return tuple(out)


def classic(word):
    return trace(word, meter(len(word), len(word)))


def mask_at(word, schedules, n):
    return tuple(max(trace(word, s), default=0) <= n for s in schedules)


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def classic_count(r, N):
    if r == 0:
        return 1
    if N < r:
        return 0
    return (N-r+1)*(N+1)**(r-1)


def packed_patterns(m):
    """Unique canonical representative for each classical outcome rank/gap/preference pattern."""
    for gaps in product((1,2), repeat=m-1):
        c = [1]
        for g in gaps:
            c.append(c[-1]+g)
        idx = {x:i+1 for i,x in enumerate(c)}
        for out in permutations(c):
            prev = set()
            boxes = []
            for x in out:
                lo = x
                while lo-1 in prev:
                    lo -= 1
                boxes.append(range(lo,x+1))
                prev.add(x)
            for w in product(*boxes):
                # Classical trace follows from the boxes. Preferences are classical sites.
                P = max(idx[x] for x in w)
                assert all(g == 1 for g in gaps[P-1:])
                yield tuple(c), idx, out, w, P, gaps.count(2)


def packed_terms(m, schedules):
    """Mask -> multiplicities of (cutoff H, nonadjacent-gap count b)."""
    terms = {}
    for c, idx, co, w, P, b in packed_patterns(m):
        assert classic(w) == co
        outputs = [trace(w,s) for s in schedules]
        assert all(set(o) <= set(c) for o in outputs)
        maxima = [max(idx[x] for x in o) for o in outputs]
        for H in range(P,m+1):
            mask = tuple(q <= H for q in maxima)
            terms.setdefault(mask,Counter())[H,b] += 1
    return terms


def packed_eval(m, terms, n):
    ans = Counter()
    for mask, counts in terms.items():
        ans[mask] = sum(mult*(choose(n-m+1,b+1) if H == m else choose(n-H,b))
                        for (H,b),mult in counts.items())
    return +ans


def newton_coeffs(m, terms):
    """Coefficients in binom(n-m+1,j), j=0..m, with all entries nonnegative."""
    ans = {}
    for mask, counts in terms.items():
        a = [0]*(m+1)
        for (H,b),mult in counts.items():
            if H == m:
                a[b+1] += mult
            else:
                for j in range(b+1):
                    a[j] += mult*choose(m-1-H,b-j)
        ans[mask] = a
    return ans


def restrict(schedule, I):
    return tuple(tuple(i for i in range(j) if I[i] in schedule[I[j]])
                 for j in range(len(I)))


def terminal_words(q, l):
    for w in product(range(1,l+1), repeat=q):
        if set(classic(w)) == set(range(1,q+1)):
            yield w


def terminal_terms(m, schedules):
    """Non-all-success mask -> multiplicities of (q,l), terminal component length and width."""
    terms = {}
    for q in range(2,m+1):
        for I in combinations(range(m),q):
            ss = [restrict(s,I) for s in schedules]
            for l in range(1,q):
                for w in terminal_words(q,l):
                    mask = mask_at(w,ss,l)
                    if not all(mask):
                        terms.setdefault(mask,Counter())[q,l] += 1
    return terms


def terminal_eval(m, terms, n):
    ans = Counter()
    for mask, counts in terms.items():
        ans[mask] = sum(mult*classic_count(m-q,n-l-1) for (q,l),mult in counts.items()
                        if n >= l)
    ans[tuple(True for _ in next(iter(terms),()))] += n**m - sum(ans.values())
    return +ans


def brute(m, schedules, n):
    return Counter(mask_at(w,schedules,n) for w in product(range(1,n+1),repeat=m))


def validate(m, schedules, limit):
    pts = packed_terms(m,schedules)
    nts = newton_coeffs(m,pts)
    tts = terminal_terms(m,schedules)
    alltrue = (True,)*len(schedules)
    tests = 0
    for n in range(1,limit+1):
        expected = brute(m,schedules,n)
        pa = packed_eval(m,pts,n)
        ta = terminal_eval(m,tts,n) if tts else Counter({alltrue:n**m})
        assert expected == pa == ta, (m,n,schedules,expected,pa,ta)
        if n >= m-1:
            na = Counter({mask:sum(c*choose(n-m+1,j) for j,c in enumerate(a))
                          for mask,a in nts.items()})
            assert +na == expected, (m,n,na,expected)
        tests += n**m
    for mask,a in nts.items():
        assert all(c>=0 for c in a)
        if mask == alltrue:
            assert a[m] == __import__('math').factorial(m)
        else:
            assert not any(a[m-1:])
            cts = tts[mask]
            qmin = min(q for q,l in cts)
            degree = m-qmin
            leading_count = sum(v for (q,l),v in cts.items() if q == qmin)
            assert max(j for j,c in enumerate(a) if c) == degree
            assert a[degree] == leading_count*__import__('math').factorial(degree)
            if m >= 2:
                pair_count = sum(tuple(i not in s[j] for s in schedules)==mask
                                 for i in range(m) for j in range(i+1,m))
                assert a[m-2] == pair_count*__import__('math').factorial(m-2)
    return tests


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--max-m',type=int,default=5)
    p.add_argument('--max-n',type=int,default=7)
    args=p.parse_args()
    total=0
    rng=random.Random(1934200)
    for m in range(1,args.max_m+1):
        families=[tuple(meter(m,t) for t in range(m))]
        for _ in range(3):
            families.append(tuple(tuple(tuple(i for i in range(j) if rng.getrandbits(1))
                                        for j in range(m)) for _ in range(3)))
        for ss in families:
            total += validate(m,ss,args.max_n)
        print('m',m,'PASS',len(families),'families',flush=True)
    print('PASS exhaustive words/schedule-families',total)

if __name__=='__main__':
    main()
