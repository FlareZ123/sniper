#!/usr/bin/env python3
"""Exact one-toggle orbit matching. Agent 70, 2026-12-15.

No numeric linear algebra is needed by the algorithm. The proof of existence
uses the invertible invariant-space Clifford operator in the manuscript.
The finite diagnostics test actual admissibility, matching and reversibility.
"""
from collections import deque
from functools import lru_cache
from itertools import permutations, product
import argparse
import random


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def image(p, mask):
    return sum(1 << p[i] for i in bits(mask))


def parity_on(p, mask):
    """Parity of the permutation induced on the invariant negative set."""
    seq = [p[i] for i in bits(mask)]
    return sum(x > y for i, x in enumerate(seq) for y in seq[i+1:]) % 2


def compose(p, q):
    return tuple(p[q[i]] for i in range(len(p)))


def group_generated(n, gens):
    identity = tuple(range(n))
    seen = {identity}
    todo = [identity]
    while todo:
        p = todo.pop()
        for q in gens:
            z = compose(p, q)
            if z not in seen:
                seen.add(z)
                todo.append(z)
    return tuple(sorted(seen))


def orbit_rep(group, mask):
    return min(image(p, mask) for p in group)


def admissible(d, e, group, mask):
    forced = ((1 << e) - 1) << d
    return all(not parity_on(p, mask | forced)
               for p in group if image(p, mask) == mask)


@lru_cache(maxsize=16384)
def matching(d, e, group):
    """Canonical matching dictionary, returned as immutable sorted pairs.

    Token indices 0..d-1 are optional, d..d+e-1 forced negative.
    Group must be the full finite image of the relevant skeleton automorphisms,
    acting separately on these two token sets. It can contain the identity only.
    """
    assert d > 0
    assert group
    assert all(len(p) == d+e and set(p[:d]) == set(range(d))
               and set(p[d:]) == set(range(d, d+e)) for p in group)
    representatives = sorted({orbit_rep(group, s) for s in range(1 << d)})
    valid = {s for s in representatives if admissible(d, e, group, s)}
    positives = sorted(s for s in valid if (s.bit_count()+e) % 2 == 0)
    negatives = valid - set(positives)
    assert len(positives) == len(negatives)
    neighbors = {}
    for s in positives:
        neighbors[s] = sorted({orbit_rep(group, s ^ (1 << i))
                               for i in range(d)} & negatives)
    # Deterministic BFS augmenting paths. mate is symmetric.
    mate = {}
    for source in positives:
        assert source not in mate
        queue = deque([source])
        prev = {source: None}
        end = None
        while queue and end is None:
            x = queue.popleft()
            for y in neighbors[x]:
                if y in prev:
                    continue
                prev[y] = x
                if y not in mate:
                    end = y
                    break
                z = mate[y]
                if z not in prev:
                    prev[z] = y
                    queue.append(z)
        assert end is not None, (d, e, group, source, valid)
        y = end
        while True:
            x = prev[y]
            old = mate.get(x)
            mate[x] = y
            mate[y] = x
            if old is None:
                break
            assert prev[x] == old
            y = old
    assert set(mate) == valid
    for s, t in mate.items():
        assert mate[t] == s
        assert (s.bit_count() - t.bit_count()) % 2 == 1
        assert t in {orbit_rep(group, s ^ (1 << i)) for i in range(d)}
    return tuple(sorted(mate.items()))


def partner(d, e, group, mask):
    rep = orbit_rep(group, mask)
    assert admissible(d, e, group, rep)
    return dict(matching(d, e, group))[rep]


def optional_orbits(d, group):
    remaining=set(range(d))
    out=[]
    while remaining:
        i=min(remaining)
        O=tuple(sorted({p[i] for p in group}))
        assert set(O)<=remaining
        remaining.difference_update(O)
        out.append(O)
    return tuple(sorted(out,key=lambda O:(len(O),O)))


