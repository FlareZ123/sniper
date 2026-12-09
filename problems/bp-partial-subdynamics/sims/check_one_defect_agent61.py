"""Finite diagnostics of the one-defect analytic constructions.

One dummy flag distinguishes the sole active all-zero assignment from an
inactive representative. Real identity dummy assignments are disjoint copies.
The literal m=0 reversible word is simulated, with all main/auxiliary inputs,
all valid and invalid clock encodings, and exact functional-map powers.
"""
from collections import Counter
from itertools import product


def power(f, n):
    out = list(range(len(f)))
    while n:
        if n & 1:
            out = [f[i] for i in out]
        f = [f[i] for i in f]
        n >>= 1
    return out


def test_map(states, step, L, u, expected_mu, expected_target):
    idx = {s: i for i, s in enumerate(states)}
    P = [idx[step(s)] for s in states]
    local = Counter(P)
    assert len(local) == len(states)-1
    assert Counter(local.values()) == {1: len(states)-2, 2: 1}
    F = power(P, L)
    assert all(F[F[i]] == F[i] for i in range(len(F)))
    profile = Counter(F)
    assert max(profile.values()) == expected_mu
    assert len(states)-len(profile) == u*(expected_mu-1)
    assert profile[idx[expected_target]] == expected_mu
    return len(states)


def count_case(p, mask):
    Q = 1 << (p+1)
    u, v = 11, 210
    assert v >= 2*Q
    # c,d,y,a,Z,b; d=0 is active, d=1 is an inactive representative.
    states = list(product(range(16), range(2), range(2), range(2), range(Q), range(2)))
    def R(z):
        return int(z >= Q//2 and (mask >> (z-Q//2)) & 1)
    def step(state):
        c,d,y,a,z,b = state
        if c >= u:
            return state
        c2 = (c+1) % u
        if d:
            return c2,d,y,a,z,b
        # A, U, B, U^-1, A, U, B^-1, U^-1.
        if c in (0,4): a ^= int(y == 0)
        elif c in (1,3,5,7): y ^= R(z)
        elif c in (2,6): b ^= a & y
        elif c == 8 and y == a == b == 0: z = (z+1) % Q
        elif c == u-1 and y == a == b == 0 and z == 1: z = 0
        return c2,d,y,a,z,b
    return test_map(states, step, u*v, u, Q+mask.bit_count(), (0,0,0,0,0,0))


def gap_case(r, truth, sharp=False):
    u = 11
    v = 210 if sharp else r
    D = 1 << (r-1).bit_length()
    states = list(product(range(16),range(2),range(2),range(2),range(D)))
    def J(t, inv):
        if sharp:
            return r-1 if t == r-2 else r-2 if t == r-1 else t
        return (t+(-1 if inv else 1))%r if t<r else t
    def H(t):
        if sharp:
            if 1 <= t < r-2: return t+1
            if t == r-2: return 0
            return t
        return 0 if t == 1 else t
    def step(state):
        c,d,y,a,t = state
        if c >= u: return state
        c2 = (c+1)%u
        if d: return c2,d,y,a,t
        if c in (0,4): a ^= int(y == 0)
        elif c in (1,3,5,7): y ^= truth
        elif c in (2,6) and a and y: t = J(t, c == 6)
        elif c == u-1 and y == a == 0: t = H(t)
        return c2,d,y,a,t
    want = r if truth else (r-1 if sharp else 2)
    return test_map(states, step, u*v, u, want, (0,0,0,0,0))


def main():
    cases = states = 0
    for p in range(4):
        for mask in range(1 << (1 << p)):
            states += count_case(p, mask)
            cases += 1
    print('counting predicates:', cases, 'full states:', states)
    cases = states = 0
    for r in (6,10,14,15,30):
        for truth in (0,1):
            states += gap_case(r, truth)
            cases += 1
    print('exponential-gap instances:', cases, 'full states:', states)
    cases = states = 0
    for r in range(3,18):
        for truth in (0,1):
            states += gap_case(r,truth,sharp=True)
            cases += 1
    print('sharp-threshold instances:', cases, 'full states:', states)
    print('PASS')

if __name__ == '__main__': main()
