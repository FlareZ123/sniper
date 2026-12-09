"""Exact F16 matching counterexample, based on Agent 16's construction."""
from itertools import combinations
def mul(a,b):
    z=0
    while b:
        if b&1: z ^= a
        b >>= 1
        a <<= 1
        if a&16: a ^= 19
    return z
def inv(a):
    assert a
    return next(b for b in range(1,16) if mul(a,b)==1)
E={a for a in range(16) if mul(mul(a,a),mul(a,a))==a}
assert len(E)==4
c=next(a for a in range(16) if a not in E)
J=sorted({tuple(sorted(mul(a,e) for e in E)) for a in range(1,16)})
assert len(J)==5
kept=sorted(set(range(16))-E-{c^a for a in E})
p,q,*other=kept
assert len(other)==6
subspaces=[{(mul(b,y),y) for y in range(16)} for b in other]
for j in J:
    subspaces += [{(d,y) for d in j for y in j},
                  {(d^mul(c,y),y) for d in j for y in j}]
coords=lambda d,y: (mul(inv(p^q),d^mul(q,y)),mul(inv(p^q),d^mul(p,y)))
maps=[]
for s in subspaces:
    pairs={coords(d,y) for d,y in s}
    assert len(pairs)==16
    m=dict(pairs)
    assert len(m)==16 and len(set(m.values()))==16
    assert all(m[x^y]==m[x]^m[y] for x in range(16) for y in range(16))
    maps.append(m)
assert len(maps)==16
assert len({tuple(m[x] for x in range(16)) for m in maps})==16
for x in range(1,16):
    assert sorted(m[x] for m in maps)==sorted([*range(1,16),x])
edges=[]
for i,j in combinations(range(16),2):
    ker=[x for x in range(16) if maps[i][x]==maps[j][x]]
    if len(ker)>1:
        assert len(ker)==4
        edges.append((i,j,ker))
assert len(edges)==5
assert len({i for a,b,_ in edges for i in [a,b]})==10
assert sorted(x for _,_,ker in edges for x in ker if x)==list(range(1,16))
print('E=',sorted(E),'c=',c,'p,q=',p,q,'kept=',kept)
for i,m in enumerate(maps):
    print(i,tuple(m[x] for x in (1,2,4,8)))
print('edges:',edges)
print('PASS: 16 invertible distinct maps; 15 evaluation identities; 120 pair differences; matching of five edges.')
