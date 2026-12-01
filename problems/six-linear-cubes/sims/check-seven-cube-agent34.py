#!/usr/bin/env python3
"""Verify the universal seven-cube construction using exact integer arithmetic."""
from math import comb

ROWS = [[0,[-4272825,-197200,-5228613,-2969946,4932813,3167146,4568625],[1385288,63934,1695163,962883,-1599262,-1026817,-1481189],[-991878,-45634,-1212952,-688989,1144662,735349,1059736]],[1,[15,24,35,1,-3,-9,-39],[-4,-6,-9,0,1,2,10],[0,1,2,-2,2,0,-2]],[2,[-4293525,-127600,-5156577,-3022434,4965177,3150034,4484925],[1515722,45046,1820401,1066995,-1752832,-1112041,-1583291],[2138869,63706,2569600,1506104,-2473883,-1569082,-2235018]],[3,[21,24,41,-5,-9,-3,-45],[5,6,10,-1,-2,-1,-11],[-8,-9,-13,4,1,1,15]]]

for r, a, u, v in ROWS:
    assert len(a) == len(u) == len(v) == 7 and all(a)
    for i in range(4):
        for j in range(4-i):
            c = comb(3,i)*comb(3-i,j)*sum(A**i*U**j*V**(3-i-j) for A,U,V in zip(a,u,v))
            assert c == {(0,0): r, (0,1): 6}.get((i,j),0), (r,i,j,c)
assert {r for r,*_ in ROWS} | {(-r)%6 for r,*_ in ROWS} == set(range(6))
print("All 40 bivariate coefficients and residue coverage: PASS")

def representation(n):
    eps = -1 if n%6 in (4,5) else 1
    r = eps*n%6
    m = (eps*n-r)//6
    a,u,v = next((a,u,v) for rr,a,u,v in ROWS if rr==r)
    return [(eps*A,eps*(U*m+V)) for A,U,V in zip(a,u,v)]

for n in range(-100,101):
    pairs = representation(n)
    assert len(pairs)==7 and all(a for a,b in pairs)
    assert [comb(3,j)*sum(a**j*b**(3-j) for a,b in pairs) for j in range(4)] == [n,0,0,0]
print("201 sample evaluations (not needed for proof): PASS")
