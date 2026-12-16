#!/usr/bin/env python3
"""Exact finite certificate for a stronger two-basis prefix constant (Agent 92).
All caps are rounded upwards. No floating point, solver, or heuristic.
The analytic implication of the finite system is in prefix-redundancy-agent92.md.
"""
from itertools import combinations_with_replacement
from math import isqrt

def ceildiv(a, b):
    return -(-a // b)

def csqrt(a):
    assert a >= 0
    z = isqrt(a)
    return z + (z*z < a)

def pair_caps(F):
    H = len(F)-1
    x = [F[i+1]-F[i] for i in range(H)]
    assert min(x) >= 0 and F[0] == 0
    P, run = [], 0
    for i in range(H):
        run += sum(x[j]*x[i-j] for j in range(i+1))
        P.append(run)
    return P

def certificate(N, Mnum, Mden, steps=20, scale=10**6):
    assert N % 2 == 0 and scale*scale % N == 0
    H = N//2
    unit = scale*scale//N
    F = [0]+[ceildiv(Mnum*scale*N, Mden*(N-i)) for i in range(1,H+1)]
    history = []
    for r in range(steps):
        P = pair_caps(F)
        slack = [P[i-1]-2*i*unit for i in range(1,H+1)]
        m = min(slack)
        at = slack.index(m)+1
        history.append((r,at,m))
        print(f"N={N} M={Mnum}/{Mden} round={r} i={at} slack={m}", flush=True)
        if m < 0:
            return history
        suff = slack[:]
        for i in range(H-2,-1,-1):
            suff[i] = min(suff[i],suff[i+1])
        new = F[:]
        for j in range(1,H//2+1):
            new[j] = min(new[j],csqrt(4*j*unit+suff[2*j-1]))
        for j in range(H-1,0,-1):
            new[j] = min(new[j],new[j+1])
        assert all(0<=new[i]<=F[i] for i in range(H+1))
        if new == F:
            break
        F = new
    raise AssertionError("no contradiction at specified cap")

def check_domination():
    caps = [[0]+list(z) for z in combinations_with_replacement(range(5),4)]
    p = [(v,pair_caps(v)) for v in caps]
    n = 0
    for f, pf in p:
        for g, pg in p:
            if all(a<=b for a,b in zip(f,g)):
                assert all(a<=b for a,b in zip(pf,pg))
                n += 1
    return n

def check_distinct():
    n = 0
    for mask in range(1<<9):
        L = [0]+[i+1 for i in range(9) if mask>>i&1]
        counts = [0]*19
        for a in L:
            for b in L:
                counts[a+b] += 1
        total = covered = 0
        for t in range(19):
            total += counts[t]
            covered += bool(counts[t])
            diag = sum(2*a<=t for a in L)
            for j in range(t//2+1):
                f = sum(a<=j for a in L)
                assert 2*covered-diag <= total-max(0,f*f-(4*j+2))
                n += 1
    return n

if __name__ == "__main__":
    print("dominated finite histogram pairs:",check_domination())
    print("finite distinct-pair charge cases:",check_distinct())
    exact = certificate(1000,147,250)
    assert exact == [(0,364,53642622117),(1,379,17994388146),
        (2,384,6818045789),(3,386,2671489497),(4,387,1011883203),
        (5,387,321631959),(6,387,29718619),(7,387,-94697581)]
    small = certificate(200,293,500)
    assert small[-1] == (4,77,-1341784669)
    print("PASS: integer outward-rounded prefix redundancy certificates")
