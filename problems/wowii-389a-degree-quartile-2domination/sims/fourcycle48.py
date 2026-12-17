#!/usr/bin/env python3
"""Exact local certificate for Agent48 four-cycle switching and transversal."""
from fractions import Fraction as F
from itertools import product

T = [(a+b, F(int(a==0)+int(b==0),2), F(int(a==1)+int(b==1),2))
     for a,b in product(range(3), repeat=2) if a+b]
L = [{(F(1), F(0))}]
for r in range(1,9):
    L.append({(z*u,z*v+o*u) for k,u,v in T if k<=r
              for z,o in L[r-k]})
Z = [max(z for z,o in row) for row in L]
O = [max(z+o for z,o in row) for row in L]
assert Z == list(map(F, [1])) + [F(1,2),F(1,2),F(1,4),F(1,4),
                                     F(1,8),F(1,8),F(1,16),F(1,16)]
assert O == [F(1),F(1),F(1),F(1,2),F(1,2),F(1,4),F(1,4),F(1,8),F(1,8)]
W = {2:3,3:2,4:2,5:1,6:0,7:-1,8:-2,9:-2,10:-2}
assert sum(W[d] for d in range(3,11)) == -2
assert all(0 <= W[d]-W[d+1] <= 1 for d in range(2,10))
assert min(W.values()) == -2
checked = bad = 0
for mask in range(4):
    adj = [{(i-1)%4,(i+1)%4} for i in range(4)]
    for i in range(2):
        if mask & (1<<i):
            adj[i].add(i+2)
            adj[i+2].add(i)
    k = [len(a) for a in adj]
    for h in product(range(2,11), repeat=4):
        if any(d<t for d,t in zip(h,k)):
            continue
        checked += 1
        z = [Z[d-t] for d,t in zip(h,k)]
        o = [O[d-t] for d,t in zip(h,k)]
        Q = [sum(z[v] if v in adj[s] else o[v]
                 for v in range(4) if v!=s) for s in range(4)]
        if min(Q)>=1:
            bad += 1
            assert sum(W[d] for d in h)>=0, (mask,h,Q)
assert checked == 21025
assert F(1) + F(63,200) - F(3,20) == F(233,200)
assert F(233,200)*F(5,233) == F(1,40)
print("PASS", checked, "local profiles;",bad,"non-improving profiles obey dual")
print("Signed degree sum -2; near-factor edge charge 1; transversal charge 233/200")
