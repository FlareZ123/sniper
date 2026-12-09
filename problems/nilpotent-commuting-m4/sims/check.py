"""Exact finite check of the type (3,1) eccentricity obstruction over F3."""
from itertools import product
from math import prod

def mul(a,b):
    return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(4))%3
                       for j in range(4)) for i in range(4))

xs=[((0,a,b,c),(0,0,a,0),(0,0,0,0),(0,0,d,0))
    for a,b,c,d in product(range(3),repeat=4) if any((a,b,c,d))]
ys=[((0,0,0,0),(q,0,0,p),(r,p,0,q),(p,0,0,0))
    for p,q,r in product(range(3),repeat=3) if any((p,q,r))]
assert len(xs)==80 and len(ys)==26
assert all(mul(x,y)!=mul(y,x) for x in xs for y in ys)
gl=prod(81-3**i for i in range(4))
counts=[gl//54,gl//324,gl//3888,80*26//2]
assert counts==[449280,74880,6240,1040]
assert sum(counts)==3**12-1
print("commutation pairs rejected:",len(xs)*len(ys),"Jordan counts:",counts,
      "radius-3 vertices:",sum(counts[2:]),"eccentricity-4 vertices:",sum(counts[:2]))
