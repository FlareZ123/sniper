#!/usr/bin/env python3
"""Exact integer-grid regression for the weighted chord/no-cycle proof.

This is not a finite proof of the real-parameter theorem.  On each arc the
weighted envelope has slope one, so integration and supremum are exact.
"""
from fractions import Fraction as F
from random import Random
import argparse


def envelope(N, theta, delta, t):
    anchors = [((j * theta) % N, j * delta) for j in range(t)]
    cuts = sorted({z for z, _ in anchors})
    H = twice_integral = 0
    for a, b in zip(cuts, cuts[1:] + [N]):
        g = b - a
        h = min(w + (a-z) % N for z, w in anchors)
        H = max(H, h+g)
        twice_integral += 2*h*g + g*g
    return H, twice_integral


def check_rotation(N, theta, delta, q, rng):
    es = [envelope(N, theta, delta, t) for t in range(1, q+1)]
    hs, ps = zip(*es)
    assert hs[0] == N and ps[0] == N*N
    for t in range(2, q+1):
        for s in range(1, t):
            assert (t-1)*hs[s-1] <= (t-s)*N+(s-1)*hs[t-1], (N,theta,delta,s,t,hs)
    r = F(4*q*q-1, 6*q*q)
    H = F(hs[-1], N)
    M = F(sum(ps), 2*q*N*N)
    critical = (1-H)/(q-1)
    xs = [F(1, q), F(1, 2*q), F(2, q), critical,
          critical/2, 2*critical, F(rng.randrange(1, 8*N), q*N)]
    for x in xs:
        if x <= 0:
            continue
        D = max((t-1)*x+F(hs[t-1],N) for t in range(1,q+1))
        assert D == max(1,(q-1)*x+H)
        mu = (q-1)*x/2 + M
        assert mu <= r*D, (N,theta,delta,q,x,mu,D,r)
        expected = delta == 0 and x == F(1,q) and F(theta,N) in (F(1,q),1-F(1,q))
        assert (mu == r*D) == expected, (N,theta,delta,q,x,mu,D,r)
    return len(xs)


def check_nested(N, points, Q):
    q = len(points)
    A = []
    P = []
    used = set()
    for p in points:
        used.add(p)
        cuts = sorted(used)
        gaps = [b-a for a,b in zip(cuts,cuts[1:]+[cuts[0]+N])]
        A.append(F(max(gaps),N))
        P.append(F(sum(g*g for g in gaps),N*N))
    x = Q/q
    D = max((t-1)*x+A[t-1] for t in range(1,q+1))
    mu = (q-1)*x/2 + sum(P)/(2*q)
    r = F(4*q*q-1,6*q*q)
    assert mu <= r*D, (N,points,Q,mu,D,r)
    if Q < 1:
        assert mu < r*D


def run(seed, trials):
    rng = Random(seed)
    nr = nt = nx = 0
    for N in range(2, 22):
        for theta in range(N):
            for delta in {0, 1, theta, max(0,theta-1), N}:
                for q in (2,3,5,8):
                    nx += check_rotation(N,theta,delta,q,rng)
                    nr += 1
    for _ in range(trials):
        N = rng.randrange(2,1001)
        q = rng.randrange(2,35)
        theta = rng.randrange(N)
        # Sample near the active-prefix boundaries too.
        j = rng.randrange(1,q)
        d0 = (j*theta % N)//j
        delta = rng.choice([rng.randrange(N),0,d0,max(0,d0-1),d0+1])
        nx += check_rotation(N,theta,delta,q,rng)
        nr += 1
        points = [0]+[rng.randrange(N) for _ in range(q-1)]
        for Q in (F(1), F(rng.randrange(1,100),100), F(q+1,3*q)):
            check_nested(N,points,Q)
            nt += 1
    # Sharp nested rotation and sharp weighted-restricted cases.
    for q in range(2,51):
        check_rotation(q,1,0,q,rng)
        check_rotation(q,q-1,0,q,rng)
        check_nested(q,list(range(q)),F(1))
    print(f'PASS: {nr+98} rotation profiles, {nx+686} cost settings (including zero critical candidates), {nt+49} arbitrary nested checks; seed={seed}.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--seed',type=int,default=1206063)
    parser.add_argument('--trials',type=int,default=500)
    args = parser.parse_args()
    run(args.seed,args.trials)
