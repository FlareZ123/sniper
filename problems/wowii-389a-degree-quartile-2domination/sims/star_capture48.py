#!/usr/bin/env python3
"""Exact arithmetic for the disjoint-low-star capture theorem (Agent48).

This checker certifies the finite scalar inequalities, not the graph bridge;
the latter is in the companion manuscript. No numerical solver is used.
"""
from fractions import Fraction as Q
from math import comb
from itertools import combinations

p = Q(6,25)
t = 1-p

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def bin_le1(n):
    return t**n + (n*p*t**(n-1) if n else 0)

def unexposed(d):
    return t*bin_le1(d)

def exposed(d,e,k):
    """Unconditional high-repair probability, iid foreign neighbors."""
    assert 7<=d<=30 and 3<=e<=6 and 0<=k<e
    n=d-1-k
    z=Q(C(e-1-k,2),C(e-1,2))
    o=Q(k*(e-1-k),C(e-1,2))
    return (1-e*p/2)*t**n + (e-2)*p/2*(z*bin_le1(n)+o*t**n)

def b(d,e):
    return unexposed(d)-max(exposed(d,e,k) for k in range(e))

def block_error(e,k):
    """Maximum upward error in a 0/1 threshold when replacing a foreign group."""
    z=1-k*p+p*Q(C(k,2),e-1)
    le1=1-p*Q(C(k,2),e-1)
    return max(0,z-t**k,le1-bin_le1(k))

def certify():
    checks=0
    for d in range(7,31):
        for e in range(3,7):
            assert b(d,e)>0
            assert b(d,e)<=Q(18,125)
            if e>=4:
                assert all(exposed(d,e,k)<=exposed(d,e,0) for k in range(e))
                assert b(d,e)==(d-1)*p*t**(d-2)*(t*t-(e-2)*p/2)
                if d<30:
                    assert b(d,e)>b(d+1,e)
            checks+=1
    for e in range(3,7):
        for k in range(2,e+1):
            assert block_error(e,k)<=Q(201024,1000000)
            checks+=1
    # In the ideal assignment exactly 7M degree-7..13 high vertices
    # carry the 7M degree-3 or degree-4 low incidences.
    E1=min(sum(b(d,3 if d in ds else 4) for d in range(7,14))
           for ds in combinations(range(7,14),3))
    # Of the other 17M highs, 11M have type 5 or 6. The decreasing
    # common factor gives the following worst assignment.
    E2=sum(b(d,e) for d,e in zip(range(20,31),[6]*6+[5]*5))
    baseline=4+15*p+sum(unexposed(d) for d in range(7,31))
    ideal=baseline-E1-E2
    charge=t*Q(201024,1000000)
    assert Q(18,125)<charge
    assert ideal+Q(7,10)*charge<9
    print("ideal",ideal,float(ideal))
    print("charge",charge,float(charge))
    print("strict margin",9-ideal-Q(7,10)*charge)
    print("PASS",checks,"local profile/charge groups; 35 exact early assignments")

if __name__=="__main__":
    certify()
