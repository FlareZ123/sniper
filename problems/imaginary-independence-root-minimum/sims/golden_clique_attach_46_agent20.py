#!/usr/bin/env python3
"""Independent order-45 r=15 proof; exact checks, LP only proposes certificates."""
from golden_clique_attach_agent20 import exact_atoms,dot
from itertools import combinations_with_replacement
from pathlib import Path
import argparse,subprocess,json
from golden_group_certificate_agent20 import solve,verify
import numpy as np
w,T=(13553397,114863658,-4464903,-46199562),382684625
W,U=(3,25,-1,-10),85
W2,U2=(6,45,-2,-18),152
y,A=exact_atoms(15);B=30*T-dot(w,y);b=30*U-dot(W,y)
assert (B,b)==(932382750,413)
assert all(dot(w,v)+T*c>=0 and dot(W,v)+U*c>=0 and dot(W2,v)+U2*c>=0 for c,v in A)
D=[(dot(w,v)+T*c,dot(W,v)+U*c,c,v) for c,v in A if dot(w,v)+T*c<=B and dot(W,v)+U*c<=b]
L=[0]+[min(s for s,z,cc,v in D if c==cc) for c in (1,2,3)]
assert L==[0,135257375,150710125,0]
profiles=[(0,6),(3,3),(6,0),(1,4),(4,1),(2,2),(0,3),(3,0),(1,1),(0,0)]
assert set(profiles)=={(a,p) for a in range(31) for p in range(16) if a+2*p<=30 and (30-a-2*p)%3==0 and a*L[1]+p*L[2]<=B}
G0=[(5,0,-2,0),(0,3,0,-1),(0,8,0,-3),(0,5,0,-2),(3,0,-1,0),(8,0,-3,0)]
G1=[(g[0]+g[1],g[1]+g[2],g[2]+g[3],g[3]-g[0]-3*g[2]) for g in G0]
sequence=[(W2,U2,G1[0]),(W,U,G0[0])]+[item for i in range(1,6) for item in ((W,U,G0[i]),(W2,U2,G1[i]))]
def add(v,u):return tuple(a+b for a,b in zip(v,u))
def prep(a,p):
 d=(30-a-2*p)//3;C=[0,a,p,d];DD=[(s,z,c,v) for s,z,c,v in D if C[c] and s+sum(L[j]*(C[j]-(j==c)) for j in (1,2,3))<=B];groups=[sorted((s,z,v) for s,z,cc,v in DD if c==cc) for c in (1,2,3)];P=set()
 def visit(c,k,i,S,Z,V):
  if k==0:
   if c==0:visit(1,p,0,S,Z,V)
   else:P.add((B-S,b-Z,tuple(-y[j]-V[j] for j in range(4))))
   return
  budget=B-S-(p*L[2] if c==0 else 0)-(k-1)*L[c+1]
  for j in range(i,len(groups[c])):
   s,z,v=groups[c][j]
   if s>budget:break
   if Z+z>b:continue
   visit(c,k-1,j,S+s,Z+z,add(V,v))
 visit(0,a,0,0,0,(0,0,0,0))
 return d,sorted(P),[v for s,z,v in groups[2]]
def support(P,A3,d,W,U,g,mode=0):
 if not P or not A3:return [],[],[]
 R=min(dot(g,v) for v in A3);P=[q for q in P if dot(g,q[2])-d*R>=0 and dot(W,q[2])+3*d*U>=0]
 if not P:return [],[],[]
 K=max(dot(g,q[2])-d*R for q in P);b0=max(dot(W,q[2])+3*d*U for q in P);B0=max(q[0] for q in P)
 cols=[];V=[]
 for v in A3:
  s,z,h=dot(w,v)+3*T,dot(W,v)+3*U,dot(g,v)-R
  if s<=B0 and z<=b0 and h<=K:cols.append((z,h,s));V.append(v)
 if not cols:return [],[],[]
 if K*b0*len(cols)>6000000000:return P,A3,[(q,A3) for q in P] if mode else []
 data=f'{b0} {K} {d} {len(cols)} {len(P)} {B0} {mode}\n'+''.join(f'{z} {h} {s}\n' for z,h,s in cols)+''.join(f'{dot(W,v)+3*d*U} {dot(g,v)-d*R} {s}\n' for s,z,v in P)
 out=subprocess.run([str(ENGINE)],input=data,text=True,capture_output=True,check=True).stdout.splitlines()
 if mode:
  rows=[list(map(int,x.split())) for x in out];assert [row[0] for row in rows]==list(range(len(P)))
  branches=[(P[j],[V[i] for i in ids]) for j,*ids in rows if ids];return [q for q,_ in branches],[V[i] for i in sorted({i for j,*ids in rows for i in ids})],branches
 assert len(out)==2;return [P[int(i)] for i in out[0].split()],[V[int(i)] for i in out[1].split()],[]
