#!/usr/bin/env python3
"""Targeted exact diagnostics for the open 16<h<32 inactive-cost band."""
from fractions import Fraction as F
from math import gcd, ceil
from random import Random
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "agent142" / "research"))
from zhai_feedback142_v2 import geom
from zhai_phasefree142 import forms, joint_segments, seg_int, val


def all_distances(p, q, m):
    d = list(range(m))
    ds = [d.copy()]
    for n in range(1, 2*q):
        anchor = (n*p) % m
        for ell in range(m):
            d[ell] = min(d[ell], (ell-anchor) % m)
        ds.append(d.copy())
    return ds


def exact_metric(q, m, p, z, h, phi):
    ds = all_distances(p, q, m)
    t, a = h-phi, h/q
    cuts = sorted({F(0), F(1), phi, (2*phi) % 1})
    mu = D = F(0)
    for left, right in zip(cuts, cuts[1:]):
        s = (left+right)/2
        c1, c2 = ceil(phi-s), ceil(2*phi-s)
        I1, I2 = t+c1, 2*t+c2
        for n in range(q):
            for ell in range(m):
                W = min(ds[n][ell], I1+ds[n+q][(ell-z-c1) % m], I2)
                mu += (right-left)*(n*a+s+W)
                D = max(D, n*a+right+W)
    return mu/(q*m), D


def coefficients(q, m, p, K):
    inv = pow(p, -1, m)
    points = {0}
    H, B, T, S = [F(0)], [F(0)], [F(0)], [F(0)]
    for j in range(1, K+1):
        points.add((j-1)*inv % m)
        ordered = sorted(points)
        gaps = [b-a for a,b in zip(ordered, ordered[1:]+[ordered[0]+m])]
        H.append(F(max(gaps), q))
        B.append(F(sum(max(0,L-1-n) for L in gaps for n in range(q)), q*m))
        T.append(F(sum(max(0,L-1-n) for L in gaps for n in range(q,2*q)), q*m))
        S.append(F(sum(max(0,L-q-1) for L in gaps), m))
    return H,B,T,S


def check(cases=100):
    rng = Random(441632)
    total = 0
    for _ in range(cases):
        q = rng.randrange(25, 46)
        m = rng.randrange(q+2, 2*q+2)
        p = rng.choice([x for x in range(1,m) if gcd(x,m)==1])
        z = rng.randrange(m)
        hmax = min(F(32), F(m-1))
        h = F(16) + F(rng.randrange(0, int((hmax-16)*16)+1), 16)
        phi = F(rng.randrange(16), 16)
        K = ceil(h)+1
        inv = pow(p,-1,m)
        rho, u, e = F(m,q), F(min(inv,m-inv),m), F(1,q)
        H,B,T,S = coefficients(q,m,p,K)
        exact = geom(((rho,rho),(u,u),(e,e)),K)
        assert exact is not None and exact[6:] == (H,B,T,S)
        w = F(1,256)
        box = ((max(F(1),rho-w),rho+w),
               (max(F(0),u-w),min(F(1,2),u+w)),
               (max(F(0),e-w),e+w))
        G = geom(box,K)
        assert G is not None
        assert all(x<=y for x,y in zip(G[6],H))
        for upper, actual in zip(G[7:],(B,T,S)):
            assert all(x>=y for x,y in zip(upper,actual))
        mu,D = exact_metric(q,m,p,z,h,phi)
        assert h < m-1 and phi <= h
        R = F(2,3)-F(1,6*q*q)
        assert mu <= R*D, (q,m,p,z,h,phi,mu,D,R)
        M = F(1,2)+(1-e)*h/2
        fe = (D,2*e)
        for j in range(1,ceil(h)+1):
            M += min(F(1),h-j+1)*B[j]
            M += sum(seg_int(a,b,x,min(y,h))
                     for x,y,a,b in joint_segments(T[j],S[j],fe,h,h,j) if x<h)
        assert mu <= M and M <= R*D, (q,m,p,z,h,phi,mu,M,D,R)
        for form in forms(exact,h,h,K):
            assert val(form,h) <= D, (q,m,p,z,h,phi,form,D)
        total += 1
    print(f"PASS targeted h in [16,32], q>=25: {total} exact rational full-metric cases")


if __name__ == "__main__":
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument("--cases",type=int,default=100)
    args=parser.parse_args()
    check(args.cases)
