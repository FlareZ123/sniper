#!/usr/bin/env python3
"""Diagnostics for the all-length two-arm theorem (no finite premise)."""
from decimal import Decimal as D, localcontext
from itertools import product
from random import Random
from long_arm_periodic_agent46 import (
    add, sub, mul, shift, rev, S, R, arm_profiles, core_profiles, cyclo, divmonic,
)


def moments(cycle, arms, root):
    m = len(cycle)
    Q, H, V = core_profiles(arms)
    U = arm_profiles(cycle)[1]
    tau = root + sum(cycle) + sum(map(sum, arms))
    t = mul(Q, R(m))
    F = shift(add(sub([tau*x for x in t], mul(sub(Q, [1]), U)),
                  sub(V, mul(R(m), H))), 1)
    return F, tau, Q, U


def literal_columns(m, lens):
    n = m + 1 + sum(lens)
    adj = [0]*n
    def edge(a, b):
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    for a in range(m+1):
        edge(a, (a+1) % (m+1))
    j = m+1
    for a in lens:
        prev = 0
        for _ in range(a):
            edge(prev, j)
            prev, j = j, j+1
    cols = [[0]*(n+1) for _ in range(n)]
    for mask in range(1, 1 << n):
        seed = mask & -mask
        seen = seed
        frontier = seed
        while frontier:
            bit = frontier & -frontier
            frontier ^= bit
            extra = adj[bit.bit_length()-1] & mask & ~seen
            seen |= extra
            frontier |= extra
        if seen != mask:
            continue
        s = mask.bit_count()
        while mask:
            bit = mask & -mask
            mask ^= bit
            cols[bit.bit_length()-1][s] += 1
    return cols


def literal_diagnostics():
    count = 0
    for m in range(4, 8):
        for a in range(1, 4):
            for b in range(a, 5):
                n = m+1+a+b
                if n > 13:
                    continue
                for i, col in enumerate(literal_columns(m, [a,b])):
                    weights = [int(j == i) for j in range(n)]
                    F, _, _, _ = moments(weights[1:m+1],
                        [weights[m+1:m+1+a], weights[m+1+a:]], weights[0])
                    assert F == col, (m,a,b,i,F,col)
                    count += 1
    print('literal incidence columns:', count)


def value(poly, z):
    t = D(0)
    for a in reversed(poly):
        t = t*z+a
    return t


def negative_root(m):
    r = R(m)
    lo, hi = D(-m-1), D(1-m)
    sign = value(r, lo) > 0
    for _ in range(490):
        mid = (lo+hi)/2
        if (value(r, mid)>0) == sign:
            lo = mid
        else:
            hi = mid
    return (lo+hi)/2


def recover(m, arms, cycle, root, alpha):
    F, tau, Q, U = moments(cycle, arms, root)
    a = max(map(len, arms))
    u = sum(map(len, arms))-a
    L = (1+alpha**(a+1))/(1-alpha)**2
    J = value(F, alpha)/alpha
    q = value(Q, alpha)
    midpoint = D(tau)-D(m+u+1)/2
    est = (midpoint*L-J)/(q-1)
    assert abs(est-value(U, alpha)) < D(33)/16
    if m <= 7:
        candidates = []
        for p in product(range(3), repeat=m//2):
            for center in range(2 if m%2 else 1):
                y = [int(c>=1) for c in p] + ([center] if m%2 else []) + [int(c==2) for c in p[::-1]]
                v = arm_profiles(y)[1]
                if abs(est-value(v,alpha)) < D(33)/16:
                    candidates.append(v)
        assert candidates == [U]
        return
    est = (D(tau)*L-J)/(q-1)
    assert abs(est-value(U,alpha)) < 4
    est *= (1-alpha)**2
    coeff = [0]*(m+2)
    c = int(round(est/alpha**(m+1)))
    coeff[0] = coeff[-1] = c
    est -= c*(1+alpha**(m+1))
    for j in range(m, (m+1)//2-1, -1):
        i = m+1-j
        if i > j:
            break
        x = int(round(est/alpha**j))
        coeff[i] = coeff[j] = x
        est -= x*alpha**j
        if i != j:
            est -= x*alpha**i
    assert coeff == mul([1,-2,1], U)+[0]*(m+2-len(mul([1,-2,1],U)))


def algebra_and_decoding():
    rnd = Random(461205)
    for _ in range(1500):
        a, b = sorted([rnd.randrange(1,50),rnd.randrange(1,70)])
        x = [rnd.choice((-1,0,1)) for _ in range(a)]
        y = [rnd.choice((-1,0,1)) for _ in range(b)]
        _, H, V = core_profiles([x,y])
        assert sub(H, shift(rev(H,a+b-1),1)) == sub(V,shift(rev(V,b-1),a+1))
    print('two-arm cancellation identities: 1500')
    with localcontext() as ctx:
        ctx.prec = 150
        for m in range(4,51):
            alpha = negative_root(m)
            assert alpha < 1-m
            for _ in range(25):
                arms = [[rnd.randrange(2) for _ in range(rnd.randrange(1,40))] for _ in range(rnd.randrange(1,7))]
                cycle = [rnd.randrange(2) for _ in range(m)]
                recover(m, arms, cycle, rnd.randrange(2), alpha)
    print('global cycle-pair decoding: 1175 seeded cases')


def cyclotomic_diagnostics():
    tests = zeros = 0
    for m in range(4,21):
        r = R(m); rv = rev(r,m)
        t = sub(r,[1])[1:]; tv = rev(t,m-1)
        C = sub(rv,shift(r,m))
        for a in range(1,21):
            B = sub(mul(rv,t),shift(mul(r,tv),a))
            for e in range(1,81):
                f = cyclo(e)
                tests += 1
                if not divmonic(B,f)[1]:
                    zeros += 1
                    assert not divmonic(C,f)[1], (m,a,e)
    print('cyclotomic implication:',tests,'tests;',zeros,'zeros')


if __name__ == '__main__':
    literal_diagnostics()
    algebra_and_decoding()
    cyclotomic_diagnostics()
