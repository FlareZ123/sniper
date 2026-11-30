"""Exact check of one zero-residue K4 obstruction; no dependency beyond stdlib."""
from itertools import combinations, permutations
from math import gcd
a,b,c=132412515,426223681,887341853
x=(0,a,b,c)
A=177478036429069638278092431145089514992448652058195
d=tuple(x[j]-x[i] for i,j in combinations(range(4),2))
assert d==(a,b,c,b-a,c-a,c-b)
assert len(set(d))==6
assert gcd(a,c-b)==gcd(b,c-a)==gcd(c,b-a)==1
for i,j in combinations(range(4),2):
    p=x[j]-x[i]
    assert (A+x[i])%p==0 and (A+x[j])%p==0
    assert (A+x[j])//p-(A+x[i])//p==1
minimum=min(min(h*p%q, q-h*p%q)
            for p,q in permutations(d,2) for h in range(1,1001))
assert minimum>1000
print("six consecutive-progression edges verified; min pairwise residual =",minimum)
