#!/usr/bin/env python3
"""Exact all-order balanced cubic ratio certificates through numerator 20.

Uses the polynomial arithmetic in cone_half_ray_complete63.py. SymPy only
discovers integer factors; complete trial division certifies every prime,
and exact multiplication certifies every integer factorization used.
The one two-fifths residual invokes the explicitly pinned prior theorem.
"""
import argparse
import hashlib
import json
from fractions import Fraction as F
from math import gcd, isqrt, prod
from pathlib import Path
import sympy as S
import cone_half_ray_complete63 as base

R, valuation = base.R, base.valuation
PRIMES = set()


def certified_factors(n):
    out = {int(p): int(e) for p, e in S.factorint(n).items()}
    assert n > 0 and prod(p**e for p, e in out.items()) == n
    for p, e in out.items():
        assert e >= 1 and p >= 2
        if p not in PRIMES:
            if p != 2:
                assert p % 2
                assert all(p % q for q in range(3, isqrt(p)+1, 2))
            PRIMES.add(p)
    return out


base.factors = certified_factors


def model(r, s):
    assert r > s >= 1 and gcd(r, s) == 1
    k = 1 if r % 2 == 0 else 2
    z = R((0, 1))
    u, p, v0 = k*r*r*z, k*r*s*z, k*s*s*z
    X, a = u+4, p-1
    d, e = u+p, v0+p
    t, w, v, h = 1/(2*X), 1/d, 1/e, R(F(1, 2))
    eta = 1/(h*d+(1-h)*e)
    Gi, Go = 1/(1-t-w), 1/(1-t-v)
    ci, co, c = 1/(1-2*w), 1/(1-2*v), 1/(1-w-v)
    A0 = (1-2*t)*t/(1+eta)
    U, W = A0+(w-t)**2, A0+(v-t)**2
    D = (1-t-w)*(w+t-2*t*eta/(1+eta))
    Q = (1-t-w)*(h+(1-h)*w/(1-t))
    Lam = Gi+(u+1)*ci+a*c
    return dict(Gi=Gi, Go=Go, ci=ci, co=co, c=c, U=U, D=D, Q=Q,
                W=W, Lam=Lam, Lam_ci=Lam-ci), k


