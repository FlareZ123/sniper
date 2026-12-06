#!/usr/bin/env python3
"""Independent exact proof certificate verifier; standard library only."""
import json,sys
from functools import reduce
from operator import xor
Z=frozenset(); O=frozenset({(0,0,0)})
def plus(*ps):return reduce(xor,ps,Z)
def times(a,b):
 c=set()
 for m in a:
  for n in b:
   t=tuple(x+y for x,y in zip(m,n))
   if t in c:c.remove(t)
   else:c.add(t)
 return frozenset(c)
def prod(*ps):return reduce(times,ps,O)
def powp(a,n):
 b=O
 while n:
  if n&1:b=times(a,b)
  a=times(a,a);n>>=1
 return b
l,s,d=map(lambda m:frozenset({m}),[(1,0,0),(0,1,0),(0,0,1)])
r=plus(d,powp(s,2));z=plus(r,times(l,s));c=plus(l,s)
h=[O,Z,Z,O]
for i in range(4,32):h.append(plus(z if i==4 else Z,*(times(v,h[i-j]) for j,v in [(2,l),(3,O),(4,z),(5,c)] if i>=j)))
H,K,G=h[11],h[13],h[9];Fn=plus(H,times(r,K))
C=plus(prod(powp(K,2),s),prod(r,Fn,K),powp(Fn,2),prod(powp(r,2),G,s))
D=plus(times(plus(O,powp(s,3),G,times(s,r),times(plus(powp(r,2),s),K),h[15]),s),times(plus(O,times(r,s)),Fn))
U=plus(powp(r,4),prod(powp(r,2),s),powp(s,2));M=h[17];R=h[25];Jn=plus(times(s,h[19]),times(Fn,R))
L=plus(prod(Fn,h[21],s,G),times(U,plus(prod(r,R,powp(s,2),G),prod(K,Jn,s))),prod(powp(r,3),Fn,Jn,s))
Q=plus(prod(powp(R,2),powp(s,2),G),prod(Fn,Jn,R),powp(Jn,2),prod(powp(Fn,2),M,G))
def unpack(p):
 q=frozenset(map(tuple,p));assert len(q)==len(p) and all(len(m)==3 and min(m)>=0 for m in q);return q
j=json.load(open(sys.argv[1] if len(sys.argv)>1 else 'twofat91-cert.json'));nodes=[];base=[C,D,L,Q]
for i,(p,uses) in enumerate(j['nodes']):
 p=unpack(p)
 if not uses:assert p in base
 else:
  for a,q in uses:assert 0<=a<i
  assert p==plus(*(times(nodes[a],unpack(q)) for a,q in uses)),i
 nodes.append(p)
T=[plus(*(powp(s,i) for i in [32,29,26,23,20,14,11,8,2])),plus(times(d,powp(s,2)),*(powp(s,i) for i in [28,25,19,10,7,4])),plus(times(l,powp(s,2)),*(powp(s,i) for i in [30,27,21,12]))]
assert [nodes[i] for i in j['targets']]==T
print('Independent GF(2) certificate verification PASS',len(nodes),'nodes',sum(map(len,nodes)),'monomials')
