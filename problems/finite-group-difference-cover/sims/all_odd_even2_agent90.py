#!/usr/bin/env python3
"""Exact arithmetic and independent normalized-geometry replay for all-odd A90."""
from fractions import Fraction
from itertools import combinations
from collections import Counter

N = 2048
for a, b, expected in ((42, 50, Fraction(345, 4)), (46, 46, Fraction(173, 2))):
    f = (a*b-N)//2
    assert a % 4 == b % 4 == 2 and f % 4 == 2
    bound = Fraction(f*f + N*(a+b-4)-a*a-b*b+4, N)
    assert bound == expected
    assert [j for j in range(f+1) if 2*j*(j+1) <= f] == [0,1,2,3]
assert Fraction(345,4) > 3*26
assert min(k for k in range(103) if k % 2 == 0 and k >= Fraction(173,2)) == 88

assert (46**2-4)**2 == 2178*N
assert N+4*34-4*92+16-2178 == -346
assert 4*88-346 == 6
assert [v for v in range(-6,7) if v % 8 == 6] == [-2,6]
assert 8*512 == 4096 and 6*512-2*(N-512) == 0
allowed = {(u*u-4)*(v*v-4)
           for u in range(2,69,4) for v in range(2,69,4) if u*v <= 68}
assert allowed == {0,1024,3072}
assert 4096 not in allowed

for M in [2**k for k in range(3,12)]:
    residue = (2*pow(M,-1,9)) % 9
    minimum = next(g for g in range(19) if g%9==residue and (M!=8 or g%2==0))
    assert M*minimum >= 128

# Choose 0 and a basis from each normalized C. Every 7-set of affine
# rank d has such a normalization. No quotient by GL is required.
expected_profiles = {
    3: Counter({(0,0,7):4}),
    4: Counter({(6,6,1):30,(9,6,0):25}),
    5: Counter({(15,3,0):20,(21,0,0):6}),
    6: Counter({(21,0,0):1}),
}
def max_energy(weights, extra=10):
    # At most ten additional positive positions outside the base support
    # can be used, so ten zero weights suffice for the exact maximum.
    dp = {0:0}
    for base in [*weights, *([0]*extra)]:
        nd = {}
        for used, old in dp.items():
            for inc in range(min(3-base,extra-used)+1):
                key=used+inc
                nd[key]=max(nd.get(key,-1),old+(base+inc)**2)
        dp=nd
    return dp[extra]

ceilings = {}
for d in range(3,7):
    basis=[0,*[1<<i for i in range(d)]]
    rest=[x for x in range(1<<d) if x not in basis]
    profiles=Counter()
    for added in combinations(rest,6-d):
        C=basis+list(added)
        D=Counter(a^b for a,b in combinations(C,2))
        profile=tuple(sum(v==j for v in D.values()) for j in (1,2,3))
        profiles[profile]+=1
        assert sum(D.values())==21 and max(D.values())<=3
        p=sum(1 for a,b,c,e in combinations(C,4) if a^b^c^e==0)
        assert profile[1]+3*profile[2]==3*p
        base=[3,*D.values()]
        assert sum(base)==24
        cap=max_energy(base)
        key=(d,*profile)
        if key in ceilings:
            assert ceilings[key]==cap
        ceilings[key]=cap
    assert profiles==expected_profiles[d], (d,profiles)
    print("rank",d,"normalizations",sum(profiles.values()),"profiles",dict(profiles))
assert ceilings=={
    (3,0,0,7):100,(4,6,6,1):94,(4,9,6,0):88,
    (5,15,3,0):78,(5,21,0,0):70,(6,21,0,0):70,
}
assert [k for k in range(11) if 48+3*k+5*(10-k)>=90]==list(range(5))
assert 4+4<9 and 4*3>10
assert [(n,10-2*n) for n in range(6) if 72+10+2*n>=90]==[(4,2),(5,0)]
assert 3+5<9
print("PASS: all-odd even-2-mod-4 rank11 proof arithmetic and 86 normalized seven-point sets")
