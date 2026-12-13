from fractions import Fraction
from functools import lru_cache

E=[(0,1),(0,2),(0,5),(1,5),(1,7),(2,7),(2,3),(3,4),(3,6),(4,6),(4,7),(5,6)]
C=[1<<i for i in range(8)]
for i,j in E:C[i]|=1<<j;C[j]|=1<<i
assert all(c.bit_count()==4 for c in C)
@lru_cache(None)
def p(S,v):
    if not (S>>v&1): return Fraction(0)
    return sum((Fraction(1) if i==v else p(S&~C[i],v)) for i in range(8) if S>>i&1)/S.bit_count()
P=[p(255,v) for v in range(8)]
assert P==[Fraction(n,32) for n in (11,11,14,11,11,10,10,14)]
print(P)
