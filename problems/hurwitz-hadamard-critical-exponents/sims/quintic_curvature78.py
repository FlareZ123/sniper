from collections import Counter
from fractions import Fraction as Q
n=5
one={(0,)*n:1}
def add(*ps):
 c=Counter()
 for p in ps:c.update(p)
 return {k:v for k,v in c.items() if v}
def scale(p,c):return {k:c*v for k,v in p.items() if c*v}
def mul(*ps):
 o=one
 for p in ps:
  d=Counter()
  for u,cu in o.items():
   for v,cv in p.items():d[tuple(x+y for x,y in zip(u,v))]+=cu*cv
  o={k:v for k,v in d.items() if v}
 return o
def sq(p):return mul(p,p)
xs=[{tuple(int(i==j) for j in range(n)):1} for i in range(n)]
roots=[add(*xs[:i+1]) for i in range(n)]
h=[one]
for r in roots:h=[add(a,b) for a,b in zip([mul(c,r) for c in h]+[{}],[{}]+h)]
h0,h1,h2,h3,h4,h5=h
pos=mul(add(mul(h0,h2,sq(h3)),mul(h2,h4,sq(h1))),sq(h2))
neg=mul(add(scale(mul(h1,h3),4),scale(sq(h2),-1)),sq(h1),sq(h3))
# b <= 1/4 + a/4 + 3c/10
ap=mul(h0,h2,sq(h3),sq(h2));cp=mul(h2,h4,sq(h1),sq(h2));p=add(scale(ap,5),scale(cp,6),scale(neg,-5))
assert len(p)==5308 and all(sum(k)==18 and v>0 for k,v in p.items())
print(len(p), min(p.values()), max(p.values()))