@lru_cache(maxsize=40000)
def restricted_partner(d,e,group,mask):
    """Match only inside the smallest optional-token H-orbit."""
    assert d>0
    mask=orbit_rep(group,mask)
    assert admissible(d,e,group,mask)
    O=optional_orbits(d,group)[0]
    omask=sum(1<<i for i in O)
    outside=mask & ~omask
    U=orbit_rep(group,outside)
    transport=next(p for p in group if image(p,outside)==U)
    V=image(transport,mask) & omask
    forced=tuple(bits(U))+tuple(range(d,d+e))
    idx={v:i for i,v in enumerate(O+forced)}
    K=tuple(sorted({tuple(idx[p[v]] for v in O+forced)
                    for p in group if image(p,U)==U}))
    vm=sum(1<<idx[v] for v in bits(V))
    if len(O)==1:
        # The distinguished token is fixed by K, so admissibility of the
        # two opposite states is identical; toggling reverses their signs.
        tm=vm^1
    else:
        tm=partner(len(O),len(forced),K,vm)
    T=U | sum(1<<O[i] for i in bits(tm))
    result=orbit_rep(group,T)
    assert admissible(d,e,group,result)
    assert orbit_rep(group,result&~omask)==U
    return result


def test_clifford_identity(d, e):
    """Check individual signed subset-basis actions over exact integers."""
    def action(s):
        return {s ^ (1 << i): (-1) ** ((s & ((1 << i)-1)).bit_count())
                for i in range(d)}
    forced = ((1 << e)-1) << d
    for m in range(1 << d):
        s = m | forced
        result = {}
        for t, a in action(s).items():
            for u, b in action(t).items():
                result[u] = result.get(u, 0) + a*b
        assert {k:v for k,v in result.items() if v} == {s:d}
    return 1 << d


def all_subgroups(n, split):
    """Exhaustive subgroup lattice of S_split x S_(n-split), small n."""
    allp = [tuple(a)+tuple(b) for a,b in product(
        permutations(range(split)), permutations(range(split,n)))]
    trivial = (tuple(range(n)),)
    groups = {trivial}
    queue = [trivial]
    while queue:
        h = queue.pop()
        for p in allp:
            if p in h:
                continue
            k = group_generated(n, h+(p,))
            if k not in groups:
                groups.add(k)
                queue.append(k)
    return sorted(groups)


def self_test(exhaustive_n=4, samples=250, max_tokens=8, seed=701215):
    rng = random.Random(seed)
    systems = 0
    pairs = 0
    clifford_states = 0
    twist_examples = 0
    restricted_pairs = 0
    singleton_orbit_systems = 0
    for n in range(1, max_tokens+1):
        for d in range(1,n+1):
            e = n-d
            clifford_states += test_clifford_identity(d,e)
            if n <= exhaustive_n:
                groups = all_subgroups(n,d)
            else:
                groups = set()
                for _ in range(max(1, samples // max_tokens)):
                    gens = []
                    for __ in range(rng.randint(0,3)):
                        a = list(range(d))
                        b = list(range(d,n))
                        rng.shuffle(a)
                        rng.shuffle(b)
                        gens.append(tuple(a+b))
                    # Avoid huge symmetric groups in the finite smoke test.
                    h = group_generated(n, tuple(gens))
                    if len(h) <= 10000:
                        groups.add(h)
            for h in groups:
                result = dict(matching(d,e,h))
                systems += 1
                pairs += len(result)//2
                O=optional_orbits(d,h)[0]
                singleton_orbit_systems += len(O)==1
                for m in result:
                    t=restricted_partner(d,e,h,m)
                    assert restricted_partner(d,e,h,t)==m
                    assert t in {orbit_rep(h,m^(1<<i)) for i in O}
                    restricted_pairs+=1
                    neg = m | (((1<<e)-1)<<d)
                    for p in h:
                        if image(p,m)==m and parity_on(p,m) and not parity_on(p,neg):
                            twist_examples += 1
                            break
    assert twist_examples > 0
    print("orbit systems", systems, "matched pairs", pairs,
          "Clifford basis states", clifford_states,
          "coupled-parity examples", twist_examples,
          "restricted pairs", restricted_pairs//2,
          "singleton-orbit systems", singleton_orbit_systems, "PASS")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--exhaustive-n", type=int, default=4)
    ap.add_argument("--samples", type=int, default=250)
    ap.add_argument("--max-tokens", type=int, default=8)
    args = ap.parse_args()
    self_test(args.exhaustive_n,args.samples,args.max_tokens)
