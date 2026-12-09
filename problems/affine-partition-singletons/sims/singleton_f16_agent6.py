"""Exact rank-one additive transversal witness over GF(16)."""
from itertools import product
from functools import reduce
from operator import xor
q=16
F=range(q)
def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&q:a^=19
 return c
T=[[mul(a,b) for b in F] for a in F]
def smul(t,v):return sum(T[t][(v>>(4*i))&15]<<(4*i) for i in range(3))
def line(a,d):return frozenset(a^smul(t,d) for t in F)
def dot(a,b):return reduce(xor,(T[a>>(4*i)&15][b>>(4*i)&15] for i in range(3)),0)
def B(u):
 x,y=u&15,u>>4
 z=(x>>1)&1
 f={0:0,1:4,10:14,11:10}[y]
 g={0:0,1:9,10:1,11:8}[y]
 return (z^f)|((x^z^g)<<4)
U=[x+16*y for x in F for y in [0,1,10,11]]
params=[(u,256+B(u)) for u in U]
Ds=[1+16*y for y in F]+[16]
reps=[]
for t in F:
 O={u^smul(t,B(u)) for u in U}
 assert len(O)==64
 d=1+16*t
 overlap=len(line(0,d)&O)
 assert overlap==(8 if t in [3,11,15] else 16)
 reps.append(d)
 h=[a for a in range(256) if a==min(line(a,d)) and not line(a,d)&O]
 assert len(h)==(8 if t in [3,11,15] else 12)
 params.extend((256*t+a,d) for a in h)
 print(t,d,overlap,len(h))
blocks=[line(a,d) for a,d in params]
assert len(blocks)==244 and all(len(b)==16 for b in blocks)
covered=set().union(*blocks)
assert len(covered)==3904
H=set(range(4096))-covered
assert len(H)==192 and set(x>>8 for x in H)=={3,11,15}
Ds3=[1+16*y+256*t for y,t in product(F,repeat=2)]+[16+256*t for t in F]+[256]
assert all(not line(a,d)<=H for a in H for d in Ds3)
assert all(any(dot(n,d) for a,d in params) for n in Ds3)
print('PASS: 244 lines, 192 singletons, no hole line, directions span; horizontal directions',reps)
