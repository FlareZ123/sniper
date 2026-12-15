#!/usr/bin/env python3
"""Exact finite diagnostics for heterogeneous marked-component Palm charges.
Uses labelled ground masks, allowing repeated/unequal grounds and nested sets.
No external libraries. Does not replace the analytic Stein/rank estimates.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations
from random import Random


def run(grounds, p, rng):
    n = max(g.bit_length() for g in grounds)
    m = len(grounds)
    site = (1 << n) - 1
    us = [0] * (1 << m)
    for C in range(1, 1 << m):
        low = C & -C
        us[C] = us[C ^ low] | grounds[low.bit_length() - 1]

    def connected(C):
        reach = C & -C
        while True:
            new = reach
            for e in range(m):
                if C >> e & 1 and us[reach] & grounds[e]:
                    new |= 1 << e
            if new == reach:
                return reach == C
            reach = new

    def ext(T):
        return [e for e in range(m) if not T >> e & 1 and us[T] & grounds[e]]

    family = [C for C in range(1, 1 << m) if C.bit_count() <= 3 and connected(C)]
    theta = {T: rng.choice([Q(0), Q(1, 3), Q(1, 2), Q(1)]) for T in family}
    q = {T: p ** us[T].bit_count() for T in family}
    states = range(1 << n)
    prob = {A: p ** A.bit_count() * (1-p) ** (n-A.bit_count()) for A in states}
    assert sum(prob.values()) == 1

    def occ(C, A):
        return us[C] & A == us[C]

    def whole(T, A):
        return occ(T, A) and all(grounds[e] & A != grounds[e] for e in ext(T))

    wh = {T: [whole(T, A) for A in states] for T in family}
    mu = {T: theta[T] * sum(prob[A] for A in states if wh[T][A]) for T in family}
    counts = [0] * 5  # couplings, nested, overlap, disjoint, conditional identities
    D = Q(0)
    charges = Q(0)
    for T in family:
        if not mu[T]:
            continue
        U = us[T]
        outside = [i for i in range(n) if not U >> i & 1]
        inside = [i for i in range(n) if U >> i & 1]
        bb = [B for B in states if U & B == U]
        bp = {B: p ** (B ^ U).bit_count() * (1-p) ** (n-B.bit_count()) for B in bb}
        allowed = {C: bp[C] for C in bb if wh[T][C]}
        d = sum(allowed.values())
        assert d and mu[T] == theta[T] * q[T] * d
        # Shared independent uniforms: C conditional threshold <= p.
        joint = {(U, U): Q(1)}
        prefix = 0
        for i in outside:
            new = defaultdict(Q)
            b = 1 << i
            for (B, C), wt in joint.items():
                den = sum(w for A, w in allowed.items() if A & prefix == C & prefix)
                num = sum(w for A, w in allowed.items() if A & prefix == C & prefix and A & b)
                alpha = num / den
                assert 0 <= alpha <= p
                for B1, C1, factor in [(B|b,C|b,alpha), (B|b,C,p-alpha), (B,C,1-p)]:
                    if factor:
                        new[B1, C1] += wt * factor
            joint = new
            prefix |= b
        bm, cm = defaultdict(Q), defaultdict(Q)
        for (B, C), w in joint.items():
            assert C & B == C and wh[T][C]
            bm[B] += w
            cm[C] += w
        assert bm == bp and cm == {C: w/d for C, w in allowed.items()}
        counts[0] += 1
        # Original inside-U bits are independent of the shared uniforms.
        ap = {A: p ** A.bit_count() * (1-p) ** (len(inside)-A.bit_count())
              for A in states if A & U == A}
        abc = [(B ^ U | A, B, C, w * v) for (B, C), w in joint.items() for A, v in ap.items()]
        assert sum(w for _, _, _, w in abc) == 1
        D += mu[T] ** 2
        charges += mu[T] ** 2
        for S in family:
            if T == S or not theta[S]:
                continue
            actual = sum(w for A, B, C, w in abc if wh[S][A] != wh[S][C])
            D += mu[T] * theta[S] * actual
            if us[S] & U:
                # Actual components, even different-size nested sets, cannot overlap.
                assert not any(wh[S][C] for C in allowed)
                assert mu[T] * theta[S] * actual <= theta[T] * theta[S] * q[T] * q[S]
                charges += theta[T] * theta[S] * q[T] * q[S]
                counts[1 if S & T == S else 2] += 1
                continue
            charge = Q(0)
            for R in [S] + [S | 1 << e for e in ext(S)]:
                force = sum(w for A, B, C, w in abc if occ(R, B) and not occ(R, A))
                loss = sum(w for B, C, w in ((B,C,w) for (B,C),w in joint.items())
                           if occ(R, B) and not occ(R, C))
                V = us[R] & ~U
                # Independent disjoint avoidance, denominator cancellation.
                touch = [e for e in ext(T) if (grounds[e] & ~U) & V]
                rhs = sum(p ** (us[T|R|1<<e] & ~U).bit_count() for e in touch)
                assert d * loss <= rhs
                bound = theta[T]*theta[S]*sum(p ** us[T|R|1<<e].bit_count() for e in touch)
                if force:
                    assert us[R] & U and R & ~T and connected(R|T)
                    bound += theta[T]*theta[S]*p ** us[R|T].bit_count()
                for e in touch:
                    assert connected(T|R|1<<e) and e not in [i for i in range(m) if T>>i&1]
                assert mu[T]*theta[S]*(force+loss) <= bound
                charge += bound
                counts[4] += 1
            assert mu[T]*theta[S]*actual <= charge
            charges += charge
            counts[3] += 1
    assert D <= charges
    return counts


if __name__ == '__main__':
    rng = Random(130)
    systems = [[3, 6, 12, 24], [7, 7, 12, 24, 17], [1, 2, 4], [3, 5, 6], [3, 6, 12, 9], [7, 14, 28, 56]]
    for _ in range(90):
        n = rng.randrange(3, 7)
        systems.append([rng.randrange(1, 1<<n) for j in range(rng.randrange(2, 7))])
    totals = [0]*5
    for G in systems:
        for p in (Q(1, 3), Q(2, 5)):
            totals = [x+y for x,y in zip(totals, run(G,p,rng))]
    print('PASS', len(systems)*2, 'labelled systems;', *totals,
          'Palm couplings, nested, other overlaps, disjoint pairs, denominator charges')
