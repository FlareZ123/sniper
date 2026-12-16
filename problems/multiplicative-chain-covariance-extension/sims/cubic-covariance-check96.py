"""Independent numerical diagnostics for the exact degree-three criterion.

The theorem is analytic. The exact classifier is imported from the separate
standard-library implementation. NumPy/SciPy test scaling and constructive
matrix recovery against a separate four-variable semidefinite optimization.
No numerical result here is an exhaustive proof. The legacy floating-root
classifier is retained only to reproduce five misses at singular boundaries.
"""
from __future__ import annotations

import json
from collections import Counter
from fractions import Fraction

import numpy as np
from numpy.polynomial import Polynomial as Poly
from scipy.optimize import minimize

from cubic_covariance_exact96 import QuadraticRoot, decide


def polynomials(x):
    a, b, c, d = map(float, x)
    u, v, w, z = a + d, a - d, b + c, b - c
    t = Poly([0, 1])
    h = t * (1 - t)
    P = h - u * u * (1 - t) - v * v * t
    Q = h - w * w * (1 - t) - z * z * t
    C = u * w * (1 - t) + v * z * t
    L = 2 * w * w * (1 - t) - h
    U = h - 2 * z * z * t
    qL, rL = divmod(P * Q - (L - C) ** 2, 1 - t)
    qU, rU = divmod(P * Q - (C - U) ** 2, t)
    assert np.max(np.abs(rL.coef)) < 1e-10
    assert np.max(np.abs(rU.coef)) < 1e-10
    assert len(qL.trim(1e-10).coef) <= 3
    assert len(qU.trim(1e-10).coef) <= 3
    return P, Q, C - L, U - C, qL, qU


def at_point(polys, t, tol=1e-10):
    p, q, lo, hi, qlo, qhi = (f(t) for f in polys)
    return p >= -tol and q >= -tol and (lo >= -tol or qlo >= -tol) and (hi >= -tol or qhi >= -tol)


def palindromic(a, b):
    if abs(a) > .5 or abs(b) > .5:
        return False
    if b >= .25 and a < 16 * b**3 - 3 * b - 1e-10:
        return False
    if b <= -.25 and a > 16 * b**3 - 3 * b + 1e-10:
        return False
    return True


def legacy_float_criterion(x):
    """Diagnostic only: this routine can miss isolated feasible parameters."""
    a, b, c, d = map(float, x)
    if a == d and b == c:
        return palindromic(a, b), 1.0
    if a == -d and b == -c:
        return palindromic(a, -b), 0.0
    polys = polynomials(x)
    roots = [0.0, 1.0]
    for f in polys:
        for r in f.trim(1e-12).roots():
            if abs(r.imag) < 1e-9 and 0 < r.real < 1:
                roots.append(float(r.real))
    roots.sort()
    points = roots[1:-1] + [(a + b) / 2 for a, b in zip(roots, roots[1:])]
    for t in points:
        if 1e-10 < t < 1 - 1e-10 and at_point(polys, t):
            return True, t
    return False, None


def certificate_parameter(cert):
    if cert['kind']=='endpoint':
        return float(cert['lambda'])
    if cert['kind']=='rational':
        return float(Fraction(cert['numerator'],cert['denominator']))
    if cert['kind']=='quadratic':
        root=QuadraticRoot(*cert['polynomial'],cert['branch'])
        lo,hi=root.interval(80)
        return float((lo+hi)/2)
    raise ValueError('A feasible certificate is required')


def toeplitz(firstrow):
    return np.array([[firstrow[abs(i - j)] for j in range(4)] for i in range(4)])


