#!/usr/bin/env python3
"""Exact AG(3,8) witness: standard-library arithmetic, all lines and planes."""
from itertools import product

def rem(a,b):
    while a and a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

assert all(rem(67,b) for d in range(1,4) for b in range(1<<d,1<<(d+1)))

def mul(a,b):
    v=0
    while b:
        if b&1: v ^= a
        a <<= 1
        b >>= 1
        if a&64: a ^= 67
    return v

def power(a,n):
    v=1
    while n:
        if n&1: v=mul(v,a)
        a=mul(a,a)
        n>>=1
    return v

E=range(64)
F=tuple(a for a in E if power(a,8)==a)
assert F==(0,1,14,15,22,23,24,25)

def span(basis):
    s={0}
    for b in basis: s |= {x^b for x in s}
    return s

cols=(33,11,52,15,3,40)
def B(a):
    s=0
    for i,c in enumerate(cols):
        if a>>i&1: s ^= c
    return s

assert len({B(a) for a in E})==64
assert all(B(a)!=mul(t,a) for a in range(1,64) for t in F)
T=lambda t,a: a^mul(t,B(a))
assert all(len({T(t,a) for a in E})==64 for t in F)
S=span((1,14,22,36))
assert len(S)==16
axes=sorted({tuple(sorted(mul(v,t) for t in F)) for v in range(1,64)})
assert len(axes)==9
good={}
bad={}
blocks=[frozenset((t,T(t,a)) for t in F) for a in E if a not in S]
for t in F:
    st={T(t,a) for a in S}
    assert len(st)==16
    contained=[set(v) for v in axes if set(v)<=st]
    if contained:
        assert len(contained)==1
        U=contained[0]
        u=min(st-U)
        assert st==U|{u^a for a in U}
        good[t]=min(U-{0})
        blocks += [frozenset((t,a) for a in U),
                   frozenset((t,u^a) for a in U)]
    else:
        bad[t]=st
assert good=={0:1,14:6,15:4,22:10,23:3,24:5}
assert set(bad)=={1,25}
holes=frozenset((t,a) for t,st in bad.items() for a in st)
points=frozenset(product(F,E))
assert len(blocks)==60 and len(holes)==32
assert all(len(l)==8 for l in blocks)
assert sum(map(len,blocks))+len(holes)==len(points)
assert frozenset().union(*blocks,holes)==points
assert all(not l&holes for l in blocks)
assert all(not l&m for i,l in enumerate(blocks) for m in blocks[:i])
# Enumerate all affine lines: 64 transverse directions, 9 horizontal.
all_lines=set()
for b in E:
    for a in E:
        all_lines.add(frozenset((t,a^mul(t,b)) for t in F))
for U in axes:
    for t in F:
        for a in E:
            all_lines.add(frozenset((t,a^u) for u in U))
assert len(all_lines)==4672 and set(blocks)<=all_lines
assert not any(l<=holes for l in all_lines)
# Each of the six horizontal directions is doubled, all other
# directions occur once. Normalize an affine line to its difference set.
def direction(l):
    t,a=min(l)
    return frozenset((u^t,v^a) for u,v in l)
assert len({direction(l) for l in blocks})==54
# Enumerate all affine planes, including horizontal and transverse types.
planes={frozenset((t,a) for a in E) for t in F}
for U in axes:
    cosets={tuple(sorted(a^u for u in U)) for a in E}
    reps=[min(c) for c in cosets]
    assert len(reps)==8
    for b,a in product(reps,repeat=2):
        planes.add(frozenset((t,a^mul(t,b)^u) for t in F for u in U))
assert len(planes)==584 and all(len(P)==64 for P in planes)
assert all(any(P&l and not l<=P for l in blocks) for P in planes)
print("PASS: 60 disjoint lines, 32 singleton holes; 4672 lines and 584 planes checked")
print("Good slices:",good,"bad slices:",sorted(bad))
