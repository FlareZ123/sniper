#!/usr/bin/env python3
"""Exact certificate for primitive mountain returns and finite lower-tail ratios.

No numerical optimization or floating-point arithmetic enters the checks.
The profile moment inequality is the previously certified Agent21 L=15 case.
"""
from fractions import Fraction as Q
from itertools import permutations
from math import factorial, prod

M, U, R, L, G = 1000, 32, 6, 14, 64
D = 10**12
ALPHA = Q(451, 100)
BETA = Q(1229, 5000)
S0 = Q(8503, 2500)
LAM = Q(9, 4)
LOSS = Q(2)


def primitive(u, rmax=None):
    """P_u(q) = q/u! * product_{j=1}^{u-1}(j+(2u-2j-1)q)."""
    if rmax is None:
        rmax = u
    a = [0, 1]
    for j in range(1, u):
        b = [0] * min(len(a) + 1, rmax + 1)
        for r, v in enumerate(a):
            b[r] += j * v
            if r + 1 < len(b):
                b[r + 1] += (2*u-2*j-1) * v
        a = b
    return [Q(v, factorial(u)) for v in a]


def primitive_words(u):
    """Primitive Dyck words, independently of the product formula."""
    def go(a, b, w):
        if a == b == u:
            yield w
        if a < u:
            yield from go(a+1, b, w+(1,))
        if b < a and (b+1 < a or a == u):
            yield from go(a, b+1, w+(0,))
    yield from go(0, 0, ())


def brute(u):
    counts = [0]*(u+1)
    for w in primitive_words(u):
        for p in permutations(range(u)):
            jobs = []
            i = k = 0
            for up in w:
                if up:
                    v = p[i]; i += 1
                    k += not jobs or v < min(jobs)
                    jobs.extend([v,v])
                assert jobs
                jobs.remove(min(jobs))
            assert not jobs
            counts[k] += 1
    return [Q(v, factorial(u)) for v in counts]


def lower_exp(x, d=40):
    assert x >= 0
    s = t = Q(1)
    for i in range(1, d+1):
        t *= x/i; s += t
    return s


def upper_exp(x, d=40):
    assert 0 <= x < d+2
    return lower_exp(x,d) + x**(d+1)/factorial(d+1)/(1-x/Q(d+2))


def scaled_weights():
    """Round every positive coefficient DOWN to denominator D**r."""
    W = []
    fac = Q(1)
    for u in range(1,U+1):
        fac *= Q(M-u+1,M+2*u-2)
        p = [fac*v for v in primitive(u,R)]
        # Inherited exact A137 one-luck first-return lower bound.
        p[1] = max(p[1],Q(1,u)-Q(1,2*M))
        assert len(p) <= R+1 and all(v >= 0 for v in p)
        W.append([int(v*D**r) for r,v in enumerate(p)])
    return W


def exact_groups(W):
    """Packed polynomial recurrence B_l=B_(l-1)+sum_u W_u B_(l-2u).

    Coefficient of q^k is scaled by D**k.  No carry between digits:
    each unscaled block coefficient is <= 3^l, since at a state of
    order m>=M the total indexed gap count / mountain B count is
    (2m+1)/m<=3; the excursion weights are lower bounds on disjoint
    actual paths. Thus any coefficient in a nonnegative partial sum or
    product at lengths <= L*G and degrees <= G is < 2**bits.
    We also allow degrees up to G+R during a product before truncating.
    """
    maxlen = L*G
    bits = 2*maxlen + (G+R)*D.bit_length() + 8
    mask = (1 << bits)-1
    cut = (1 << (bits*(G+1)))-1
    poly = [sum(v << (bits*r) for r,v in enumerate(w)) for w in W]
    B = [1] + [0]*maxlen
    for l in range(1,maxlen+1):
        v = B[l-1]
        for u,w in enumerate(poly,1):
            if 2*u > l: break
            v += (w*B[l-2*u]) & cut
        B[l] = v & cut
    return [Q((B[L*r] >> (bits*r)) & mask, D**r) for r in range(G+1)]


def certificate():
    for u in range(1,8):
        assert primitive(u) == brute(u), u
    print('primitive Dyck queue polynomial: literal rank permutations u<=7 PASS', flush=True)
    B = exact_groups(scaled_weights())
    E = upper_exp(ALPHA)
    e_loss = lower_exp(LOSS)
    assert B[G] > E**G
    for r in range(G):
        assert B[r]*e_loss > E**r, r
    print('all 65 exact group masses PASS',flush=True)
    # The inherited exact profile has b=391/1000, t=1/30, lambda=9/4.
    # Tighten only the scalar log bounds, not the profile certificate.
    assert upper_exp(BETA) * Q(782,1000) < 1
    assert lower_exp(S0) > 30
    assert lower_exp(Q(694,1000)) > 2
    delta = BETA-(2*LAM+S0-ALPHA)/14
    assert delta == Q(1,280)
    C = 2*ALPHA+LOSS-S0
    # n>=4096 and n>=M+14(k-1) implies n>=14(k+1).
    assert M >= 28 and C >= Q(1,2)
    assert delta*4096 > C+6*Q(694,1000)
    # Lost further-luck count <=70 when n>=14(k+1).
    loss_k = (M-28+13)//14
    assert loss_k == 70
    C0 = (loss_k+2)*ALPHA + LOSS-S0
    assert C0 >= Q(1,2)
    assert 2**16 <= 100000 <= 2**17
    assert delta*100000 > C0+Q(17,2)*Q(694,1000)
    # Factor-two theorem. n>=23(k+1), n>=32768 => warmup feasible.
    assert Q(9,23)*32768 >= M-28
    delta3 = BETA-(3*LAM+S0-ALPHA)/23
    assert delta3 > 0
    assert delta3*32768 > C+Q(15,2)*Q(694,1000)
    print('log bounds, ratio 14 and factor-two ratio 23: exact scalar PASS',flush=True)


if __name__ == '__main__':
    certificate()
