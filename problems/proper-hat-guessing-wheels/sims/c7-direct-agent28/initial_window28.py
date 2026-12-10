#!/usr/bin/env python3
"""Strengthened length-independent joint initial/terminal window relaxation."""
from itertools import product,combinations
import argparse
import c7_shared28 as base
import terminal_window28 as term
Q=range(5);PAIRS=list(combinations(Q,2));ST=base.STATES

def amo(C,L):
 if len(L)<2:return
 S=[C.new() for _ in range(len(L)-1)]
 C.add(-L[0],S[0]);C.add(-L[-1],-S[-1])
 for i in range(1,len(L)-1):C.add(-L[i],S[i]);C.add(-S[i-1],S[i]);C.add(-L[i],-S[i-1])

def group_flags(C,j,d,b,triples,unbalanced):
 X,G,row,col=base.X,base.G,base.row,base.col;th=C.threshold
 groups=[[],[]]
 for a in Q:
  if a==b:continue
  groups[1].append((a,b,col(j-d,d,b,a),row(j,d,a,b),[]))
 if triples:
  for a,z in product(Q,repeat=2):
   if z in (a,b):continue
   groups[0].append((a,z,col(j-2*d,d,z,a),row(j,d,z,b),[G(j-d,d,a,b,z)]))
 Us=[];Vs=[];Ds=[]
 hf={u:th(row(j+d,d,b,u),2) for u in Q if u!=b}
 pres={u:th(row(j+d,d,b,u),1) for u in Q if u!=b}
 for t,gp in enumerate(groups):
  for a,z,L,R,hit in gp:
   L1,L2,L3=[th(L,k) for k in (1,2,3)];R1,R2,R3=[th(R,k) for k in (1,2,3)]
   h=C.AND([-L1,-R3]+[-v for v in hit]);Us.append((a,h,L,R))
   h4=C.AND([-R1,-L3]+[-v for v in hit]);Ds.append((a,h4,L,R))
   for u,v in zip([u for u in Q if u!=b],R):term.eq(C,hf[u],-v,(-h,))
   if unbalanced and t==1:continue
   h3=C.AND([L1,R1,-L2,-R2]+[-v for v in hit]);Vs.append((a,h3,L,R))
   for u,v in zip([u for u in Q if u!=b],R):
    term.eq(C,pres[u],-v,(-h3,));base.special(C,j+d,d,b,set(Q)-{b,u},(-h3,-v))
 return Us,Vs,Ds,hf,pres

def initial_endpoint(C,j,d,b,depth,triples,unbalanced):
 X,G,row,col=base.X,base.G,base.row,base.col
 Us,Vs,Ds,hf,pres=group_flags(C,j,d,b,triples,unbalanced)
 uact,bact,dact=[C.OR([h for a,h,L,R in A]) for A in (Us,Vs,Ds)]
 R4=[term.rel(C) for _ in range(depth)];R3=[term.rel(C) for _ in range(depth)]
 for (c,u),v in R4[0].items():
  if u==b:C.add(-v);C.add(-R3[0][c,u]);continue
  hit=G(j+d,d,b,c,u);term.eq(C,v,-hit)
  term.eq(C,R3[0][c,u],C.AND([pres[u],-hit]))
 for t in range(depth):
  for k,v in R3[t].items():C.add(-v,R4[t][k])
  O=term.dense(C,R4[t]);C.add(-dact,*(-v for v in O.values()))
  if t:
   term.advance(C,j+(t+1)*d,d,R4[t-1],R4[t]);term.advance(C,j+(t+1)*d,d,R3[t-1],R3[t])
 # balanced type-II and Petersen transitions; first triple is exact safe B3.
 K0=None
 for t in range(1,depth):
  K=term.balanced_stage(C,R3[t],bact)
  if t==1:
   for E,k in K.items():
    if b in E:C.add(-k)
    else:
     for u in E:C.add(-k,pres[u])
  else:
   for E,k in K0.items():
    for F,l in K.items():
     if set(E)&set(F):C.add(-k,-l)
  K0=K
 # sparse states common across all contexts and nested in actual R3/R4.
 S=[];keys=[]
 for t in range(depth-1):
  K={E:C.new() for E in PAIRS};amo(C,list(K.values()));keys.append(K)
 for t in range(depth):
  layer=[]
  for E,H,P in ST:
   if t==0 and b in E:continue
   v=C.new();layer.append((E,H,P,v));C.add(-v,uact)
   if t==0:
    for u,h in hf.items():C.add(-v,h if u in E else -h)
    for c,u in P.items():C.add(-v,-G(j+d,d,b,c,u))
   if t:C.add(-v,keys[t-1][E])
   if t<depth-1:C.add(-v,keys[t][H])
   for c,u in P.items():C.add(-v,R4[t][c,u]);C.add(-v,-bact,R3[t][c,u])
  C.add(-uact,*(v for E,H,P,v in layer));amo(C,[v for E,H,P,v in layer]);S.append(layer)
 for t in range(depth-1):
  for E,H,P,v in S[t]:
   for F,I,T,w in S[t+1]:
    if H!=F:continue
    for c,u in T.items():C.add(-v,-w,-G(j+(t+2)*d,d,P[u],c,u))
 return R4,R3,S

