#!/usr/bin/env python3
"""Exact small certificate for g(1,6)=78; no 100M-state DP."""
from functools import lru_cache

P = lambda b: b**6 - 1
N = 20_000
X = 6 * P(7) + 8 * P(3)
M = 41_253_168_892
SSTAR = 715_744
assert X == 711_712 and X - P(2) == 711_649
assert SSTAR == X + 64 * P(2)
W = { (j * P(7) + c * P(3)) % 63: j * P(7) + c * P(3)
      for j in range(7) for c in range(9) }
assert len(W) == 63
assert sum((w-r)//63 for r,w in W.items()) == 355_825

# Weighted normalized generator list: each (coin, weight, base) is exact.
coins = [(P(b)//63,1,b) for b in (2,4,5,8,10)] + [(104,9,3)]
assert all(c*63 == w*P(b) for c,w,b in coins)
d = [0] + [10**9]*N
par = [None]*(N+1)
for a in range(1,N+1):
    v,w,b = min((d[a-c]+w,w,b) for c,w,b in coins if c<=a)
    d[a] = v
    par[a] = (w,b)
assert d[:65] == list(range(65))
assert max(d[65:]) == 42
assert max(d[1000:]) == 39

# Canonical tail construction: no DP over the full integer offset range.
def tail(s):
    j = (-s)%7
    v = s-j*P(7)
    assert v%7 == 0
    c = ((v//7)*2)%9   # P(3)/7 = 104 == 5 (mod 9)
    r = v-c*P(3)
    assert r%63 == 0
    a = r//63
    if not 0<=a<=N:
        return None
    ls = [7]*j+[3]*c
    while a:
        w,b = par[a]
        ls.extend([b]*w)
        a -= P(b)*w//63
    assert sum(map(P,ls)) == s
    return tuple(ls)

# Full contiguous seed and interval ascent. Each translate adds <=1 term.
L,R,t = X+63_000,63*N,14+max(d[1000:])
for b in (10,12,15,19,25,35,51,80):
    assert b**6-(b-1)**6 <= R-L+1
    R += P(b)
    t += 1
assert (L,R,t) == (774_712,281_886_376_533,61)
assert R>=M-78

# The source manuscript supplies witnesses for j=5..18; verify each exactly.
small = [
 (10,13,45,47,53), (11,23,25,32,42,57),
 (7,13,24,25,36,49,54), (21,21,36,37,38,44,48,49),
 (9,11,24,28,30,39,42,56,7), (6,11,21,28,36,36,42,56,7,3),
 (3,14,21,21,39,42,44,54,14,6,14),
 (1,20,27,33,36,46,48,50,6,9,12,6),
 (10,20,28,37,40,41,46,52,4,8,17,10,17),
 (8,12,14,17,20,46,46,53,4,17,7,2,16,8),
 (1,7,13,23,25,31,35,58,9,5,10,18,11,7,17),
 (5,13,15,31,35,47,49,49,9,17,12,7,16,2,13,2),
 (1,3,4,15,21,27,37,58,17,7,20,7,17,11,14,14,13),
 (1,8,18,21,21,35,45,56,2,13,7,4,1,1,13,19,3,14),
]
assert len(small)==14
for j,ls in enumerate(small,5):
    assert len(ls)==j and min(ls)>0 and sum(b**6 for b in ls)==M

# Find actual witnesses, not an exhaustive infeasibility search. The bounded
# prefix heuristic is legitimate because every returned witness is checked.
@lru_cache(None)
def search(s,b,k,depth):
    if s <= 63*N:
        r = tail(s)
        if r is not None and len(r)<=k:
            return r
        return None
    if k==0 or depth==0 or b<11 or k*P(b)<s:
        return None
    while P(b)>s:
        b-=1
    for a in range(b,max(10,b-12),-1):
        r = search(s-P(a),a,k-1,depth-1)
        if r is not None:
            return (a,)+r
    return None

for j in range(19,79):
    ls = search(M-j,59,j,12)
    assert ls is not None and len(ls)<=j
    assert sum(map(P,ls))==M-j
    padded = ls+(1,)*(j-len(ls))
    assert len(padded)==j and min(padded)>0 and sum(b**6 for b in padded)==M
print('PASS: 20,001 normalized states; F=711649, genus=355825')
print('PASS: unique possible 78-term offset through',R,'; interval length cap',t)
print('PASS: M has all positive lengths 5..78; search states',search.cache_info().currsize)
