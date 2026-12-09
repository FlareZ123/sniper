#!/usr/bin/env python3
"""Complete rational certificates for the four height-three exceptions.

This verifies a finite family of quadratic functions on entire real intervals.
Together with the integral identity in the companion note, the certificate is
uniform in every power of the cubic operator and every number of affine factors.
"""
from fractions import Fraction
from math import comb, prod
from pathlib import Path
import json


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def ep_coefficient(degrees, u, v, w):
    x, y, z = (r-u for r in sorted(degrees, reverse=True))
    if z < 0:
        return 0
    result = 0
    # Choose the variables in the smallest elementary factor first.
    for selected_double in range(max(0,z-w), min(v,z)+1):
        s = selected_double
        result += choose(v,s)*choose(w,z-s)*choose(w-z+2*s,y-v+s)
    return result


def as_text(q):
    return str(Fraction(q))


def certify(a):
    b = c = 3
    triples = ((a,b,c),(a+1,b-1,c),(a,b+1,c-1),
               (a+1,b+1,c-2),(a+2,b-1,c-1),(a+2,b,c-2))
    signs = (1,-1,-1,1,1,-1)
    weights = tuple(prod(row) for row in triples)
    breakpoints = sorted(set((0,)+weights))
    records = []
    N = a+b+c
    for u in range(c+1):
        for v in range((N-3*u)//2+1):
            w = N-3*u-2*v
            coeffs = tuple(ep_coefficient(row,u,v,w) for row in triples)
            signed = tuple(coef*sign for coef,sign in zip(coeffs,signs))
            M0 = sum(signed)
            M1 = sum(coef*y for coef,y in zip(signed,weights))
            assert M0>=0 and M1>=0, (a,u,v,w,'initial moments')
            def tail(t):
                return sum(coef*max(y-t,0)**2 for coef,y in zip(signed,weights))
            endpoints = [(t,tail(t)) for t in breakpoints]
            assert all(value>=0 for _,value in endpoints)
            interiors = []
            for lo,hi in zip(breakpoints,breakpoints[1:]):
                mass = sum(coef for coef,y in zip(signed,weights) if y>=hi)
                first = sum(coef*y for coef,y in zip(signed,weights) if y>=hi)
                # The quadratic is convex only if its t^2 coefficient is >0.
                if mass>0:
                    critical = Fraction(first,mass)
                    if lo<critical<hi:
                        value = tail(critical)
                        assert value>=0, (a,u,v,w,critical,value)
                        interiors.append(dict(interval=[lo,hi],at=as_text(critical),value=as_text(value)))
            records.append(dict(content=[u,v,w],coefficients=list(coeffs),M0=M0,M1=M1,
                                endpoints=[[t,as_text(value)] for t,value in endpoints],
                                interior_minima=interiors))
    return dict(columns=[a,b,c],weights=list(weights),records=records)


def run():
    shapes = [certify(a) for a in range(3,7)]
    result = dict(status='PASS',criterion='nonnegative quadratic upper tails on all t>=0',
                  signs=[1,-1,-1,1,1,-1],shapes=shapes)
    target = Path(__file__).resolve().parents[1] / 'im-results' / 'height-three-certificate-agent51.json'
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(result,sort_keys=True,indent=2)+'\n')
    summary = dict(status='PASS',exceptional_shapes=4,
                   content_cases=sum(len(s['records']) for s in shapes),
                   endpoint_values=sum(len(r['endpoints']) for s in shapes for r in s['records']),
                   interior_minima=sum(len(r['interior_minima']) for s in shapes for r in s['records']),
                   certificate=target.name)
    print(json.dumps(summary,sort_keys=True,indent=2))
    return result


if __name__ == '__main__':
    run()
