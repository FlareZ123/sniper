"""Solver-free verification of a signed capacity-one total-nine array on F_5^3."""
from itertools import product
from collections import Counter
p=5
V=list(product(range(p),repeat=3))
D=[e for e in product((-1,0,1),repeat=3) if next((x for x in e if x),0)==1]
f=[0]*125
for j in (2,6,19,23,34,36,40,53,62,70,75,88,97,105,114,116): f[j]=1
f[10]=-3
for j in (32,54,96,118):f[j]=-1
L={tuple(sorted(25*((b[0]+t*e[0])%p)+5*((b[1]+t*e[1])%p)+(b[2]+t*e[2])%p for t in range(p)))for b in V for e in D}
H=Counter(sum(f[i] for i in l)for l in L)
assert len(D)==13 and len(L)==325 and sum(f)==9 and max(H)<=1
assert H=={1:172,0:116,-1:28,-3:9}
print("PASS",sum(f),dict(sorted(H.items())))
