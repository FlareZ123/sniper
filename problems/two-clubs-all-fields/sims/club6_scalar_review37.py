#!/usr/bin/env python3
"""Independent exact remaining scalar projection checks for q=11,13.

Enumerates only possible failures of the translation family at 0,1,-1,
recovers the three low coefficients by interpolation, and exhausts all
remaining pairs via the Hasse derivative formula.  All arithmetic is in
prime fields.  P4 is normalized to 0,1,2 by nonzero variable scaling.
No irreducibility test is needed: all rootless sextics in these classes
are covered.  See the manuscript for the precise reduction.
"""
from itertools import product
from math import comb
import sys


def run(q):
    sq = {x*x % q for x in range(q)}
    ns = sorted(set(range(q))-sq)
    assert 2 in ns
    assert {s*a*a % q for s in (1,2) for a in range(1,q)} == set(range(1,q))
    i2, i32 = pow(2,-1,q), pow(32,-1,q)
    power = [[pow(a,j,q) for j in range(7)] for a in range(q)]
    total = root = translation = residual = 0
    rows=[]
    for p4,p3,k in product((0,1,2),range(q),range(q)):
        C = [(p3+4*p4*a+20*power[a][3]+2*k) % q for a in range(q)]
        H = [(C[a]**2+32*(power[a][6]+p4*power[a][4]+p3*power[a][3])) % q for a in range(q)]
        for d0,d1,dm in product(ns,repeat=3):
            total += 1
            v0=(d0-H[0])*i32 % q
            v1=(d1-H[1])*i32 % q
            vm=(dm-H[q-1])*i32 % q
            p0=v0
            p1=(v1-vm)*i2 % q
            p2=((v1+vm)*i2-v0) % q
            p=(p0,p1,p2,p3,p4,0,1)
            vals=[sum(p[j]*power[a][j] for j in range(7)) % q for a in range(q)]
            if 0 in vals:
                root += 1
                continue
            Dinf=[(C[a]**2+32*vals[a]) % q for a in range(q)]
            assert (Dinf[0],Dinf[1],Dinf[q-1]) == (d0,d1,dm)
            if any(d in sq for d in Dinf):
                translation += 1
                continue
            residual += 1
            hit=None
            for a in range(q):
                # Coefficients of P(a+s), including the exact Hasse derivatives.
                Pj=[sum(p[i]*comb(i,j)*power[a][i-j] for i in range(j,7)) % q for j in range(4)]
                for s in range(1,q):
                    b=(a+s)%q
                    c=(20*Pj[0]+10*Pj[1]*s+4*Pj[2]*s*s+Pj[3]*s**3) % q
                    D=((c+2*k*s**3)**2+32*vals[a]*vals[b]) % q
                    if D in sq:
                        hit=(a,b,D)
                        break
                if hit: break
            if hit is None:
                raise AssertionError((q,p,k))
            rows.append((p,k,hit))
    assert total == root+translation+residual
    print(f'q={q}: interpolated={total}, root={root}, other translation={translation}, extra finite-pair={residual}, uncovered=0')
    return rows

if __name__=='__main__':
    for q in map(int,sys.argv[1:] or (11,13)):
        assert q in (11,13)
        run(q)
