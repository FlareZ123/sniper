#!/usr/bin/env python3
"""Regression of adaptive liminal-burning strategy; analytic proof is separate.
No external dependencies. Checks actual propagation distance and cumulative reveals.
"""
from itertools import combinations, islice
from math import comb
from random import Random
import argparse


def marker_size(k):
    r = 2
    while comb(r, r//2) < k:
        r += 1
    return r


def mask(items):
    return sum(1 << x for x in items)


def rainbow_2_to_dminus1(coords):
    d = len(coords)
    assert d >= 3
    if d == 3:
        return [mask(coords[:2])]
    if d == 4:
        return [mask(coords[:2]), mask(coords[1:])]
    u, v = coords[-2:]
    return [mask((u, v))] + [a | (1 << v) for a in rainbow_2_to_dminus1(coords[:-2])] + [mask(coords[:-1])]


def filler_family(coords):
    m = len(coords)
    assert m >= 2
    if m == 2:
        return []
    if m == 3:
        return [1 << coords[0]]
    return [1 << coords[0]] + rainbow_2_to_dminus1(coords[1:])


def play(k, n, seed, first_leaf, policy):
    rng = Random(seed)
    r = marker_size(k)
    s = r//2
    L = n-r-2
    assert n >= max(7, k+2*r-2)
    V = (1 << n)-1
    star = [0] + [1 << i for i in range(k-1)]
    origin = rng.choice(star[1:]) if first_leaf else 0
    revealed = {a ^ origin for a in star}
    sources = [(1, 0)]
    x0 = (origin.bit_length()-1) if first_leaf else n-1
    x = None
    excluded = set()
    middle = None
    used = set()
    core = pool = None
    old_count = 0
    count = 0

    def unburned(a, t):
        return all((a ^ b).bit_count() > t-u for u,b in sources)

    for t in range(2, n-1):
        if t == 2:
            ground = [i for i in range(n) if i != x0]
            # All new pairs avoid the old initial pairs (if any).
            batch = [mask(c) for c in islice(combinations(ground,2),k)]
        elif t <= s+1:
            free = [i for i in range(n) if i != x and i not in excluded]
            batch = [(1 << x) | mask(c) for c in islice(combinations(free,t-1),k)]
        elif t <= L:
            if middle is None:
                free = [i for i in range(n) if i != x and i not in excluded]
                marker, filler = free[:r],free[r:]
                P = [mask(c) for c in islice(combinations(marker,s),k)]
                F = filler_family(filler)
                assert [z.bit_count() for z in F] == list(range(1,len(filler)-1))
                assert all(a & b != a and a & b != b for a,b in combinations(F,2))
                middle = P,F
            P,F = middle
            batch = [(1 << x) | p | F[t-s-2] for p in P]
        elif t <= n-3:
            if core is None:
                free = [i for i in range(n) if i != x]
                core,pool = free[:r-1],free[r-1:]
            q = n-1-t
            vs = [v for v in pool if v not in used][:k]
            batch = [V ^ ((1 << x) | mask(core[:q-1]) | (1 << v)) for v in vs]
        else:
            batch = [V ^ (1 << j) for j in range(k)]
        assert len(batch) == len(set(batch)) == k, (k,n,t,len(batch))
        assert all(a not in revealed for a in batch), (k,n,t,'old batch')
        assert all(unburned(a,t) for a in batch), (k,n,t,'burned batch')
        assert all(a.bit_count()==(t if t<n-2 else n-1) for a in batch)
        revealed.update(batch)
        eligible = [a for a in revealed if unburned(a,t)]
        assert eligible
        old = [a for a in eligible if a not in batch]
        if policy == 'old' and old:
            chosen = rng.choice(old)
        elif policy == 'new':
            chosen = rng.choice(batch)
        else:
            chosen = rng.choice(eligible)
        old_count += chosen not in batch
        if t == 2:
            assert chosen.bit_count() == 2
            coords = [i for i in range(n) if chosen >> i & 1]
            x = rng.choice(coords)
            excluded.add(next(i for i in coords if i != x))
        elif t <= s+1:
            if chosen in batch:
                candidates = [i for i in range(n) if i != x and chosen >> i & 1 and i not in excluded]
            else:
                candidates = [i for i in range(n) if i != x and i not in excluded]
            excluded.add(rng.choice(candidates))
        elif L < t <= n-3:
            if chosen in batch:
                comp = V ^ chosen
                v, = [v for v in pool if comp >> v & 1]
                assert v not in used
                used.add(v)
        sources.append((t,chosen))
        count += len(batch)
        if t < n-2:
            assert chosen.bit_count() <= t
    assert V not in revealed
    assert unburned(V,n-2), (k,n,'full vertex burned')
    return count,old_count


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-k',type=int,default=80)
    ap.add_argument('--seeds',type=int,default=3)
    args=ap.parse_args()
    cases=vertices=olds=0
    for k in range(2,args.max_k+1):
        n0=max(7,k+2*marker_size(k)-2)
        for n in (n0,n0+1,n0+5):
            for leaf in (False,True):
                for policy in ('new','old','random'):
                    for seed in range(args.seeds):
                        c,o=play(k,n,seed,leaf,policy)
                        cases+=1;vertices+=c;olds+=o
    print(f'PASS: {cases} games; {vertices} batch members; {olds} old-source choices; k=2..{args.max_k}; seeds=0..{args.seeds-1}.')


if __name__=='__main__':
    main()
