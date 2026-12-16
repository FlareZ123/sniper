"""Exact F16 minimum witness. All arithmetic in GF(2)[a]/(a^4+a+1)."""
from itertools import product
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
U_basis=(1,2,4,8,16,192)
B_basis=(23,242,155,87,25,198)
def lin(bits,bs):
 z=0
 for j,b in enumerate(bs):
  if (bits>>j)&1:z^=b
 return z
U=[lin(k,U_basis) for k in range(64)]
B=[lin(k,B_basis) for k in range(64)]
params=[(u,256+b) for u,b in zip(U,B)]
Ds=[1+16*y for y in F]+[16]
reps=[];counts=[]
for t in F:
 O={u^smul(t,b) for u,b in zip(U,B)}
 assert len(O)==64
 scores=[len(line(0,d)&O) for d in Ds]
 j=max(range(17),key=lambda j:scores[j]);d=Ds[j];overlap=scores[j]
 assert overlap in (8,16)
 reps.append(d)
 h=[a for a in range(256) if a==min(line(a,d)) and not line(a,d)&O]
 assert len(h)==16-64//overlap
 counts.append((t,d,overlap,len(h)))
 params.extend((256*t+a,d) for a in h)
 print(t,d,overlap,len(h))
blocks=[line(a,d) for a,d in params]
assert len(blocks)==248 and all(len(b)==16 for b in blocks)
covered=set().union(*blocks)
assert len(covered)==3968
H=set(range(4096))-covered
assert len(H)==128 and len(set(x>>8 for x in H))==2
Ds3=[1+16*y+256*t for y,t in product(F,repeat=2)]+[16+256*t for t in F]+[256]
assert all(not line(a,d)<=H for a in H for d in Ds3)
assert 256 in {d for a,d in params} and len(set(reps))>=2
print('PASS: 248 lines, 128 singletons, no hole line, directions span; horizontal directions',reps)
