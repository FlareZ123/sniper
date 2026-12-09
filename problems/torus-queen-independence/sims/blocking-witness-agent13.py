"""Exact 37-point blocker and sharp a=4 signed-capacity witness."""
from itertools import product
p=5
masks=(1196104,1082523,4484360,28381250,17318756)
S={(i//5,i%5,z) for z,v in enumerate(masks) for i in range(25) if (v>>i)&1}
assert len(S)==37
V=list(product(range(p),repeat=3))
D=[e for e in product((-1,0,1),repeat=3) if any(e) and next(x for x in e if x)==1]
lines=set()
for e in D:
    L={tuple(sorted(tuple((x+t*y)%p for x,y in zip(b,e)) for t in range(p))) for b in V}
    assert len(L)==25 and all(S.intersection(l) for l in L)
    assert all(sum(1-(v in S) for v in l)<=4 for l in L)
    lines.update(L)
assert len(lines)==325 and 4*25-sum(1-(v in S) for v in V)==12
print("PASS: 37-point blocker, signed deficit 12")
