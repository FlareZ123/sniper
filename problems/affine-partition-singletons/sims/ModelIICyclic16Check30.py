#!/usr/bin/env python3
"""Exact GF16 full-multiplier residual cross-span check."""
from itertools import product
q=16
def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&q:a^=19
 return c
M=[[mul(a,b) for b in range(q)] for a in range(q)]
sq=[M[x][x] for x in range(q)]
inv=[0]+[next(y for y in range(1,q) if M[x][y]==1) for x in range(1,q)]
tr=[]
for x in range(q):
 t=0
 for _ in range(4):t^=x;x=sq[x]
 assert t in (0,1);tr.append(t)
E=[x for x in range(q) if tr[x]];K=[x for x in range(q) if not tr[x]]
def label(x,y):
 if x==0:return q if y else -1
 return M[y][sq[inv[x]]]
def vec(x1,x0,y1,y0):return [label(M[x1][t]^x0,M[y1][t]^y0) for t in range(q)]
def mask(v):
 assert all(0<=l<=q for l in v)
 return sum(1<<(t*(q+1)+l) for t,l in enumerate(v))
H=sum(1<<(t*(q+1)+1) for t in K)
bad=[]
for A,B in product(range(1,q),repeat=2):
 S={M[A][k^1]^M[B][sq[sq[sq[inv[k]]]]^1] for k in range(1,q)}
 V={0}
 for v in S:
  if not tr[v]:V|={d^v for d in V}
 if len(V)<8:
  assert V=={0,1,6,7}
  bad.append((A,B,tuple(sorted(V))))
assert len(bad)==20
count=0
for A,B,V in bad:
 seen=set()
 for d in E:
  D=tuple(sorted(d^v for v in V))
  if D in seen:continue
  seen.add(D);other=sorted(set(E)-set(D));base=[]
  for d0 in D:base.append((0,1,inv[A],M[inv[A]][d0]^1))
  for e in other:base.append((1,e^B,0,sq[B]))
  used=H
  for line in base:
   bm=mask(vec(*line));assert not used&bm;used|=bm
  cand=0
  for lam,a,beta in product(E,range(q),range(1,q)):
   b=a^M[lam][beta];line=(1,a,beta,M[beta][b])
   bm=mask(vec(*line))
   if not used&bm:cand+=1
  print(A,B,D,'compatible mixed',cand)
  assert cand==0
  count+=1
assert count==40
print('PASS: all 225 parameter pairs classified; 40 exceptional cases exhausted')
