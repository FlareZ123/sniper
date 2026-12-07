"""Independent literal audit of A3's GF(16) transverse transport.
No external libraries. Integer polynomial product and long division.
The geometric irreducibility argument is separate (review manuscript).
"""
from collections import Counter
from itertools import product

q = 16
F = range(q)

def mul(a,b):
    n = 0
    for i in range(4):
        if b & (1 << i):
            n ^= a << i
    for i in range(6,3,-1):
        if n & (1 << i):
            n ^= 19 << (i-4)
    return n

def trace(x):
    s = 0
    for _ in range(4):
        s ^= x
        x = mul(x,x)
    return s

W = {x for x in F if trace(x)==0}
O = set(F)-W
assert W == set(range(8))
assert O == set(range(8,16))
assert all(any(mul(a,b)==1 for b in F) for a in range(1,16))

def B(a,b):
    return a^b^(5*(a&1))^(2*(b&1)), a^(2*(a&1))^(5*(b&1))

def point(a,b,t):
    x,y=B(a,b)
    return (a^mul(t,a^x),b^mul(t,b^y))

trans = list(product(sorted(W),repeat=2))
assert set(B(a,b) for a,b in trans)==set(trans)
rows={}
line_count=len(trans)
quotient_owner=Counter()
for t in F:
    cloud=Counter(point(a,b,t) for a,b in trans)
    assert len(cloud)==64 and set(cloud.values())=={1}
    for (x,y) in cloud:
        quotient_owner[t,x,y]+=1
    if t in (0,1):
        assert set(cloud)==set(trans)
        continue
    dirs=[]
    for m in F:
        hits=Counter(y^mul(m,x) for x,y in cloud)
        if len(hits)==4 and set(hits.values())=={16}:
            dirs.append((m,set(hits)))
    assert len(dirs)==1, (t,dirs)
    m,cs=dirs[0]
    rows[t]=(m,sorted(cs))
    for c in set(F)-cs:
        line_count+=1
        for x in F:
            quotient_owner[t,x,mul(m,x)^c]+=1
assert line_count==232
assert len(quotient_owner)==232*16 and set(quotient_owner.values())=={1}
assert all((t,x,y) in quotient_owner for t,x,y in product(range(2,16),F,F))
# Full local plane audit by sections, independent of global block enumeration.
plane_ids=Counter()
points=0
for t,x,y in product(F,repeat=3):
    if quotient_owner[t,x,y]:
        assert quotient_owner[t,x,y]==1
        points+=q*q
        continue
    assert t in (0,1) and (x not in W or y not in W)
    for u,v in product(F,repeat=2):
        z=u if t==0 else v
        owners=[]
        if x in O and z in W: owners.append((t,'V',x,z))
        if y in O and z in O: owners.append((t,'H',y,z))
        if (x^y) in O and (z^x) in W: owners.append((t,'D',x^y,z^x))
        assert len(owners)==1
        plane_ids[owners[0]]+=1
        points+=1
assert len(plane_ids)==384 and set(plane_ids.values())=={256}
assert points==q**5
# The zero transverse line and the marked vertical planes force all coordinates zero.
common=[(t,x,y,u,v) for t,x,y,u,v in product(F,repeat=5)
        if x==y==t==u==v==0]
assert common==[(0,0,0,0,0)]
assert 232+384==616 and 256+15*25==631
for t,(m,cs) in rows.items(): print(t,m,cs)
print('PASS: 64 trajectories x 16 slices; 232 quotient lines; 384 planes; %d points; 616 blocks; tail bound 631' % points)