def build(n,out,unbalanced=False,cyclic=False,depth=2,mode='joint',norm=None,forbid_u0=False,only_initial=False):
 base.N=n;C=base.CNF();C.n=n*125;X,G,row,col=base.X,base.G,base.row,base.col;th=C.threshold
 inside=lambda *i:cyclic or all(0<=j<n for j in i)
 for i,a,c in product(range(n),Q,Q):C.exact([X(i,a,c,b) for b in Q if b not in (a,c)])
 if unbalanced:
  for i,a,d in product(range(n),Q,(-1,1)):C.exact([th(row(i,d,a,b),2) for b in Q if b!=a],2)
 for i,a,b in product(range(n),Q,Q):
  if a==b:continue
  if inside(i,i+1):
   L=col(i,1,b,a);R=row(i+1,1,a,b);C.atleast(L+R,2)
   if unbalanced:
    P,T=th(L,2),th(R,2);C.add(P,T);C.add(-P,-T)
    if forbid_u0:
     C.add(th(L,1),th(R,3),-X(i+1,a,a,b));C.add(th(R,1),th(L,3),-X(i,b,b,a))
  if inside(i-1,i+1):
   for c in Q:
    if c==b:continue
    L=col(i-1,1,b,a);R=row(i+1,1,b,c);C.atleast(L+R,2,(X(i,a,c,b),));base.heavy_rect(C,i,a,b,c)
 for j,d,b in product(range(n),(-1,1),Q):
  if not only_initial and inside(j-3*d,j+d):term.endpoint(C,j,d,b,unbalanced,mode)
  # At least one initial stage, as many as are available in window.
  if not inside(j-d,j+d):continue
  k=depth
  while k>1 and not inside(j+k*d):k-=1
  initial_endpoint(C,j,d,b,k,inside(j-2*d),unbalanced)
 if norm:
  i=n//2-1
  if norm.startswith('u'):
   Xs=();Ys=(0,2) if norm=='u0' else (2,3)
  else:
   x,y={'b0':(1,0),'b1':(1,2),'b2':(2,2),'b3':(2,3)}[norm];Xs=(x,);Ys=(y,)
  for x in Q:
   if x!=0:
    v=X(i,x,1,0);C.add(v if x in Xs else -v)
  for y in Q:
   if y!=1:
    v=X(i+1,0,y,1);C.add(v if y in Ys else -v)
 C.write(out)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('out');p.add_argument('--unbalanced',action='store_true');p.add_argument('--cyclic',action='store_true');p.add_argument('--depth',type=int,default=2);p.add_argument('--mode',choices=['dense','densebal','joint'],default='joint');p.add_argument('--norm',choices=['u0','u1','b0','b1','b2','b3']);p.add_argument('--forbid-u0',action='store_true');p.add_argument('--only-initial',action='store_true');a=p.parse_args();build(a.n,a.out,a.unbalanced,a.cyclic,a.depth,a.mode,a.norm,a.forbid_u0,a.only_initial)