def prune(P,V,d,seq):
 for ww,uu,g in seq:
  if not P or not V:break
  P,V,_=support(P,V,d,ww,uu,g)
 return P,V
def prove(q,V,d,key):
 tree,_,_=solve(np.array(V).T,[d,*q[2]],limit=3,maxnodes=100)
 if tree is None:
  P,V=prune([q],V,d,sequence*2)
  if not P or not V:return
  tree,_,_=solve(np.array(V).T,[d,*q[2]],limit=30,maxnodes=1000)
 assert tree and tree[0]!='W' and verify(V,[d,*q[2]],tree),('UNRESOLVED',key,q,len(V))
 if ARGS.output:
  (ARGS.output/(key+'.json')).write_text(json.dumps({'target':[d,*q[2]],'columns':V,'tree':tree},separators=(',',':')))
def run(a,p):
 d,P,V=prep(a,p);print('PROFILE',a,p,d,len(P),len(V),flush=True)
 P,V=prune(P,V,d,sequence)
 if not P or not V:print('PASS projected');return
 P,V,branches=support(P,V,d,*sequence[0],mode=1);print('BRANCHES',len(branches),len(V),flush=True)
 if (a,p)==(0,0):
  assert len(branches)==1
  q,V=branches[0];P,V=prune([q],V,d,sequence*2);assert P
  target=q[2];Q0=(-1943494351938,-136369794278,-172521535638,50104711997,68830340679);Q1=(-376031363781,-24681468873,-35158288356,9350383277,13367042980);scale=10**12
  assert all(dot(Q0,(1,*v))<=scale*int(v[0]<=-624) and dot(Q1,(1,*v))<=-scale*int(v[0]<=-624) for v in V)
  assert -(-dot(Q0,(d,*target))//scale)==1 and -(-dot(Q1,(d,*target))//scale)==-2
  high=[v for v in V if v[0]<=-624];low=[v for v in V if v[0]>-624];print('SPLIT',len(high),len(low),flush=True)
  for k in (1,2):
   e=d-k;P=set()
   for vs in combinations_with_replacement(high,k):
    v=tuple(target[j]-sum(v[j] for v in vs) for j in range(4));s=dot(w,v)+3*e*T;z=dot(W,v)+3*e*U
    if 0<=s<=q[0] and 0<=z<=q[1]:P.add((s,z,v))
   P,V=prune(sorted(P),low,e,sequence*2)
   if not P or not V:continue
   P,V,bs=support(P,V,e,*sequence[0],mode=1)
   for i,(qq,vv) in enumerate(bs):prove(qq,vv,e,f'all-{k}-{i}')
  print('PASS all triples');return
 lo,hi=ARGS.start,min(ARGS.stop,len(branches))
 for i in range(lo,hi):
  q,V=branches[i]
  if (a,p)==(2,2):
   P,V=prune([q],V,d,sequence*2);assert not P or not V,('UNRESOLVED projected',i)
  else:prove(q,V,d,f'{a}-{p}-{i}')
 print('PASS',a,p,'branches',lo,hi,'of',len(branches),flush=True)
if __name__=='__main__':
 parser=argparse.ArgumentParser();parser.add_argument('--profile',nargs=2,type=int);parser.add_argument('--start',type=int,default=0);parser.add_argument('--stop',type=int,default=10**9);parser.add_argument('--output',type=Path);parser.add_argument('--engine',type=Path,required=True);ARGS=parser.parse_args();ENGINE=ARGS.engine.resolve()
 assert 0<=ARGS.start<=ARGS.stop
 if ARGS.output:ARGS.output.mkdir(parents=True,exist_ok=True)
 for a,p in [tuple(ARGS.profile)] if ARGS.profile else profiles:
  assert (a,p) in profiles;run(a,p)
