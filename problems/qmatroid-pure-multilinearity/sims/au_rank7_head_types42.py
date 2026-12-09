from collections import Counter
from itertools import product

def deg(x):return x.bit_length()-1
def rem(a,b):
 while a and deg(a)>=deg(b):a^=b<<(deg(a)-deg(b))
 return a
def mul(a,b):
 r=0
 while b:
  if b&1:r^=a
  a<<=1;b>>=1
 return r
def irr(f):
 return all(rem(f,g) for d in range(1,deg(f)//2+1) for g in range(1<<d,1<<(d+1)))
def shift(f):
 g=0;power=1
 for j in range(deg(f)+1):
  if f>>j&1:g^=power
  power=mul(power,3)
 return g
def inv(f):return sum(((f>>i)&1)<<(deg(f)-i) for i in range(deg(f)+1))
I={d:[f for f in range((1<<d)|1,1<<(d+1),2) if irr(f)] for d in range(2,8)}
T=[]
# primary factors as tuple (irreducible,Jordan block exponent)
for f in I[7]:T.append(((f,1),))
for f,g in product(I[2],I[5]):T.append(tuple(sorted(((f,1),(g,1)))))
for f,g in product(I[3],I[4]):T.append(tuple(sorted(((f,1),(g,1)))))
for f,g in product(I[2],I[3]):
 T.append(tuple(sorted(((f,2),(g,1)))))
 T.append(tuple(sorted(((f,1),(f,1),(g,1)))))
assert len(T)==34 and len(set(T))==34
S=set(T);orbits=[]
while S:
 seed=min(S);orb={seed};q=[seed]
 for t in q:
  for F in (shift,inv):
   u=tuple(sorted((F(f),e) for f,e in t))
   if u not in orb:orb.add(u);q.append(u)
 assert orb<=S;S-=orb;orbits.append(sorted(orb))
for i,o in enumerate(orbits):
 t=o[0];f=1;seen=set();cyclic=True
 for p,e in t:
  if p in seen:cyclic=False
  seen.add(p)
  for _ in range(e):f=mul(f,p)
 print(i,'size',len(o),'repr',t,'mod',f if cyclic else 'noncyclic','orbit',o)
