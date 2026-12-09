#!/usr/bin/env python3
"""Exact half-unit fixtures for periodic guard rounding; no solver dependency.
The two fixtures falsify local edge-cut rounding, not pair-table normality.
The second exercises the asymmetric horizontal-residue separation.
"""
from collections import defaultdict, deque
from itertools import product
import random

TYPES=[(a,b,0) for a in range(3) for b in range(3) if a!=b]+[(a,a,s) for a in range(3) for s in range(2)]
IDX={t:i for i,t in enumerate(TYPES)}
class Fixture:
 def __init__(self,U,V,B,S,L,G,H):
  self.U=dict(U); self.V=dict(V); self.B=B; self.S=S; self.L=L
  self.G=tuple(G); self.H=tuple(H)
  self.el=[(u,w) for u in self.U for w in self.U if all(self.c(u,w,h)==0 for h in H)]
  self.er=[(v,z) for v in self.V for z in self.V if all(self.d(g,v,z)==0 for g in G)]
 def val(self,T,u,v):
  a,x=self.U[u];b,y=self.V[v];return T>>IDX[a,b,int(x<y) if a==b else 0]&1
 def b(self,u,v):return self.val(self.B,u,v)
 def s(self,u,v):return self.val(self.S,u,v)
 def charge(self,u,v):return self.val(self.L,u,v)
 def c(self,u,w,v):return self.val(self.B^self.L,u,v)^self.b(w,v)
 def d(self,u,v,z):return self.val(self.S^self.L,u,v)^self.s(u,z)
 def cost(self,l,r):return sum(self.c(u,w,v)+self.d(u,v,z) for u,w in edges(l) for v,z in edges(r))
 def check_guards(self,lg,rg):
  assert all(self.c(u,w,v)==0 for u,w in lg for v in self.V)
  assert all(self.d(u,v,z)==0 for v,z in rg for u in self.U)
  assert {u for u,w in lg}==set(self.G) and {v for v,z in rg}==set(self.H)
  assert all(self.d(g,v,z)==0 for g in self.G for v,z in self.er)
  assert all(self.c(u,w,h)==0 for h in self.H for u,w in self.el)
  assert any(self.charge(g,v) for g in self.G for v in self.V) or any(self.charge(u,h) for h in self.H for u in self.U)
 def clauses(self):
  return {(('L',(u,w),self.s(u,v)),('R',(v,z),self.b(u,v))):(u,w,v,z)
    for u,w in self.el for v,z in self.er if self.charge(u,v) and not self.c(u,w,v) and not self.d(u,v,z)}

def edges(path):return zip(path,path[1:])
def neg(x):return x[0],x[1],1-x[2]
def contradiction(cls):
 g=defaultdict(list);nodes=set()
 for a,b in cls:g[neg(a)].append(b);g[neg(b)].append(a);nodes|={a,b,neg(a),neg(b)}
 def reach(a,b):
  seen={a};q=deque([a])
  while q:
   x=q.popleft()
   if x==b:return True
   for y in g[x]:
    if y not in seen:seen.add(y);q.append(y)
  return False
 return any(reach(a,neg(a)) and reach(neg(a),a) for a in nodes)

def path(es,start,end,rng):
 adj=defaultdict(list)
 for u,v in es:adj[u].append(v)
 p=[start]
 for _ in range(rng.randrange(1,9)):p.append(rng.choice(adj[p[-1]]))
 q=deque([p[-1]]);pred={p[-1]:None}
 while q and end not in pred:
  u=q.popleft()
  for v in adj[u]:
   if v not in pred:pred[v]=u;q.append(v)
 assert end in pred
 tail=[];v=end
 while pred[v] is not None:tail.append(v);v=pred[v]
 return p+tail[::-1]

def two_cycles(states):
 assert len(set(states))<=2
 loops=[];go=defaultdict(list)
 for i,a in enumerate(states):
  b=states[(i+1)%len(states)]
  if a==b:loops.append([i])
  else:go[a,b].append(i)
 if go:
  a,b=next(iter(go));assert len(go[a,b])==len(go[b,a])
  loops.extend([i,j] for i,j in zip(go[a,b],go[b,a]))
 assert sorted(i for cycle in loops for i in cycle)==list(range(len(states)))
 return loops

