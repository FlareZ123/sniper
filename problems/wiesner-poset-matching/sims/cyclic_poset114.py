"""Exact certificate replay for the order-8205 cyclic Boolean-extension poset.
No external dependencies or matching solver.  Python 3.10+.
"""
from itertools import combinations

SEED = (1, 3, 2, 0, 8, 5)
PICKS = {
    2: {191,223,253,255,319,351,381,383,443,447,475,479,507,509,511},
    3: {127,191,223,255,367,379,381,383,431,443,447,477,479,495,509,511},
}
EXPECTED = (248,248,250,676,228,455)

def up(z):
    return (z & 7).bit_count() >= 2 and (z & 56).bit_count() >= 2 and bool(z & 9)

def pred(z):
    if not up(z):
        return set()
    return {x for x in range(64) if x & z == x and
            all(not (z >> i & 1) or (x >> i & 1) or not up(z ^ (1 << i))
                for i in range(6))}

PRED = tuple(pred(z) for z in range(64))

def cover(N, L, R, pick):
    lc, rc = set(), set()
    for z in range(N):
        x, y = L(z), R(z)
        if x and y:
            if pick(z): lc |= x
            else: rc |= y
    for z in range(N):
        assert L(z) <= lc or R(z) <= rc
    return len(lc), len(rc)

def embed(cs, x):
    return sum(1 << c for j,c in enumerate(cs) if x >> j & 1)

def project(cs, z):
    return sum(1 << j for j,c in enumerate(cs) if z >> c & 1)

def at(cs,z):
    t = project(cs,z)
    outside = z ^ embed(cs,t)
    return {outside | embed(cs,x) for x in PRED[t]}

def block(k):
    return tuple((c+k)%13 for c in SEED)

def normalize(k):
    union = list(SEED)
    for c in block(k):
        if c not in union: union.append(c)
    return len(union), tuple(union.index(c) for c in block(k))

# Independent literal minimality, not merely the one-deletion rule.
for z in range(64):
    direct = {x for x in range(64) if x & z == x and up(z) and
              not any(w != z and x & w == x and w & z == w and up(w)
                      for w in range(64))}
    assert direct == PRED[z]

assert all(sum(e in block(i) for i in range(13)) == 6 for e in range(13))
assert max(len(set(block(i)) & set(block(j))) for i,j in combinations(range(13),2)) == 3
assert all(any(z >> i & 1 and z.bit_count()==4 and 0 in PRED[z] for z in range(64)) for i in range(6))
mixed=[]
for a in range(64):
    L=lambda z: {x for x in range(64) if a|x==z}
    R=lambda z: PRED[z]
    mixed.append(sum(cover(64,L,R,lambda z:len(L(z))<len(R(z)))))
assert max(mixed)==31
print('mixed maximum',max(mixed))
for k in range(1,7):
    n,cs=normalize(k); N=1<<n
    L=lambda z:at(tuple(range(6)),z)
    R=lambda z:at(cs,z)
    pick=lambda z: z in PICKS[k] if k in PICKS else k!=4
    l,r=cover(N,L,R,pick)
    assert l+r==EXPECTED[k-1]
    assert (l+r)*(1<<(13-n))+26<4101
    print('shift',k,'union',n,'right coordinates',cs,'cover',l,r,'lifted+extras',(l+r)*(1<<(13-n))+26)
print('PASS: all literal predecessor sets, 64 mixed covers, six shift covers, incidence and witnesses')
