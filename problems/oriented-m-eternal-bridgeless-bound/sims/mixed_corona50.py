#!/usr/bin/env python3
"""Exact equality-state game for mixed cycle windmill coronas.

Each block has m private directed triangles rooted at vertex 0; each private
pair is (a_j,b_j) at indices (2*j+1,2*j+2). The core is a directed cycle.
This checker tests the lower-bound equality k=M+ceil(t/2). It uses the
proved gap-ready necessity, but calculates all remaining local moves by
literal injective destinations, not by the three-pattern analytic strategy.
"""
from functools import lru_cache
from itertools import product
import argparse
import random


def low(m):
    return sum(1 << (2*j+1) for j in range(m))


def ready(m):
    return low(m) | 1


@lru_cache(None)
def normal_states(m):
    """All dominating normal local states, before checking the core arcs."""
    ans = []
    for bits in range(1 << m):
        a = 1
        for j in range(m):
            a |= 1 << (2*j+1+((bits >> j)&1))
        ans.append(a)
    # root empty: each a occupied and exactly one b occupied.
    ans += [low(m) | (1 << (2*j+2)) for j in range(m)]
    assert len(set(ans)) == len(ans)
    return tuple(ans)


@lru_cache(None)
def moves(m, old, inc, out):
    """Exact destination masks for one simultaneous step in one block."""
    if out and not old & 1:
        return frozenset()
    sources = [v for v in range(2*m+1) if old >> v & 1
               and not (out and v == 0)]
    choices = []
    for v in sources:
        if v == 0:
            choices.append([0]+[2*j+1 for j in range(m)])
        elif v % 2:
            choices.append([v,v+1])
        else:
            choices.append([v,0])
    ans = set()
    for dst in product(*choices):
        dst += (0,) if inc else ()
        if len(set(dst)) == len(dst):
            ans.add(sum(1 << v for v in dst))
    return frozenset(ans)


def candidates(ms):
    t = len(ms); h = t//2
    L = tuple(map(low,ms)); A = tuple(map(ready,ms))
    if t % 2 == 0:
        for p in (0,1):
            yield tuple(A[i] if i%2 == p else L[i] for i in range(t))
        return
    for x in range(t):
        y = (x+1)%t
        s = list(A)
        for j in range(1,h+1):
            i = (x+2*j)%t
            s[i] = L[i]
        yield tuple(s)
        # At most one unready in the unique 2-block gap, and its last root
        # must be occupied because it precedes a low block.
        for i in (x,y):
            for b in normal_states(ms[i]):
                if b == A[i] or (i == y and not b&1):
                    continue
                z = s.copy(); z[i] = b
                yield tuple(z)


def winning_equality(ms):
    t = len(ms)
    states = list(candidates(ms)); assert len(set(states)) == len(states)
    live = set(range(len(states)))
    needs = []
    for s in states:
        # The outgoing flux at any old low root is zero. Given two block
        # occupancies, local cardinality conservation determines all fluxes.
        pivot = next(i for i in range(t) if s[i] == low(ms[i]))
        succ = []
        for k,z in enumerate(states):
            inc = 0
            for a in range(1,t+1):
                i = (pivot+a)%t
                out = inc + s[i].bit_count()-z[i].bit_count()
                if out not in (0,1) or z[i] not in moves(ms[i],s[i],inc,out):
                    break
                inc = out
            else:
                if inc == 0:
                    succ.append(k)
        needs.append([frozenset(k for k in succ if states[k][i]>>v&1)
                      for i,m in enumerate(ms) for v in range(2*m+1)
                      if not s[i]>>v&1])
    while True:
        nxt = {k for k in live if all(live & n for n in needs[k])}
        if nxt == live:
            return bool(live), len(states), len(live)
        live = nxt


def predicted(ms):
    t = len(ms); S = {i for i,m in enumerate(ms) if m}
    return not S or (t%2 == 1 and any(S <= {i,(i+1)%t} for i in range(t)))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--max-binary',type=int,default=10)
    ap.add_argument('--max-ternary',type=int,default=6)
    ap.add_argument('--random',type=int,default=100)
    args = ap.parse_args()
    total = state_total = win_total = 0
    def check(ms):
        nonlocal total,state_total,win_total
        actual,states,wins = winning_equality(ms)
        assert actual == predicted(ms), (ms,actual,predicted(ms))
        total += 1; state_total += states; win_total += wins
    for t in range(3,args.max_binary+1):
        for ms in product(range(2),repeat=t):
            check(ms)
    for t in range(3,args.max_ternary+1):
        for ms in product(range(3),repeat=t):
            check(ms)
    rng = random.Random(50501215)
    for _ in range(args.random):
        t = rng.randrange(3,14)
        check(tuple(rng.randrange(4) for _ in range(t)))
    print(f'PASS: {total} multiplicity profiles; {state_total} equality states; {win_total} surviving states')

if __name__ == '__main__':
    main()
