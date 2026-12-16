#!/usr/bin/env python3
"""Exact diagnostics for the two-separator coNP-hardness and short tail tests.

Clauses are tuples of signed, one-based variable indices. The reduction uses
sparse deterministic transition tables, i.e. rows of 0/1 matrices with one 1.
No external dependency. The proof, not this finite diagnostic, establishes
complexity and the general rectangularity classification.
"""
from collections import deque
from fractions import Fraction
from itertools import product
from math import gcd, lcm, prod
import random


def first_primes(m):
    out = []
    for p in range(2, 8 * m * m + 1):
        if all(p % q for q in out if q * q <= p):
            out.append(p)
            if len(out) == m:
                return out
    if m == 0:
        return []
    raise AssertionError('elementary prime bound failed')


def bad_clauses(clauses, assignment):
    return sum(not any(assignment[abs(j)-1] == (j > 0) for j in c)
               for c in clauses)


def encode(primes, assignment):
    return prod(p for p, bit in zip(primes, assignment) if not bit)


def reduction(m, clauses):
    """Return primes, a-action, z-action, initial states, accepting flags."""
    ps = first_primes(m)
    a, z, starts, accept = [], [], [], []
    for clause in clauses:
        assert len(clause) <= 3 and all(1 <= abs(j) <= m for j in clause)
        mod = prod(ps[j-1] for j in sorted({abs(k) for k in clause}))
        off = len(a)
        starts.append(off)
        for seen in (0, 1):
            for r in range(mod):
                a.append(off + seen * mod + (r + 1) % mod)
                z.append(off + mod + r)
                false = all((r % ps[abs(j)-1] != 0) != (j > 0)
                            for j in clause)
                accept.append(int(not seen and false))
    off = len(a)
    starts.append(off)
    a.extend((off, off+1))
    z.extend((off+1, off+1))
    accept.extend((0, 1))
    return ps, a, z, starts, accept


def apply_power(states, action, k):
    states = list(states)
    while k:
        if k & 1:
            states = [action[i] for i in states]
        k >>= 1
        if k:
            action = [action[i] for i in action]
    return states


def value(model, a_count, z_count):
    _, a, z, starts, accept = model
    states = apply_power(starts, a, a_count)
    states = apply_power(states, z, z_count)
    return sum(accept[i] for i in states)


def verify_formula(m, clauses):
    model = reduction(m, clauses)
    ps, a, z, starts, acc = model
    n = len(a)
    assert len(set(a)) == n  # permutation
    assert all(z[z[i]] == z[i] and a[z[i]] == z[a[i]] for i in range(n))
    period = prod(ps)
    sat = False
    for bits in product((False, True), repeat=m):
        code = encode(ps, bits)
        assert tuple(code % p != 0 for p in ps) == bits
        assert value(model, code, 0) == bad_clauses(clauses, bits)
        sat |= bad_clauses(clauses, bits) == 0
    # Advance sparse deterministic states once per residue, rather than
    # exponentiating each residue from scratch.
    vals = []
    states = starts[:]
    for r in range(period):
        bits = tuple(r % p != 0 for p in ps)
        h0 = sum(acc[i] for i in states)
        h1 = sum(acc[z[i]] for i in states)
        assert h0 == bad_clauses(clauses, bits) and h1 == 1
        vals.append(h0)
        states = [a[i] for i in states]
    assert states == starts
    assert all(vals[r] == vals[-r % period] for r in range(period))
    assert (all(x >= 1 for x in vals)) == (not sat)
    # Literal cap-and-tail E comparisons on a representative grid. The
    # x-coordinate is already purely periodic and z is zero vs positive.
    for r in range(period):
        for zs in (0, 1):
            base = vals[r] if zs == 0 else 1
            for Z in range(zs, 2):
                tail = vals[r] if Z == 0 else 1
                assert (tail > base) == (zs == 0 and Z == 1 and vals[r] == 0)
    return period, n


def mm(A, B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]


def vm(v, A):
    return [sum(x*y for x,y in zip(v,col)) for col in zip(*A)]


