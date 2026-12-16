#!/usr/bin/env python3
"""Exact GF16 k=0 multiplier-invariant quotient cover, C3 or C5.
Run: python3 ModelIICyclicSubK030.py 5 matrix.txt
Then: g++ -O3 ExactCover30.cpp -o cover && ./cover matrix.txt
"""
import itertools as I,sys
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
 tr.append(t)
g=int(sys.argv[1]);assert g in (3,5)
G=[]
for a in range(1,q):
 b=1
 for _ in range(g):b=M[b][a]
 if b==1:G.append(a)
assert len(G)==g
rep={}
for x in range(q):
 for y in range(q):rep[x,y]=min(q*M[a][x]+M[sq[a]][y] for a in G)
cells=sorted({(t,rep[x,y]) for t in range(q) for x in range(q) for y in range(q) if (x or y) and (tr[t] or y!=sq[x])})
ci={c:i for i,c in enumerate(cells)};axis={t:len(cells)+i for i,t in enumerate(t for t in range(q) if tr[t])}
rows=[]
for x1,x0,y1,y0 in I.product(range(q),repeat=4):
 L=(x1,x0,y1,y0)
 if not (x1 or y1):continue
 if x1 and y1:
  a=M[y1][inv[x1]];b=y0^M[a][x0]
  if not tr[M[b][sq[inv[a]]]]:continue
 if L!=min((M[a][x1],M[a][x0],M[sq[a]][y1],M[sq[a]][y0]) for a in G):continue
 inds=[]
 for t in range(q):
  x=M[x1][t]^x0;y=M[y1][t]^y0
  i=ci.get((t,rep[x,y]))
  if i is None:break
  inds.append(i)
 else:rows.append(inds)
for t in axis:
 for typ in (0,1):
  inds=sorted({ci[t,rep[x,0] if typ==0 else rep[0,x]] for x in range(1,q)})+[axis[t]]
  rows.append(inds)
nc=len(cells)+len(axis);print('group',G,'columns',nc,'rows',len(rows),flush=True)
assert (nc,len(rows))==((800,6496) if g==5 else (1328,10816))
with open(sys.argv[2],'w') as f:
 f.write(f'{nc} {len(rows)}\n')
 for row in rows:f.write(str(len(row))+' '+' '.join(str(x) for x in row)+'\n')
