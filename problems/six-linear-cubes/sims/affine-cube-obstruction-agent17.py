"""Exact finite modular checks; analytic proof does not depend on these."""
from itertools import product, combinations, combinations_with_replacement
from collections import Counter
from math import comb

rows = list(product(range(3), repeat=2))
dirs = [(1,0),(0,1),(1,1),(1,2)]
def sig(a):
    return (0,1,-1)[a % 3]

counts = Counter()
residues = Counter()
tests = 0
for rs in combinations_with_replacement(rows, 6):
    if not any((a*d-b*c)%3 for (a,b),(c,d) in combinations(rs,2)):
        continue
    if not all(sum(sig(a*x+b*y) for x,y in rs)==0 for a,b in dirs):
        continue
    z = rs.count((0,0))
    counts[z] += 1
    assert z in (0,2)
    assert all(rs.count((a,b)) == rs.count((-a%3,-b%3)) for a,b in rows)
    for v in product(range(3), repeat=6):
        if any(sum(w*f(a,b) for w,(a,b) in zip(v,rs))%3
               for f in (lambda a,b:a*a, lambda a,b:a*b, lambda a,b:b*b)):
            continue
        n = sum(map(sig,v))%9
        assert n not in (4,5)
        residues[z,n] += 1
        tests += 1
assert counts == {0:16,2:6}
assert tests == 1566
print("row multisets", sorted(counts.items()))
print("admissible modular intercepts", tests)
print("residues", sorted(residues.items()))

# Independent replay of the four explicit Agent 34 certificates.
certs = [
((-4272825,-197200,-5228613,-2969946,4932813,3167146,4568625),
 (1385288,63934,1695163,962883,-1599262,-1026817,-1481189),
 (-991878,-45634,-1212952,-688989,1144662,735349,1059736)),
((15,24,35,1,-3,-9,-39),(-4,-6,-9,0,1,2,10),(0,1,2,-2,2,0,-2)),
((-4293525,-127600,-5156577,-3022434,4965177,3150034,4484925),
 (1515722,45046,1820401,1066995,-1752832,-1112041,-1583291),
 (2138869,63706,2569600,1506104,-2473883,-1569082,-2235018)),
((21,24,41,-5,-9,-3,-45),(5,6,10,-1,-2,-1,-11),(-8,-9,-13,4,1,1,15))]
for r,(a,u,v) in enumerate(certs):
    assert all(a)
    for i in range(4):
        for j in range(4-i):
            c = comb(3,i)*comb(3-i,j)*sum(a0**i*u0**j*v0**(3-i-j)
                                           for a0,u0,v0 in zip(a,u,v))
            assert c == {(0,0):r,(0,1):6}.get((i,j),0)
print("all forty seven-cube identity coefficients passed")
