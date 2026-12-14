"""Diagnostic check of the proposed two-orientation scalar formulas.

This is not a proof and does not replace the exact support-inequality argument.
Outer inradius is 1, m is the inner side count, n is the outer side count.
"""
import math
import sys
import numpy as np


def parameters(m, n):
    j1 = pow(m, -1, n)
    i1 = (m * j1 - 1) // n
    istar, jstar = (i1, j1) if 2*j1 < n else (m-i1, n-j1)
    low = min(m/(4*istar), n/(4*jstar))
    mu = math.floor(low)
    nu = math.floor(low + 0.5)
    return istar, jstar, mu, nu


def candidate(m, n, parity):
    istar, jstar, mu, nu = parameters(m, n)
    delta = math.pi/(m*n)
    s = jstar*math.pi/n
    p = 2*mu if parity == 0 else 2*nu-1
    q = p+2
    ap, aq = math.cos(p*s), math.cos(q*s)
    bp, bq = math.cos(p*delta), math.cos(q*delta)
    det = ap*bq-aq*bp
    r = (ap-aq)/det
    t = (bq-bp)/det
    ls = np.arange(parity, n+1, 2)
    if parity == 0 and n%2:
        ls = ls[ls < n]
    if parity == 1 and n%2 == 0:
        ls = ls[ls < n]
    slack = 1-t*np.cos(ls*s)-r*np.cos(ls*delta)
    k = int(np.argmin(slack))
    return r, t, float(slack[k]), int(ls[k]), (p,q), mu


if __name__ == '__main__':
    limit = int(sys.argv[1]) if len(sys.argv)>1 else 200
    checked = 0
    violations = []
    compare_failures = []
    closest = (1.0, None)
    for n in range(3, limit+1):
        for m in range(3, limit+1):
            if math.gcd(n,m)>1:
                continue
            r0, t0, e0, k0, pair0, mu = candidate(m,n,0)
            r1, t1, e1, k1, pair1, _ = candidate(m,n,1)
            checked += 1
            if min(e0,e1)<-1e-10:
                violations.append((m,n,e0,e1,k0,k1,pair0,pair1))
            if mu == 0 and r0 >= r1-1e-12:
                compare_failures.append((m,n,r0,r1))
            diff = abs(r0-r1)
            if diff < closest[0]:
                closest = (diff, (m,n,r0,r1,mu))
    print({'checked':checked,'violations':violations[:20],
           'violation_count':len(violations),
           'mu_zero_comparison_failures':compare_failures[:20],
           'closest_radii':closest})
