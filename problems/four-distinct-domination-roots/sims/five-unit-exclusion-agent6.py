from itertools import combinations
from fractions import Fraction as Q
def counts(clauses):
    out=[0]*6
    for s in range(32):
        if all(s&c for c in clauses):out[s.bit_count()]+=1
    return out
def bitset(vs):return sum(1<<v for v in set(vs))
count=0
for m in range(1,15):
    C=[bitset([i,(i-1)%4,(i+1)%4]+([4] if m>>i&1 else [])) for i in range(4)]
    assert counts(C)==[0,0,6+m.bit_count(),10,5,1]
    if m.bit_count()==3:
        # x absent, signed cycle dominating sum, x necessarily covered
        assert sum((-1)**s.bit_count() for s in range(16) if all(s&c for c in C))==3
        assert all(s&m for s in range(16) if all(s&c for c in C))
        assert sum((-1)**s.bit_count() for s in range(16) if all((s|16)&c for c in C))==0
    count+=1
for large in range(32):
    if any((large>>i&1) and (large>>((i+1)%5)&1) for i in range(5)):continue
    C=[bitset([i,(i-1)%5,(i+1)%5]) for i in range(5) if not large>>i&1]
    cs=counts(C)
    assert cs[0]==cs[1]==0 and cs[2]<=7 and cs[3:]==[10,5,1]
    count+=1
p=Q(22,25); t=1-p; A=p*(2-p); q=1+5*t*t/p
V=1-t**5-5*p*t**4-p*p*t**3
assert (A,q,V)==(Q(616,625),Q(119,110),Q(9743404,9765625))
assert A<V**5 and A**17*q**3>V**7 and A**5*q>1
print(count,'five-unit local constraint patterns and all exact rational inequalities passed')
