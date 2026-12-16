"""Exact F8 witness: no optimizer, external packages or floating point."""
from itertools import product
from functools import reduce
from operator import xor

F=range(8)
def mul(a,b):
    v=0
    while b:
        if b&1: v^=a
        a<<=1
        if a&8: a^=11
        b>>=1
    return v
def smul(t,v):
    return sum(mul(t,(v>>(3*i))&7)<<(3*i) for i in range(3))
def line(a,d):
    return frozenset(a^smul(t,d) for t in F)
def dot(a,b):
    return reduce(xor,(mul((a>>(3*i))&7,(b>>(3*i))&7) for i in range(3)),0)
def B(u):
    return reduce(xor,(v for i,v in enumerate([8,16,42,25]) if u>>i&1),0)
for a,b,c in product(F,repeat=3):
    assert mul(a,mul(b,c))==mul(mul(a,b),c)
    assert mul(a,b^c)==mul(a,b)^mul(a,c)
    assert mul(a,b)==mul(b,a) and mul(a,1)==a
    assert a==0 or any(mul(a,x)==1 for x in F)
params=[(u,64+B(u)) for u in range(16)]
for t,d in enumerate([1,9,8,8,15,10,11,12]):
    O={u^smul(t,B(u)) for u in range(16)}
    assert len(O)==16
    overlap=len(O&line(0,d))
    assert overlap==(4 if t in [2,3] else 8)
    horiz=[a for a in range(64) if a==min(line(a,d)) and not line(a,d)&O]
    assert len(horiz)==(4 if t in [2,3] else 6)
    if t in [2,3]:
        assert max(len(O&line(0,e)) for e in [1+8*y for y in F]+[8])==4
    params.extend((64*t+a,d) for a in horiz)
    print(t,d,len(O),overlap,len(horiz))
blocks=[line(a,d) for a,d in params]
assert len(blocks)==60 and all(len(b)==8 for b in blocks)
covered=set().union(*blocks)
assert len(covered)==480
H=set(range(512))-covered
assert sorted(H)==[130,131,138,139,146,147,154,155,160,161,168,169,176,177,184,185,194,195,202,203,210,211,218,219,224,225,232,233,240,241,248,249]
directions=[1+8*y+64*t for y,t in product(F,repeat=2)]+[8+64*t for t in F]+[64]
assert {smul(t,d) for t in range(1,8) for d in directions}==set(range(1,512))
all_lines={line(a,d) for d in directions for a in range(512)}
all_planes={frozenset(a for a in range(512) if dot(a,n)==c) for n in directions for c in F}
assert len(all_lines)==4672 and len(all_planes)==584
def closed(S):
    return all(not S&b or b<=S for b in blocks)
assert all(not closed(S) or S in blocks for S in all_lines)
assert all(not closed(S) for S in all_planes)
print("PASS: 60 lines, 32 holes, 4672 lines and 584 planes checked")
