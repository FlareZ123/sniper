#!/usr/bin/env python3
"""Independent exact closure verifier for 3-expression two-color certificates.

No search or heuristic pruning. A certificate can be any finite simulation
invariant; it need not be reachable. Every asserted transition is checked.
"""
from dataclasses import dataclass
from functools import lru_cache
from itertools import permutations
import argparse
import time

PERMS = tuple(permutations(range(3)))
USED, GOOD = 0x333, 0xccc

@dataclass(frozen=True)
class State:
    n: tuple
    d: tuple
    e: int
    t: int
    p: tuple


def bit(i, j):
    return {(0, 1): 1, (0, 2): 2, (1, 2): 4}[tuple(sorted((i, j)))]


def kinds(s):
    return tuple((s.n[i] > 0) + 2 * bool(s.t & (1 << i)) for i in range(3))


def transform_word(w, perm):
    return sum(((w >> (4*i)) & 15) << (4*perm[i]) for i in range(3))


WORD_PERM = tuple(tuple(transform_word(w, p) for w in range(4096)) for p in PERMS)


def permute_state(s, pidx):
    p = PERMS[pidx]
    n, d = [0]*3, [0]*3
    for i in range(3):
        n[p[i]], d[p[i]] = s.n[i], s.d[i]
    e = sum(bit(p[i], p[j]) for i in range(3) for j in range(i+1, 3) if s.e & bit(i, j))
    t = sum(1 << p[i] for i in range(3) if s.t & (1 << i))
    return State(tuple(n), tuple(d), e, t, tuple(sorted(WORD_PERM[pidx][w] for w in s.p)))


def down(w):
    mask, sub = 0, w
    while True:
        mask |= 1 << sub
        if sub == 0:
            return mask
        sub = (sub-1) & w


DOWN = tuple(down(w) for w in range(4096))


def read_certificate(path, restricted):
    with open(path) as f:
        D, closed, nstate = map(int, f.readline().split())
        assert D >= 1 and closed in (0, 1)
        states = []
        for line in f:
            x = list(map(int, line.split()))
            n, d, e = tuple(x[:3]), tuple(x[3:6]), x[6]
            t = x[7] if restricted else sum(1 << i for i in range(3) if n[i])
            off = 8 if restricted else 7
            p = tuple(x[off+1:])
            assert len(p) == x[off] and p and len(p) == len(set(p))
            assert all(0 <= z <= D for z in n+d) and 0 <= e < 8 and 0 <= t < 8
            assert all((t & (1 << i)) or d[i] == D for i in range(3))
            for w in p:
                assert 0 <= w < 4096
                for i in range(3):
                    used = (w >> (4*i)) & 3
                    good = (w >> (4*i+2)) & 3
                    assert bool(used) == bool(n[i])
                    assert (t & (1 << i)) or good == 3
            s = State(n, d, e, t, p)
            assert any(kinds(s))
            assert all((kinds(s)[i] and kinds(s)[j]) or not e & bit(i, j)
                       for i in range(3) for j in range(i+1, 3))
            assert min(d) < D or any(w & GOOD == GOOD for w in p), ('bad certificate state', s)
            states.append(s)
        assert len(states) == nstate
    return D, bool(closed), states


def verify(path, restricted=False):
    D, closed, states = read_certificate(path, restricted)
    orbits = set(permute_state(s, j) for s in states for j in range(6))
    by_kind = {}
    for s in orbits:
        by_kind.setdefault(kinds(s), []).append((s, sum(1 << w for w in s.p)))

    @lru_cache(None)
    def eligible(n, d, e, t):
        key = tuple((n[i] > 0) + 2 * bool(t & (1 << i)) for i in range(3))
        masks = {m for s, m in by_kind.get(key, ()) if not s.e & ~e
                 and all(a >= b for a, b in zip(s.n+s.d, n+d))}
        # Removing duplicate/superset masks is optional; no transition is skipped.
        return tuple(sorted(masks, key=int.bit_count))

    checks = 0
    def covered(n, d, e, t, raw):
        nonlocal checks
        checks += 1
        m = 0
        for w in raw:
            m |= DOWN[w]
        if not any(a & m == a for a in eligible(n, d, e, t)):
            raise AssertionError(('uncovered transition', n, d, e, t, tuple(raw)))

    # The leaf states are direct truth tables, not taken from generator code.
    if restricted:
        covered((1,0,0), (D,D,D), 0, 0, (0xccd, 0xcce))
        covered((0,0,0), (0,D,D), 0, 1, (0xcc0,))
    else:
        covered((1,0,0), (0,D,D), 0, 1, (0xcc5,0xcca) if closed else (0xcc1,0xcc2))

    def relabel(s, i, j):
        n, d = list(s.n), list(s.d)
        n[j], n[i] = min(D,n[i]+n[j]), 0
        d[j], d[i] = min(d[i],d[j]), D
        t = s.t
        if t & (1 << i): t |= 1 << j
        t &= ~(1 << i)
        k = 3-i-j
        e = bit(j,k) if s.e & (bit(j,k)|bit(i,k)) else 0
        raw = []
        for w in s.p:
            u = [(w >> (4*h)) & 3 for h in range(3)]
            g = [(w >> (4*h+2)) & 3 for h in range(3)]
            u[j] |= u[i]; u[i] = 0
            g[j] &= g[i]; g[i] = 3
            raw.append(sum((u[h]+4*g[h]) << (4*h) for h in range(3)))
        covered(tuple(n), tuple(d), e, t, raw)

    def join(s, i, j):
        d = list(s.d)
        d[i], d[j] = min(D,d[i]+s.n[j]), min(D,d[j]+s.n[i])
        raw = []
        for w in s.p:
            u_i, u_j = (w >> (4*i)) & 3, (w >> (4*j)) & 3
            raw.append(w | (u_j << (4*i+2)) | (u_i << (4*j+2)))
        covered(s.n, tuple(d), s.e|bit(i,j), s.t, raw)

    def union(a,b):
        n = tuple(min(D,x+y) for x,y in zip(a.n,b.n))
        d = tuple(min(x,y) for x,y in zip(a.d,b.d))
        covered(n,d,a.e|b.e,a.t|b.t,(((x|y)&USED)|((x&y)&GOOD) for x in a.p for y in b.p))

    # Checking relative label permutations suffices by equivariance.
    rotated = [tuple(set(permute_state(s,j) for j in range(6))) for s in states]
    start = time.monotonic()
    for ai,a in enumerate(states):
        ks = kinds(a)
        for i in range(3):
            if not ks[i]: continue
            for j in range(3):
                if i == j: continue
                relabel(a,i,j)
                if i < j and ks[j] and not a.e & bit(i,j):
                    if not restricted or (a.n[i] and a.t & (1<<j)) or (a.n[j] and a.t & (1<<i)):
                        join(a,i,j)
        for bj in range(ai+1):
            for b in rotated[bj]:
                union(a,b)
        if ai % 100 == 99:
            print('checked', ai+1, '/', len(states), 'transitions', checks, flush=True)
    print('PASS', dict(threshold=D, closed=closed, restricted=restricted, states=len(states),
                       orbits=len(orbits), transitions=checks, seconds=round(time.monotonic()-start,2)))


if __name__ == '__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('certificate')
    parser.add_argument('--restricted',action='store_true')
    args=parser.parse_args()
    verify(args.certificate,args.restricted)