def compile_fixture(f,gs,hs,lp,rp,split=None):
 I,J=len(gs),len(hs);m=2
 E={};H={};A={};B={};T={}
 def btilde(u,v):
  return f.b(u,split[1]) if split and f.V[v][0]==split[0] else f.b(u,v)
 for i in range(I):
  for j in range(J):
   for x,l in enumerate(lp[i]):
    for y,r in enumerate(rp[j]):
     k=i,j,x,y;E[k]=f.cost(l,r)
     H[k]=sum(f.c(u,w,v) for u,w in edges(l) for v,z in edges(r) if split and f.V[v][0]==split[0])
     A[i,j,y]=sum(btilde(gs[i],v)-btilde(gs[(i+1)%I],v) for v in r[:-1])
     B[i,j,x]=sum(f.s(u,hs[j])-f.s(u,hs[(j+1)%J]) for u in l[:-1])
     assert (E[k]-H[k]-A[i,j,y]-B[i,j,x])%m==0
     T[k]=H[k]//m
 for j in range(J):
  for y in range(len(rp[j])):
   res=[H[i,j,0,y]%m for i in range(I)]
   assert all(H[i,j,x,y]%m==res[i] for i in range(I) for x in range(len(lp[i])))
   assert sum(res)%m==0
   for x in range(len(lp[0])):T[0,j,x,y]+=sum(res)//m
 LC=two_cycles([tuple(btilde(g,v) for v in f.V) for g in gs])
 RC=two_cycles([tuple(f.s(u,h) for u in f.U) for h in hs])
 def p(i,j,x,y):
  k=i,j,x,y;z=E[k]-H[k]-A[i,j,y]-B[i,j,x];assert z%m==0;return z//m
 for ls in LC:
  for rs in RC:
   if len(ls)==1:
    i=ls[0]
    for x in range(len(lp[i])):
     residues=[]
     for j in rs:
      q=(E[i,j,x,0]-H[i,j,x,0])%m;residues.append(q)
      for y in range(len(rp[j])):
       z=E[i,j,x,y]-H[i,j,x,y];assert z%m==q;T[i,j,x,y]+=z//m
     assert sum(residues)%m==0
     for y in range(len(rp[rs[0]])):T[i,rs[0],x,y]+=sum(residues)//m
   elif len(rs)==1:
    j=rs[0]
    for y in range(len(rp[j])):
     residues=[]
     for i in ls:
      q=(E[i,j,0,y]-H[i,j,0,y])%m;residues.append(q)
      for x in range(len(lp[i])):
       z=E[i,j,x,y]-H[i,j,x,y];assert z%m==q;T[i,j,x,y]+=z//m
     assert sum(residues)%m==0
     for x in range(len(lp[ls[0]])):T[ls[0],j,x,y]+=sum(residues)//m
   else:
    i0,i1=ls;j0,j1=rs
    for a,i in enumerate(ls):
     for b,j in enumerate(rs):
      for x in range(len(lp[i])):
       for y in range(len(rp[j])):
        av=A[i0,j,y];bv=B[i,j0,x]
        if a==0 and b==0:r=bv//m-(-av)//m
        elif a==0:r=av//m-bv//m
        elif b==0:r=(-av)//m-(-bv)//m
        else:r=(-bv)//m-av//m
        w=p(i,j,x,y)+r;assert w>=0;T[i,j,x,y]+=w
 assert all(t>=0 for t in T.values())
 count=0
 for xs in product(*(range(len(l)) for l in lp)):
  for ys in product(*(range(len(r)) for r in rp)):
   e=sum(E[i,j,x,y] for i,x in enumerate(xs) for j,y in enumerate(ys))
   t=sum(T[i,j,x,y] for i,x in enumerate(xs) for j,y in enumerate(ys))
   assert e==m*t;count+=1
 return len(T),count,len(LC),len(RC)

def main():
 U=((0,2),(0,4),(1,0),(1,1),(1,2),(2,0),(2,3));V=((0,0),(0,1),(0,3),(0,5),(1,3),(1,4),(2,1),(2,2))
 f=Fixture(enumerate(U),[(i,V[i]) for i in range(2,8)],1058,3421,3883,(0,5,2,6),(2,3))
 f.check_guards(((0,5),(5,0),(2,6),(6,2)),((2,2),(3,3)))
 U2=((0,1),(1,1),(2,1),(2,3),(2,5));V2=((0,0),(0,2),(1,0),(2,0),(2,2),(2,4),(2,6))
 bits=lambda pred:sum(int(pred(a,b,z))<<i for i,(a,b,z) in enumerate(TYPES))
 BB=bits(lambda a,b,z:a==1 or (a==b==2 and z==1))
 LL=bits(lambda a,b,z:a!=2)
 SS=bits(lambda a,b,z:(a==0 and (b==2 or (b==0 and z==1))) or (a==1 and b!=0))
 f2=Fixture(enumerate(U2),enumerate(V2),BB,SS,LL,(2,3,4),(0,1,2,3))
 f2.check_guards(((2,2),(3,3),(4,4)),((0,3),(3,0),(1,2),(2,1)))
 assert len({tuple(f2.b(g,v) for v in f2.V) for g in (2,3,4)})==3
 assert len({tuple(f2.b(g,3) if f2.V[v][0]==2 else f2.b(g,v) for v in f2.V) for g in (2,3,4)})==1
 rng=random.Random(241206)
 for ff,gs,hs,split in [(f,[0,2,0,2],[2,3,2,3],None),(f2,[2,3,4,3,2,4],[0,1,0,1],(2,3))]:
  cls=ff.clauses();assert contradiction(cls)
  print('fixture',ff.B,ff.S,ff.L,'edges',len(ff.el),len(ff.er),'unsat edge clauses',len(cls))
  cells=assign=0
  for _ in range(25):
   lp=[[path(ff.el,g,gs[(i+1)%len(gs)],rng) for _ in range(2)] for i,g in enumerate(gs)]
   rp=[[path(ff.er,h,hs[(j+1)%len(hs)],rng) for _ in range(2)] for j,h in enumerate(hs)]
   t,n,lc,rc=compile_fixture(ff,gs,hs,lp,rp,split);cells+=t;assign+=n
  print('PASS',cells,'pair cells',assign,'assignments; cycle blocks',lc,rc)
if __name__=='__main__':main()