def matrix_from_parameter(x, lam):
    a, b, c, d = map(float, x)
    u, v, w, z = a + d, a - d, b + c, b - c
    assert 0 < lam < 1
    P = 1 - u*u/lam - v*v/(1-lam)
    Q = 1 - w*w/lam - z*z/(1-lam)
    C = u*w/lam + v*z/(1-lam)
    L = 2*w*w/lam - 1
    U = 1 - 2*z*z/(1-lam)
    t = min(max(C, L), U)
    R = 2 * np.array([[P, t-C], [t-C, Q]])
    if abs(Q) < 1e-9:
        Rp, Rm = R, np.zeros((2, 2))
    else:
        Rp = ((t-L)/(2*Q))*R
        Rm = ((U-t)/(2*Q))*R
    Tp = Rp + 2/lam*np.outer([u,w],[u,w])
    Tm = Rm + 2/(1-lam)*np.outer([v,z],[v,z])
    assert np.max(abs(Tp+Tm-2*np.array([[1,t],[t,1]]))) < 1e-6
    return toeplitz([1, t, Tp[0,1]-t, Tp[0,0]-1])


def sdp_margin(x):
    x = np.asarray(x, dtype=float)
    outer = 4*np.outer(x, x)
    def eig(y):
        return np.linalg.eigvalsh(toeplitz([1,*y[:3]])-outer)-y[3]
    def jac(y):
        _, vectors = np.linalg.eigh(toeplitz([1,*y[:3]])-outer)
        rows=[]
        for v in vectors.T:
            rows.append([2*sum(v[:-1]*v[1:]),2*sum(v[:-2]*v[2:]),2*v[0]*v[3],-1])
        return np.array(rows)
    res = minimize(lambda y:-y[3], [0.,0.,0.,-4.], jac=lambda y:np.array([0.,0.,0.,-1.]),
                   constraints={'type':'ineq','fun':eig,'jac':jac},
                   bounds=[(-1,1)]*3+[(-4,1)], method='SLSQP',
                   options={'maxiter':600,'ftol':1e-11})
    return float(res.x[3]), bool(res.success)


def main():
    rng=np.random.default_rng(960314)
    xs=[tuple(Fraction(int(v), 20) for v in rng.integers(-10,11,4)) for _ in range(180)]
    xs += [(Fraction(a,10),Fraction(b,10),Fraction(b,10),Fraction(a,10)) for a in range(-5,6) for b in range(-5,6)]
    mismatches=[]
    recovered=0
    worst=0.0
    failed_optimizations=0
    certificate_counts=Counter()
    legacy_float_misses=[]
    for x in xs:
        ok,cert=decide(x)
        certificate_counts[cert['kind']]+=1
        approximate_ok,_=legacy_float_criterion(x)
        if ok!=approximate_ok:
            legacy_float_misses.append({'x':list(map(str,x)),
                                       'exact_result':ok,'exact_certificate':cert,
                                       'legacy_float_result':approximate_ok})
        margin,solved=sdp_margin(x)
        failed_optimizations += not solved
        if (ok and margin < -1e-7) or (not ok and margin > 1e-7):
            mismatches.append({'x':list(map(str,x)),'criterion':ok,'margin':margin,'solved':solved})
        if ok and cert['kind']!='endpoint':
            lam=certificate_parameter(cert)
            T=matrix_from_parameter(x,lam)
            ev=float(np.linalg.eigvalsh(T-4*np.outer(np.array(x,float),np.array(x,float)))[0])
            worst=min(worst,ev)
            if ev < -1e-6:
                raise AssertionError((x,lam,ev))
            recovered+=1
    print(json.dumps({'cases':len(xs),'mismatches':mismatches,'matrix_recoveries':recovered,
                      'exact_certificate_counts':dict(certificate_counts),
                      'worst_recovered_min_eigenvalue':worst,'solver_non_success':failed_optimizations,
                      'legacy_floating_root_misses':legacy_float_misses,
                      'strict_positive_example':{'x':['1/10','9/20','9/20','1/10'],
                                                 'criterion':decide(['1/10','9/20','9/20','1/10'])[0]}},indent=2))
    assert not mismatches


if __name__=='__main__':
    main()