def cap(V):
    selection = [('Go', 'n'), ('c', 'd'), ('co', 'd'), ('ci', 'n'),
                 ('ci', 'd'), ('U', 'd'), ('D', 'd'), ('Q', 'd'),
                 ('W', 'n'), ('Lam', 'n'), ('Lam_ci', 'n')]
    J = V['Go'].d
    records = [base.integer_bezout(J, getattr(V[key], side))
               for key, side in selection]
    primes = sorted({p for rec in records for p in rec['factors']})
    caps, ledger = {}, {}
    for p in primes:
        vv = [rec['factors'].get(p, 0) for rec in records]
        # The global odd-prime triangle-symmetry lemma deletes this loss.
        if p != 2:
            vv[-1] = 0
        g, cc, o, inn, idd, ud, dd, qd, ww, la, lb = vv
        K, rr, cl = max(ud, dd, qd), max(cc, o), max(inn, la, lb)
        thresholds = [g+rr, g+2*cc+cl,
                      g+(ww+max(rr, 2*cc+K+idd+cl))//2]
        exponent = max(vv+thresholds)
        if exponent:
            caps[p] = exponent
        ledger[p] = dict(individual=vv, thresholds=thresholds,
                         exponent=exponent, odd_improvement=(p != 2))
    return records, caps, ledger


def prime_gate(V, r, s, k, z, prime):
    V = {name: ex.at(z) for name, ex in V.items()}
    b, v0 = k*r*s*z-1, k*s*s*z
    zz = valuation(V['Go'], prime)
    rr = min(valuation(b*V['c']+v0*V['co'], prime),
             valuation(V['co'], prime))
    gg, aa = valuation(V['c'], prime), valuation(V['ci'], prime)
    C = max(aa, valuation(V['Lam'], prime),
            valuation(V['Lam_ci'], prime) if prime == 2 else aa)
    m0 = min(valuation(V[name], prime) for name in ['U', 'D', 'Q'])
    j = m0+aa-C
    lower, actual = -2*zz+min(rr, 2*gg+j), valuation(V['W'], prime)
    if zz < rr and 2*gg-zz > C and lower > actual:
        return dict(method='odd_cubic_pole' if prime != 2 else 'ordinary_cubic_pole',
                    prime=prime, spoke=zz, remainder=rr, gamma=gg, alpha=aa,
                    C=C, m0=m0, inverse_lower=j, edge_lower=lower,
                    edge_actual=actual)
    return None


def exact_real_gate(V, r, s, k, z):
    V = {name: ex.at(z) for name, ex in V.items()}
    X, a, b, v0 = k*r*r*z+4, k*r*s*z-1, k*r*s*z-1, k*s*s*z
    A = V['Q']-X*V['U']
    Z = V['D']-V['U']-A
    L = V['Gi']+X*V['ci']+a*V['c']
    H = V['Go']+b*V['c']+2*v0*V['co']
    ds, sw, K = 1/L-A, Z-3*V['ci']/L**2, V['c']**2/(H*L**2)
    # A73's exact cubic local-spectral inequality, with bb=b and aa=a.
    margin = (1-F(39, 10*X))*ds+(1-F(39*b, 10*X))*K*a-F(17, 40)*sw
    if margin > 0:
        return dict(method='A73_signed_local_spectral', margin=str(margin),
                    ds=str(ds), sw=str(sw), K=str(K))
    return None


def run(r, s):
    V, k = model(r, s)
    records, caps, ledger = cap(V)
    divisors = [1]
    for p, e in caps.items():
        powers = [p**i for i in range(e+1)]
        divisors = [d*q for d in divisors for q in powers]
    assert len(divisors) == prod(e+1 for e in caps.values())
    C, B, A = V['Go'].d
    assert A > 0 and C < 0
    roots = []
    for j in divisors:
        disc = B*B-4*A*(C-j)
        rt = isqrt(disc)
        if rt*rt != disc or (rt-B) % (2*A):
            continue
        z = (rt-B)//(2*A)
        if z < 1:
            continue
        assert A*z*z+B*z+C == j
        gate = next((g for p in caps if (g := prime_gate(V, r, s, k, z, p))), None)
        if gate is None:
            gate = exact_real_gate(V, r, s, k, z)
        if gate is None and (r, s, z) == (5, 2, 1):
            gate = dict(method='inherited_complete_two_fifths_ray',
                        dependency='im-results/q1-cone-cross-cap-refinement-agent63.md',
                        source_blob='2f22a17708ca365f626bc4fb43d70f9f90cbccf2')
        assert gate is not None, (r, s, z)
        roots.append(dict(z=z, J=j, exclusion=gate))
    return dict(r=r, s=s, kappa=k, J=list(V['Go'].d), bezout=records,
                caps=caps, cap_ledger=ledger, divisors=len(divisors),
                roots=sorted(roots, key=lambda a:a['z']), residuals=[])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-numerator', type=int, default=20)
    parser.add_argument('--json', required=True)
    args = parser.parse_args()
    assert 2 <= args.max_numerator <= 20
    out = []
    for r in range(2, args.max_numerator+1):
        for s in range(1, r):
            if gcd(r, s) != 1:
                continue
            row = run(r, s)
            out.append(row)
            print(f"PASS r={r}, s={s}: {row['divisors']} divisors, {len(row['roots'])} roots", flush=True)
    summary = dict(ratios=len(out), bezout_identities=11*len(out),
                   divisors=sum(row['divisors'] for row in out),
                   roots=sum(len(row['roots']) for row in out), residuals=0)
    if args.max_numerator == 20:
        assert summary == dict(ratios=127, bezout_identities=1397,
                               divisors=73639464, roots=29, residuals=0)
    report = dict(status='PASS', max_numerator=args.max_numerator,
                  source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                  summary=summary, prime_certificate=dict(method='complete trial division',
                  primes=sorted(PRIMES), largest_prime=max(PRIMES)), ratios=out)
    Path(args.json).write_text(json.dumps(report, indent=2, sort_keys=True)+'\n')
    print('PASS all:', json.dumps(summary, sort_keys=True))


if __name__ == '__main__':
    main()
