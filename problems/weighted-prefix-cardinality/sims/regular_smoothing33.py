#!/usr/bin/env python3
"""Exact diagnostics for acyclic-tag smoothing."""
from fractions import Fraction as F
from itertools import product
import random

def mul(a,b):
 z=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):z[i+j]+=x*y
 return z

def add(a,b):
 assert len(a)==len(b)
 return [x+y for x,y in zip(a,b)]

def den(edges,S):
 S=tuple(sorted(S)); V=set(S); out=[0]*(len(S)+1)
 for bits in product(range(2),repeat=len(S)):
  f={s:edges[s][b] for s,b in zip(S,bits)}
  ok=True
  for s in S:
   seen=set()
   while s in V:
    if s in seen:ok=False;break
    seen.add(s);s=f[s]
   if not ok:break
  if ok:out[bits.count(0)]+=1
 return out

def numerators(edges,accept):
 M=len(edges);V=set(range(M));D=den(edges,V);H=[]
 for s in range(M):
  out=[0]*M
  def visit(t,path,rank):
   if t in accept:
    for j,c in enumerate(den(edges,V-set(path))):out[rank+j]+=c
   for b,u in enumerate(edges[t]):
    if u in V and u not in path:visit(u,path+[u],rank+(b==0))
  visit(s,[s],0);H.append(out)
 N=[]
 for e in edges:
  out=[0]*(M+1)
  for b,u in enumerate(e):
   if u in V:out=add(out,mul([b==1,b==0],H[u]))
  N.append(out)
 return D,H,N

def ev(a,p):return sum(c*p**j*(1-p)**(len(a)-1-j) for j,c in enumerate(a))

def solve(edges,accept,p):
 M=len(edges);mat=[[F(i==j) for j in range(M)]+[F(i in accept)] for i in range(M)]
 for i,(a,b) in enumerate(edges):
  if a>=0:mat[i][a]-=p
  if b>=0:mat[i][b]-=1-p
 for i in range(M):
  j=next(j for j in range(i,M) if mat[j][i]);mat[i],mat[j]=mat[j],mat[i]
  v=mat[i][i];mat[i]=[x/v for x in mat[i]]
  for j in range(M):
   if j!=i:
    v=mat[j][i];mat[j]=[x-v*y for x,y in zip(mat[j],mat[i])]
 return [r[-1] for r in mat]

def check(edges,accept,depth=8):
 M=len(edges);D,H,N=numerators(edges,accept)
 if not any(D):return 0,0
 for p in (F(1,3),F(2,3),F(3,5)):
  f=solve(edges,accept,p);d=ev(D,p);assert d>0
  for i in range(M):
   assert ev(H[i],p)==d*f[i]
   assert ev(N[i],p)==d*(f[i]-(i in accept))
 if mul(H[0],[1,1])!=D or 0 in accept:return 3*M,0
 state=[[1] if i==0 else [0] for i in range(M)];stock=[1];sub=[1]
 for k in range(1,depth+1):
  nxt=[[0]*(k+1) for _ in edges]
  for s,row in enumerate(state):
   for b,t in enumerate(edges[s]):
    if t>=0:nxt[t]=add(nxt[t],mul(row,[b==1,b==0]))
  state=nxt;P=[sum(state[s][j] for s in accept) for j in range(k+1)]
  stock=add(mul(stock,[1,1]),[-x for x in P]);sub=add(mul(sub,[1,1]),[-(x//2) for x in P])
  rhs=[0]*(k+M+1)
  for s in range(M):rhs=add(rhs,mul(state[s],N[s]))
  assert mul(D,stock)==rhs
  assert min(rhs)>=0 and min(mul(D,sub))>=0
 return 3*M,depth

def main():
 rng=random.Random(33);c=r=0
 examples=[ ([(1,2),(1,3),(3,2),(-1,-1)],{3}),
 ([(1,2),(-1,3),(4,-1),(-1,3),(4,-1)],{3,4}),
 ([(1,2),(1,3),(4,2),(-1,5),(-1,5),(6,5),(-1,-1)],{3,6}),
 ([(1,2),(-1,3),(-1,3),(-1,-1)],{1,3}) ]
 for ed,ac in examples:
  a,b=check(ed,ac,24);c+=a;r+=b;assert b==24
 for i in range(350):
  M=rng.randint(1,6)
  edges=[tuple(rng.randrange(-1,M) for _ in range(2)) for s in range(M)]
  ac={s for s in range(M) if rng.random()<0.45}
  a,b=check(edges,ac);c+=a;r+=b
 print(f'PASS: {c} rational state-continuation checks (two identities each), {r} coefficientwise depth checks')
if __name__=='__main__':main()
