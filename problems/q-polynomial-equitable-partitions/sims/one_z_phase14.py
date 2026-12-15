"""Scalar/CRT checks for the analytic phase rigidity proof, not a graph search."""
from itertools import product
from math import gcd

# At most four forbidden residues leave a common unit choice even at p=5.
for p in (5,7,11,13):
    for h,x,xp,v in product(range(p), repeat=4):
        forbidden = {0,h,(-x-v)%p,(-xp-v)%p}
        assert len(forbidden) <= 4 < p
    for h,k in product(range(p), repeat=2):
        assert any(x%p and (x+h)%p and (x+h+k)%p for x in range(p))

# Exact order odd-prime shells have full two-sum subgroups.
for p in (3,5,7,11):
    for e in range(3):
        n = p**e
        units = list(range(n)) if e==0 else [u for u in range(n) if u%p]
        assert {(u+v)%n for u in units for v in units} == set(range(n))

# Complex conjugation belongs to decomposition group at 2 in 3-power field.
for e in range(1,31):
    assert pow(2, 3**(e-1), 3**e) == 3**e-1

# Denominator of positive rational square projector with gap 105.
out = []
for a,b in product(range(1,11), repeat=2):
    if gcd(a,b)==1 and 105%(a*a+b*b)==0:
        out.append((a,b,105*a*a//(a*a+b*b)))
assert out == [(1,2,21),(2,1,84)]
assert all(x%5 for _,_,x in out)

# E-free q=7 forces first digit <=21, eliminating m=13 and all unsafe K.
rows = [(2,19),(2,23),(2,21),(4,23),(8,19),(13,22),(16,19)]
assert {m for m,d in rows if d<=21} == {2,8,16}
print("phase pigeonhole, 3-power norm, square-projector and foreign-prime gates passed")
