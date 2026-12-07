#!/usr/bin/env python3
"""Literal exact order-eight 148-block affine partition and all pair closures.
GF(8)=F2[a]/(a^3+a+1), coordinate packing (t,x,y,u,v), low bits first.
No external libraries. Run Python 3; no randomized search is used.
"""
from itertools import product, combinations
from collections import Counter

Q = 8
W = (0, 2, 4, 6)
O = (1, 3, 5, 7)

def mul(a, b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a & 8:
            a ^= 11
    return z

MT = [[mul(a,b) for b in range(Q)] for a in range(Q)]
INV = [0] + [next(b for b in range(1,Q) if MT[a][b] == 1) for a in range(1,Q)]

def p(t,x,y,u,v):
    return t | x<<3 | y<<6 | u<<9 | v<<12

# Precompute the scalar action, preserving all five field coordinates.
S = [[sum(MT[a][(v>>(3*i))&7] << (3*i) for i in range(5))
      for v in range(Q**5)] for a in range(Q)]
EU, EV = p(0,0,0,1,0), p(0,0,0,0,1)

# A block is (affine origin, independent linear generators).
blocks = []
for a,b in product(W, repeat=2):
    # (t, (1+t)*a+t*b, t*a+b+t*b^2, u,v)
    blocks.append((p(0,a,b,0,0), (p(1,a^b,a^MT[b][b],0,0),EU,EV)))

slope = (None,None,7,4,3,6,5,2)
extra = (None,None,1,4,1,6,1,2)
for t in range(2,8):
    trans = {(MT[1^t][a]^MT[t][b], MT[t][a]^b^MT[t][MT[b][b]]) for a,b in product(W,repeat=2)}
    assert len(trans) == 16
    assert trans == {(x,MT[slope[t]][x]^c) for x in range(8) for c in (0,extra[t])}
    for c in range(8):
        if c not in (0,extra[t]):
            blocks.append((p(t,0,c,0,0), (p(0,1,slope[t],0,0),EU,EV)))

# Marked slice t=0 uses normal z=u, t=1 uses z=v.
for t in (0,1):
    def lift(x,y,z):
        return p(t,x,y,z,0) if t==0 else p(t,x,y,0,z)
    free = EV if t==0 else EU
    def d(x,y,z):
        return lift(x,y,z)^lift(0,0,0)
    for a,c in product(O,W):
        blocks.append((lift(a,0,c),(d(0,1,0),free)))
    for b,c in product(O,O):
        blocks.append((lift(0,b,c),(d(1,0,0),free)))
    for e,c in product(O,W):
        blocks.append((lift(0,e,c),(d(1,1,1),free)))

assert len(blocks)==148
assert Counter(len(dirs) for _,dirs in blocks)=={3:52,2:96}

def span(dirs):
    out=[0]
    for d in dirs:
        out=[v^S[a][d] for a in range(8) for v in out]
    return out

owner=[-1]*(Q**5)
common=set(range(Q**5))
for i,(o,dirs) in enumerate(blocks):
    vv=span(dirs)
    assert len(vv)==len(set(vv))==Q**len(dirs)
    common.intersection_update(vv)
    for v in vv:
        z=o^v
        assert owner[z]==-1
        owner[z]=i
assert all(i>=0 for i in owner)
assert common=={0}

# Row-echelon basis with normalized pivot in highest nonzero field coordinate.
class Basis:
    def __init__(self):
        self.rows=[0]*5
        self.rank=0
    def add(self,v):
        for i in range(4,-1,-1):
            c=(v>>(3*i))&7
            if not c: continue
            if self.rows[i]:
                v ^= S[c][self.rows[i]]
            else:
                self.rows[i]=S[INV[c]][v]
                self.rank+=1
                return True
        return False
    def contains(self,v):
        for i in range(4,-1,-1):
            c=(v>>(3*i))&7
            if c:
                if not self.rows[i]: return False
                v^=S[c][self.rows[i]]
        return True
    def vectors(self):
        return span([r for r in self.rows if r])

hist=Counter()
for i,j in combinations(range(len(blocks)),2):
    origin,di=blocks[i]
    oj,dj=blocks[j]
    b=Basis()
    for v in (*di,*dj,origin^oj): b.add(v)
    initial=b.rank
    steps=0
    while b.rank<5:
        expanded=False
        for v in b.vectors():
            k=owner[origin^v]
            ok,dk=blocks[k]
            # This block intersects the affine hull. Its entire block must be
            # added by saturation; adding its generators gives the new hull.
            if any(not b.contains(d) for d in (*dk,ok^origin)):
                for d in (*dk,ok^origin): b.add(d)
                expanded=True
                steps+=1
                break
        assert expanded,(i,j,b.rank)
    hist[(initial,steps)]+=1
print('blocks',len(blocks),'points',len(owner),'dimensions',dict(Counter(len(d) for _,d in blocks)))
print('tight common direction count',len(common))
print('all pair closures',sum(hist.values()),'histogram',sorted(hist.items()))
