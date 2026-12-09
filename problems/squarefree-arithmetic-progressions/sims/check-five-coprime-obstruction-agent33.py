from itertools import combinations, permutations, product
from math import gcd, prod

# Tiny lemma: each square-free ternary word of length four uses all symbols.
for w in product(range(3), repeat=4):
    sf=all(w[i]!=w[i+1] for i in range(3)) and w[:2]!=w[2:]
    if sf:
        assert len(set(w))==3

p,b=1225762760694,10542635938753
ds=[p]+[b-i*p for i in range(4)]
assert p%6==0 and gcd(p,b)==1 and b>3*p
assert all(gcd(s,t)==1 for s,t in combinations(ds,2))
mn=min(min(h*s%t,(-h*s)%t) for s,t in permutations(ds,2) for h in range(1,1001))
assert mn==220314750
res=[0]+[-i*p for i in range(4)]
m=prod(ds)
A=sum(r*(m//d)*pow(m//d,-1,d) for r,d in zip(res,ds))%m
assert A%p==0
for i,d in enumerate(ds[1:]):
    assert (A+i*p)%d==0 and (A+b)%d==0
    assert (A+b)-(A+i*p)==d
print("steps:",ds,"minimum resonance residual:",mn,"CRT verified")
