"""Exact local high-profile check for the s=6 forced spread theorem."""
from itertools import combinations
I=273
H=[x for x in range(512) if all((x&l).bit_count()%2==0 for l in (127,155,276))]
def ev(t,x): return (t&7 if x&1 else 0)^((t>>3)&7 if x&2 else 0)^((t>>6)&7 if x&4 else 0)
def rank(xs):
 b={}
 for x in xs:
  while x:
   p=x.bit_length()-1
   if p not in b: b[p]=x;break
   x^=b[p]
 return len(b)
spaces=set()
for a,b,c in combinations(H[1:],3):
 S=frozenset((0,a,b,c,a^b,a^c,b^c,a^b^c))
 if len(S)==8: spaces.add(S)
Us=[S for S in spaces if all(len({ev(t,x)^j for t in S for j in (0,x)})==8 for x in range(1,8))]
assert len(Us)==226
W1=frozenset((0,95,171,244,I,334,442,485)); W2=frozenset((0,106,157,247,I,379,396,486))
assert set(S for S in spaces if all(rank(ev(t,x) for x in (1,2,4))==3 for t in S if t))=={W1,W2}
fl=[]
for m in range(1,256):
 S={x for x in range(8) if m>>x&1}; sz=len(S)
 if sz&(sz-1): continue
 D={x^min(S) for x in S}
 if rank(D)!=sz.bit_length()-1: continue
 fl.append((S,D,16//sz))
P={}
for A,d,w in fl:
 for B,e,v in fl:
  if A&B and w+v>16: continue
  if rank(d|e)==2 and not A&B or rank(d|e)==3 and A&B:
   f=tuple(w*(x in A)+v*(x in B) for x in range(8))
   P.setdefault(f,set()).add(tuple(sorted((w,v))))
qUs=[]
for S in Us:
 co={x:0 for x in S};r=0
 for t in H:
  if t not in co:
   for v,n in list(co.items()):co[t^v]=n^(1<<r)
   r+=1
 assert r==3
 qUs.append((S,co))
counts=[]
for p,a in [(2,1),(2,2),(4,1),(4,2),(4,3),(4,4),(6,2),(6,4),(10,2),(10,4),(12,1),(12,2),(12,3),(12,4),(14,1),(14,2)]:
 w0=dict(zip((95,99,106,157,171,244,247,253),(p,a,16-p-a,16-p,p,p-a,16-p,a)))
 w0.update({x^I:m for x,m in list(w0.items())})
 V=W1 if p>8 else W2
 heavy=frozenset(t for t in V if w0.get(t,0)==max(p,16-p))
 assert len(heavy)==4 and rank(t^min(heavy) for t in heavy)==2
 U=[]
 for S,co in qUs:
  f=[16]*8
  for t,m in w0.items():f[co[t]]-=m
  if tuple(f) not in P:continue
  U.append(S); assert S&V=={0}
  if max(p,16-p)==14:
   assert all(f[co[t]]==(10 if t in (0,I) else 2) for t in V)
   assert P[tuple(f)]=={(2,8)}
 print(p,a,'allowed',len(U),'forced spread',sorted(V))
 counts.append(len(U))
assert counts==[16,32,16,48,16,32,16,32,16,32,16,48,16,32,16,32]
print('PASS: forced spread in every s=6 profile; weight-14 low geometry exact')
