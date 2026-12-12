"""Exact coefficient certificate for the quartic curvature inequality.
No external libraries. Every exponent tuple is in sorted-root-gap variables.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product

one = {(0,)*4: 1}

def add(*ps):
    out = Counter()
    for p in ps:
        out.update(p)
    return {k:v for k,v in out.items() if v}

def scale(p,c):
    return {k:c*v for k,v in p.items() if c*v}

def mul(*ps):
    out = one
    for p in ps:
        d = Counter()
        for u,cu in out.items():
            for v,cv in p.items():
                d[tuple(x+y for x,y in zip(u,v))] += cu*cv
        out={k:v for k,v in d.items() if v}
    return out

def sq(p):return mul(p,p)

xs=[{tuple(int(i==j) for j in range(4)):1} for i in range(4)]
roots=[add(*xs[:i+1]) for i in range(4)]
h=[one]
for r in roots:
    h=[add(a,b) for a,b in zip([mul(c,r) for c in h]+[{}],[{}]+h)]
h0,h1,h2,h3,h4=h
pos=scale(mul(add(mul(h0,h2,sq(h3)),mul(h4,h2,sq(h1))),sq(h2)),28)
neg=scale(mul(add(scale(mul(h1,h3),4),scale(sq(h2),-1)),sq(h1),sq(h3)),-27)
p=add(pos,neg)
assert len(p)==372
assert all(sum(k)==12 and c>0 for k,c in p.items())
print('curvature certificate:',len(p),'strictly positive coefficients;',min(p.values()),'to',max(p.values()))
assert 16**200>9**200*4**83
assert 16**12<9**12*4**5
assert 3**283*4**200<8**283
assert 4**7*3**5<9**7
assert Q(3,8)**17>Q(249,1000)**12
assert Q(25,18)**5<Q(1071,1000)**24
assert 4*(Q(1071,1000)-1)/Q(1071,1000)**2<Q(249,1000)
assert Q(28,45)<Q(83,125)
print('8 rational exponent/endpoint comparisons PASS')
