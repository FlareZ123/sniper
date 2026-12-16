# Independent rational-canonical primary types and Möbius orbits.
from itertools import product

def deg(f):return f.bit_length()-1
def rem(f,g):
 while deg(f)>=deg(g):f^=g<<(deg(f)-deg(g))
 return f
def mul(f,g):
 r=0
 while g:
  if g&1:r^=f
  f<<=1;g>>=1
 return r
def shift(f):
 r=0;p=1
 for i in range(deg(f)+1):
  if f>>i&1:r^=p
  p=mul(p,3)
 return r
def recip(f):return sum(((f>>i)&1)<<(deg(f)-i) for i in range(deg(f)+1))
I={d:[f for f in range(1<<d,1<<(d+1)) if all(rem(f,g) for e in range(1,d//2+1) for g in range(1<<e,1<<(e+1)))] for d in range(2,8)}
assert [len(I[d]) for d in range(2,8)]==[1,2,3,6,9,18]
# A type is a sorted tuple of (irreducible polynomial, Jordan block length).
T=set()
for p in I[7]:T.add(((p,1),))
for d,e in [(2,5),(3,4)]:
 for p,q in product(I[d],I[e]):T.add(tuple(sorted(((p,1),(q,1)))))
for p,q in product(I[2],I[3]):
 T.add(tuple(sorted(((p,2),(q,1)))))
 T.add(tuple(sorted(((p,1),(p,1),(q,1)))))
assert len(T)==34

def orbit(t):
 s={t};q=[t]
 for u in q:
  for f in [shift,recip]:
   v=tuple(sorted((f(p),k) for p,k in u))
   if v not in s:s.add(v);q.append(v)
 return s
def code(t):
 if len({p for p,k in t})<len(t):return 0
 r=1
 for p,k in t:
  for _ in range(k):r=mul(r,p)
 return r
unseen=T.copy();out=[]
while unseen:
 t=min(unseen);s=orbit(t);assert s<=unseen;unseen-=s
 a=sorted(code(x) for x in s);out.append((a[0],len(s),a))
print(sorted(out));assert all(sum(int(h in a) for h in [0,131,137,151,157,173,251])==1 for _,_,a in out)
# Literal 12 split-anchor stabilizer transformations in original coordinates.
base=[17,34,1,2,4,8,64]
def lin(cols,x):
 r=0
 for j,c in enumerate(cols):
  if x>>j&1:r^=c
 return r
coords={lin(base,i):i for i in range(128)}
G=[]
for hp in range(4,16):
 table=[]
 for x in range(128):
  u=lin(base,x);a,b,c=u&3,(u>>2)&3,u&112
  v=a^rem(mul(hp&3,b),7)^(rem(mul(hp>>2,b),7)<<2)^c
  table.append(coords[v])
 assert len(set(table))==128 and all(table[i]==i for i in [1,2,4])
 G.append(table)
rep=sorted({min(t[x] for t in G) for x in range(128)})
assert rep==list(range(20))+list(range(64,84));print('PASS 34 heads / 7 orbits; split representatives',rep)