def eye(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def power(A, k):
    R = eye(len(A))
    while k:
        if k & 1:
            R = mm(R, A)
        k >>= 1
        if k:
            A = mm(A, A)
    return R


def direct(A, B):
    n, m = len(A), len(B)
    return [list(row)+[0]*m for row in A]+[[0]*n+list(row) for row in B]


def dot(v, c):
    return sum(x*y for x,y in zip(v,c))


def short_witness(initial, actions, final):
    """Return an actual separating word, or None, using exact Q-span BFS."""
    pivots = {}
    queue = deque()

    def add(v, word):
        r = list(map(Fraction, v))
        for j, b in sorted(pivots.items()):
            if r[j]:
                t = r[j]
                r = [x-t*y for x,y in zip(r,b)]
        j = next((i for i,x in enumerate(r) if x), None)
        if j is None:
            return
        pivots[j] = [x/r[j] for x in r]
        queue.append((v,word))

    add(initial, ())
    while queue:
        v, word = queue.popleft()
        if dot(v, final):
            assert len(word) < len(initial)
            return word
        for i,A in enumerate(actions):
            add(vm(v,A), word+(i,))
    return None


def compare_short_tests(rng, trials=100):
    """Compare transformed span R/G tests to full support/residue grids."""
    checked = 0
    for _ in range(trials):
        # A common cyclic permutation and commuting powers, occasionally a
        # disjoint constant reset. All are deterministic and periodic.
        n = rng.randint(1,4)
        p = lcm(*range(1,n+1))
        shift = [[int(j == (i+1)%n) for j in range(n)] for i in range(n)]
        actions = [power(shift,rng.randrange(n)) for _ in range(2)]
        if rng.randrange(2):
            actions[0] = eye(n)
            actions[1] = [[int(j==0) for j in range(n)] for i in range(n)]
        b = [[rng.randrange(3) for _ in range(n)] for _ in range(2)]
        e = [[rng.randrange(3) for _ in range(n)] for _ in range(2)]
        L = [power(A,p+1) for A in actions]
        R = [power(A,2*p-1) for A in actions]
        Q = eye(n)
        for A in actions:
            Q = mm(Q,power(A,p))
        for s,t in product(range(2),repeat=2):
            rw = short_witness(b[s]+b[t], [direct(X,Y) for X,Y in zip(L,R)],
                               e[t]+[-v for v in e[s]])
            rbad = False
            for d in product(range(p+1),repeat=2):
                v,w = b[s],b[t]
                for i,k in enumerate(d):
                    v = vm(v,power(L[i],k))
                    w = vm(w,power(R[i],k))
                rbad |= dot(v,e[t]) != dot(w,e[s])
            assert (rw is not None) == rbad
            init = [x-y for x,y in zip(b[s],vm(b[s],Q))]
            gw = short_witness(init,actions,e[t])
            gbad = False
            for d in product(range(n+p),repeat=2):
                v = init
                for i,k in enumerate(d):
                    v = vm(v,power(actions[i],k))
                gbad |= bool(dot(v,e[t]))
            assert (gw is not None) == gbad
            checked += 2
    return checked


def main():
    rng = random.Random(33)
    named = [(1,[(1,),(-1,)]),(1,[(1,)]),(2,[(1,2),(-1,2),(1,-2),(-1,-2)]),
             (3,[(1,2,3),(-1,-2,-3)]),(1,[]),(1,[()])]
    formulas = named[:]
    for m in range(1,5):
        for _ in range(40):
            clauses = [tuple(rng.choice((-1,1))*rng.randint(1,m)
                             for _ in range(rng.randint(1,3)))
                       for _ in range(rng.randint(1,9))]
            formulas.append((m,clauses))
    residues = 0
    max_states = 0
    for m,clauses in formulas:
        r,n = verify_formula(m,clauses)
        residues += r
        max_states = max(max_states,n)
    print(f'{len(formulas)} formulas; {residues} literal residue comparisons; max {max_states} states')
    print(f'{compare_short_tests(rng)} exact R/G short-span versus exhaustive grid decisions')


if __name__ == '__main__':
    main()
