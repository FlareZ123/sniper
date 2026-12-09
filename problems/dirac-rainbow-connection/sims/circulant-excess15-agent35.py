"""Exact rational checks used in the +15 circulant refinement."""
from fractions import Fraction as F
from math import factorial
assert F(2009,2048)+F(1,128)<1
assert F(42,41)*F(4,5)<1
assert 48*32+49==1585
assert F(7,8)*1585-2>=F(6,7)*1585
assert F(361,6400)>F(1,26)
assert F(28,10*256)-F(35,100*7)<-F(1,26)
# h/364>2, and exp(2)>5 from its first four terms
assert F(1585,364)>2
assert sum(F(2**i,factorial(i)) for i in range(4))>5
assert sum(F(47,5)**i/factorial(i) for i in range(31))>12000
assert F(6340,12000)*F(12000,11999)**2+F(1,24000)<F(3,4)
assert F(512,5**7)<F(1,4)
for u in range(2,100):
    v=(u+2)//2
    assert u-1<2**v and u-2<2**(v-1)
for u in range(2,100):
    if u not in (5,6,9,10):
        assert u-1<2**((u+5)//4)
for n in [*range(20,28),*range(36,44)]:
    u=n//4
    r=max(2**k for k in range(8) if 2**k<=u and n%(2**k)==0)
    rank=(2*(n-u)-n+2-r+3)//4
    if n!=20: assert u-1<2**rank
print("All exact rational and finite abelian checks passed.")
