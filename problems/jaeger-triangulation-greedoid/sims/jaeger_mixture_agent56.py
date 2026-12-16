#!/usr/bin/env python3
"""Exact class-level diagnostic for the two-order Jaeger greedoid theorem.
All pairs up to n=5 (first order relabelled identity), all mixed subsets,
both signs of common height, and 900 seeded larger cases. No computational
premise of the analytic theorem.
"""
from itertools import permutations, product
from collections import Counter
import random

def mask(xs):
    return sum(1 << x for x in xs)

def subsets(x):
    s = x
    while True:
        yield s
        if not s:
            return
        s = (s - 1) & x

def bits(x):
    while x:
        b = x & -x
        yield b
        x ^= b

def active(order, mixed, reverse):
    out = []
    for i in (order[::-1] if reverse else order):
        out.append(i)
        if i not in mixed:
            break
    return tuple(out)

def bases(n, A, B, have_zero):
    all_d = mask(2*i for i in range(n))
    out = {all_d} if have_zero else set()
    for L, z in ((A, 2*n), (B, 2*n+1)):
        for j in range(len(L)):
            out.add(mask([z] + [2*i+1 for i in L[:j]] +
                         [2*i for i in range(n) if i not in L[:j+1]]))
    return out

def criterion(A, B, have_zero):
    if A == B:
        return True
    t = 0
    while t < min(len(A), len(B)) and A[t] == B[t]:
        t += 1
    assert t < min(len(A), len(B))
    return not set(A[t:]) & set(B[t:]) and (have_zero or t > 0)

def suffixes(L):
    return [mask(2*i for i in L[j:]) for j in range(len(L)+1)]

def construct(n, A, B, have_zero):
    t = 0
    while t < min(len(A), len(B)) and A[t] == B[t]:
        t += 1
    AA, BB = A[t:], B[t:]
    assert not set(AA) & set(BB)
    U = set(A) | set(B)
    R = set(range(n)) - U
    UA, UB = mask(2*i for i in A), mask(2*i for i in B)
    sa, sb = set(suffixes(A)), set(suffixes(B))
    F = {s for s in subsets(UA | UB)
         if s & UA in sa and s & UB in sb and (have_zero or s != (UA | UB))}
    for L, O, z in ((A, BB, 2*n), (B, AA, 2*n+1)):
        for a in range(len(L)):
            for b in range(len(L)-a):
                F.add(mask([z] + [2*i for i in O] + [2*i+1 for i in L[:a]] +
                           [2*i for i in L[len(L)-b:]]))
    return {f | r for f in F for r in subsets(mask(2*i for i in R))}

def check_greedoid(F, bs, n):
    assert 0 in F
    assert {f for f in F if f.bit_count() == n} == bs
    assert all(f.bit_count() <= n for f in F)
    for f in F:
        if f:
            assert any(f ^ b in F for b in bits(f))
    for f in F:
        for g in F:
            if f.bit_count() < g.bit_count():
                assert any(f | b in F for b in bits(g & ~f)), (f, g, F)

def no_sieve(bs, n):
    # Sound necessary sieve, not claimed complete for arbitrary families.
    F = [set() for _ in range(n+1)]
    for b in bs:
        for s in subsets(b):
            F[s.bit_count()].add(s)
    for j in range(n-1,-1,-1):
        for s in list(F[j]):
            if any(not any((s|e) in F[j+1] for e in bits(b & ~s)) for b in bs):
                F[j].remove(s)
    for j in range(1,n+1):
        for s in list(F[j]):
            if not any((s^e) in F[j-1] for e in bits(s)):
                F[j].remove(s)
    return F[n] != bs

def run(n, order, mixed, negative):
    A = active(tuple(range(n)), mixed, negative)
    B = active(tuple(order), mixed, negative)
    have_zero = negative
    bs = bases(n,A,B,have_zero)
    yes = criterion(A,B,have_zero)
    if yes:
        check_greedoid(construct(n,A,B,have_zero), bs, n)
    else:
        assert no_sieve(bs,n), (n,A,B,have_zero)
    return ('equal' if A==B else 'reverse' if yes else 'no')

def main():
    total=Counter()
    for n in range(2,6):
        counts=Counter()
        for negative in (True,False):
            for flags in product((False,True),repeat=n):
                if not negative and all(flags):
                    continue
                mixed={i for i,f in enumerate(flags) if f}
                for order in permutations(range(n)):
                    counts[run(n,order,mixed,negative)]+=1
        total.update(counts)
        print(n, dict(counts), flush=True)
    rng=random.Random(5605)
    for n in (6,7,8):
        counts=Counter()
        for _ in range(300):
            order=list(range(n));rng.shuffle(order)
            mixed={i for i in range(n) if rng.getrandbits(1)}
            negative=bool(rng.getrandbits(1)) or len(mixed)==n
            counts[run(n,order,mixed,negative)]+=1
        total.update(counts)
        print(n, dict(counts), flush=True)
    print('PASS',dict(total),sum(total.values()))

if __name__=='__main__':main()
