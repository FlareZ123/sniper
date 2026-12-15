#!/usr/bin/env python3
"""Exact checks of the maximal-conductor proof for all mixed 2/p prime powers.
Not a finite-order proof: the manuscript gives the all-parameter argument.
"""
from itertools import product
from math import gcd
from random import Random


def phi2(d):
    return 1 if d == 1 else d//2


def conductor(freq, size):
    return size//gcd(freq,size)


def check_restrictions():
    count=0
    for b in range(1,13):
        c=2**b
        for k in range(b+1):
            d=2**k
            h=c//d
            assert sum(phi2(2**j) for j in range(k+1,b+1))==c-d
            for u in range(c):
                D=conductor(u,c)
                assert conductor(u%h,h)==max(1,D//d)
                if d>=2:
                    hh=2*h
                    assert (conductor(u%hh,hh)==2)==(D==d)
                count+=1
    return count


def check_budget():
    # Each nontrivial D_e is nonempty. Enumerate its subset cost exactly;
    # after paying the forced x-only conductors above d and one low mode,
    # a support with maximum d has at most d-2 of residual extra cost.
    checked=survivors=0
    for p,a,b in product((3,5,7,11,13,17),range(1,5),range(1,11)):
        for k in range(1,b+1):
            d=2**k
            # Only the stratum containing the maximum is needed for the
            # first budget cut. Every other extra cost is nonnegative.
            for i in range(1,a+1):
                e=p**i
                w=e-e//p
                for mask in range(1<<k):
                    # Contains d, and an arbitrary subset of lower orders.
                    S=[d]+[2**j for j in range(k) if mask>>j&1]
                    extra=(sum(map(phi2,S))-1)*w
                    checked+=1
                    if extra<=d-2:
                        if d==2:
                            assert S==[2] and extra==0
                        else:
                            assert p==3 and i==1 and S==[d] and extra==d-2
                        survivors+=1
    return checked,survivors


def orientations(m):
    if m<=27:
        for signs in product((-1,1),repeat=(m-1)//2):
            yield [1]+list(signs)+[-v for v in reversed(signs)]
    else:
        rng=Random(m)
        for _ in range(64):
            signs=[rng.choice((-1,1)) for _ in range((m-1)//2)]
            yield [1]+signs+[-v for v in reversed(signs)]


def check_boundary_rows():
    # f0 below represents 2*F_0. All row numerators below represent
    # values multiplied by 2*m, so no floating point occurs.
    count=0
    for m in (3,9,27,81,243):
        for f0 in orientations(m):
            assert sum(f0)==1
            t0=[m*v-1 for v in f0]
            # Exact order-3 projection = conditional mean on mod 3
            # minus global mean; this is its scaled numerator.
            groups=[sum(f0[r::3]) for r in range(3)]
            proj=[3*groups[i%3]-1 for i in range(m)]
            tz=[v-2*w for v,w in zip(t0,proj)]
            assert sum(t0)==sum(tz)==0
            assert t0[0]-tz[0]==4
            for T in (t0,tz):
                assert any(T[y]!=T[-y] for y in range(m))
                assert any(T[y]+T[-y]!=2*T[0] for y in range(m))
            for h in (1,2,4,8,16,32):
                # Restriction to first H (m is odd) and alternating
                # coefficient on second H'; clear denominator 2*m.
                first=[m*(i==0)-(m-1) for i in range(h)]
                assert sum(first)==m-h*(m-1)!=0
                second=[m*(i==0)-(t0[0] if i%2==0 else tz[0]) for i in range(2*h)]
                alt=sum(v*(-1)**i for i,v in enumerate(second))
                assert alt==m-4*h!=0
            count+=1
    return count


def check_simple():
    count=0
    for p,a,b in product((3,5,7,11),range(1,6),range(1,15)):
        m=p**a
        c=2**b
        weights=[p**j-p**(j-1) for j in range(1,a+1)]
        for signs in product((-1,1),repeat=a):
            s=sum(x*y for x,y in zip(signs,weights))
            assert s%2==0
            assert 2*m-c*(m-1+s)!=0
            assert 2*m-c*(m-1-s)!=0
            count+=1
    return count


if __name__=='__main__':
    r=check_restrictions()
    b,s=check_budget()
    t=check_boundary_rows()
    c=check_simple()
    print(f'PASS: {r} literal character restrictions; {b} maximal-sector subsets ({s} exact budget survivors); {t} exact boundary row orientations; {c} simple parity profiles')
