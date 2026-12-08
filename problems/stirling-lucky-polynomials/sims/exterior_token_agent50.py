#!/usr/bin/env python3
"""Exact diagnostic for the exterior-block token injection (Agent 50).
Only standard library. The all-order proof is analytic; this is not a premise.
Counts all allowed histories, not just distinct words, for every entry state.
"""
from collections import defaultdict
from itertools import product
import argparse
import random


def carries(c):
    q = [0]
    for x in c + (0,) * len(c):
        q.append(max(0, q[-1] + x - 1))
    return q


def cutoff(q, n):
    return max(i for i in range(n + 1) if q[i] == 0)


def moves(c, q, z):
    n = len(c)
    highest = max((i for i in range(1, n + 1) if c[i-1] == 1), default=0)
    for j in range(max(1, highest), n + 1):
        if c[j-1] != 2 and not (j == highest and c[j-1] == 1):
            continue
        b = j
        while q[b]:
            b += 1
        ext = b > n
        if not ext:
            if c[j-1] == 2 and q[j-1]:
                continue
            if c[j-1] == 1 and b != j:
                continue
        nxt = c[:j-1] + (c[j-1] - 1,) + c[j:]
        nq = carries(nxt)
        nz = cutoff(nq, n)
        # A singleton that has opened externally cannot enter the closed prefix.
        if ext and 1 in nxt[z:nz]:
            continue
        yield j, b, nxt, nq, nz


def issue(c, q, a, b, tokens, next_id):
    """Issue new tokens in increasing matching downstep order."""
    tokens = dict(tokens)
    stack = []
    for j in range(a + 1, b + 1):
        v = c[j-1]
        if v == 2:
            stack.append(j)
        elif q[j-1] > 0:
            assert v == 0 and stack
            root = stack.pop()
            assert root not in tokens
            tokens[root] = (j, next_id)
            next_id += 1
        else:
            assert not stack and v in (0, 1)
    assert not stack
    return tokens, next_id


def initial(c):
    q = carries(c)
    n = len(c)
    z = cutoff(q, n)
    if any(c[j-1] == 1 and q[j] > 0 for j in range(1, z+1)):
        return None
    idle = sum(c[j-1] == 1 for j in range(1, z+1))
    p = sum(c) - q[n]
    if (p - idle) % 2:
        return None  # no allowed complete history
    tok, k = issue(c, q, 0, z, {}, 0)
    return q, z, tok, k, (p-idle)//2


def advance(c, q, z, tok, k, move):
    j, b, nxt, nq, nz = move
    t = None
    if b <= len(c) and c[j-1] == 2:
        assert tok[j][0] == b
        t = tok[j][1]
    if b > len(c) and nz > z:
        assert all(nq[i-1] + nxt[i-1] > 0 for i in range(z+1, nz+1))
        tok, k = issue(nxt, nq, z, nz, tok, k)
    return t, (nxt, nq, nz, tok, k)


def histories(c, q, z, tok, k, r, w=(), sig=(), labels=()):
    if not any(c):
        assert k == r and sorted(sig) == list(range(r))
        yield w, sig, labels
        return
    for move in moves(c, q, z):
        j, b, *_ = move
        t, state = advance(c, q, z, tok, k, move)
        yield from histories(*state, r, w+(b-j,), sig+(() if t is None else (t,)), labels+(j,))


def exhaustive(nmax):
    states = paths = groups = 0
    for n in range(1, nmax+1):
        sn = pn = gn = 0
        for c in product(range(3), repeat=n):
            ent = initial(c)
            if ent is None:
                continue
            sn += 1
            seen = {}
            for w, sig, lab in histories(c, *ent):
                key = (w, sig)
                assert key not in seen or seen[key] == lab, (c, w, sig, lab, seen[key])
                seen[key] = lab
                pn += 1
            gn += len(seen)
        states += sn; paths += pn; groups += gn
        print(f'n={n}: eligible_states={sn} paths={pn} signatures={gn}', flush=True)
    print(f'PASS total eligible_states={states} complete_paths={paths} signatures={groups}', flush=True)


def random_diagnostics(samples, seed):
    rng = random.Random(seed)
    completed = dead = transitions = 0
    for _ in range(samples):
        n = rng.randint(1, 50)
        # Pure states and root-only closed excursions have nontrivial large examples.
        c = tuple(rng.choice((0,2)) for _ in range(n))
        ent = initial(c)
        if ent is None:
            continue
        q,z,tok,k,r=ent
        sig=[]
        while any(c):
            ms=list(moves(c,q,z))
            if not ms:
                dead+=1
                break
            m=rng.choice(ms)
            t,(c,q,z,tok,k)=advance(c,q,z,tok,k,m)
            transitions+=1
            if t is not None:sig.append(t)
        else:
            assert k==r and sorted(sig)==list(range(r))
            completed+=1
    print(f'PASS random samples={samples} completed={completed} dead={dead} transitions={transitions} seed={seed}')


if __name__ == '__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--max',type=int,default=8)
    ap.add_argument('--random',type=int,default=1000)
    ap.add_argument('--seed',type=int,default=504168)
    a=ap.parse_args()
    exhaustive(a.max)
    random_diagnostics(a.random,a.seed)
