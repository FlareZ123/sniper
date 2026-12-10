#!/usr/bin/env python3
"""Length-independent critical fixed-wrong-block window, sound for m>=K+3."""
from itertools import product,combinations
import argparse
import c7_shared28 as base
import terminal_window28 as term
import initial_window28 as ini
Q=range(5);PAIRS=list(combinations(Q,2));ST=base.STATES

def groups(C,j,d,b,K):
 G,row,col=base.G,base.row,base.col
 # from b towards -d, each entry stores existence of a proper fixed block
 # with all strictly interior players wrong; endpoints are unevaluated.
 out={2:[(a,b,col(j-d,d,b,a),row(j,d,a,b),[]) for a in Q if a!=b]}
 for z in Q:
  if z==b:continue
  reach={(b,z):None}
  R=row(j,d,z,b)
  for k in range(3,K+1):
   nxt={}
   for v,a in product(Q,repeat=2):
    if v==a:continue
    W=[]
    for u in Q:
     if (u,v) not in reach:continue
     H=-G(j-(k-2)*d,-d,u,a,v)
     r=reach[u,v];W.append(H if r is None else C.AND([r,H]))
    if not W:continue
    w=C.OR(W);nxt[v,a]=w
    L=col(j-(k-1)*d,d,v,a)
    C.atleast(L+R,2,(-w,))
    out.setdefault(k,[]).append((a,v,L,R,[-w]))
   reach=nxt
 return [out.get(k,[]) for k in range(K,1,-1)]

def endpoint(C,j,d,b,K,unbalanced,mode):
 G,row=base.G,base.row;th=C.threshold
 gp=groups(C,j,d,b,K);T=K-1
 if mode=='cuts':return
 Us=[[] for _ in gp];Vs=[[] for _ in gp];Ds=[[] for _ in gp]
 hf={u:th(row(j+d,d,b,u),2) for u in Q if u!=b}
 pres={u:th(row(j+d,d,b,u),1) for u in Q if u!=b}
 for t,gg in enumerate(gp):
  for a,z,L,R,hit in gg:
   L1,L2,L3=[th(L,k) for k in (1,2,3)];R1,R2,R3=[th(R,k) for k in (1,2,3)]
   h=C.AND([-L1,-R3]+[-v for v in hit]);Us[t].append((a,h,L,R))
   h4=C.AND([-R1,-L3]+[-v for v in hit]);Ds[t].append((a,h4,L,R))
   for u,v in zip([u for u in Q if u!=b],R):term.eq(C,hf[u],-v,(-h,))
   if unbalanced and t==T-1:continue
   h3=C.AND([L1,R1,-L2,-R2]+[-v for v in hit]);Vs[t].append((a,h3,L,R))
   for u,v in zip([u for u in Q if u!=b],R):
    term.eq(C,pres[u],-v,(-h3,));base.special(C,j+d,d,b,set(Q)-{b,u},(-h3,-v))
 # R4 actual relation at each terminal stage, k=K,...,2.
 R4=[term.rel(C) for _ in gp];O4=[term.dense(C,R) for R in R4]
 for t in range(T-1):term.advance(C,j-(K-t)*d,d,R4[t],R4[t+1])
 Oinit={}
 for a,c in PAIRS:Oinit[a,c]=C.OR([C.AND([-G(j+d,d,b,a,u),-G(j+d,d,b,c,u)]) for u in Q if u not in (a,c,b)])
 some_init=C.OR([-v for v in Oinit.values()])
 for O in O4:
  for v in O.values():C.add(v,some_init)
 for t,Ls in enumerate(Ds):
  terminal=j-(K-t)*d
  for a,h,L,R in Ls:
   for c,v in zip([c for c in Q if c!=a],L):
    for u in Q:
     if u!=c:C.add(-h,v,-R4[t][c,u],G(terminal,d,u,a,c))
 if mode=='dense':return
 Bact=[C.OR([h for ls in Vs[t:] for a,h,L,R in ls]) for t in range(T)]
 R3=[term.rel(C) for _ in gp]
 for t in range(T-1):term.advance(C,j-(K-t)*d,d,R3[t],R3[t+1])
 for t in range(T):
  for k,v in R3[t].items():C.add(-v,R4[t][k])
 Ks=[term.balanced_stage(C,R3[t],Bact[t]) for t in range(T)]
 for t in range(T-1):
  for E,k in Ks[t].items():
   for F,l in Ks[t+1].items():
    if set(E)&set(F):C.add(-k,-l)
 for t,Ls in enumerate(Vs):
  terminal=j-(K-t)*d
  for a,h,L,R in Ls:
   for E,k in Ks[t].items():
    if a not in E:C.add(-h,-k)
    else:
     x=next(v for v in E if v!=a);C.add(-h,-k,L[[c for c in Q if c!=a].index(x)])
   for c,v in zip([c for c in Q if c!=a],L):
    for u in Q:
     if u!=c:C.add(-h,v,-R3[t][c,u],G(terminal,d,u,a,c))
 if mode=='densebal':return
 Uact=[C.OR([h for ls in Us[t:] for a,h,L,R in ls]) for t in range(T)];S=[]
 keys=[]
 for t in range(T-1):
  Kp={E:C.new() for E in PAIRS};ini.amo(C,list(Kp.values()));keys.append(Kp)
 for t in range(T):
  Ls=[]
  for E,H,P in ST:
   v=C.new();Ls.append((E,H,P,v));C.add(-v,Uact[t])
   if t:C.add(-v,keys[t-1][E])
   if t<T-1:C.add(-v,keys[t][H])
   for c,u in P.items():C.add(-v,R4[t][c,u]);C.add(-v,-Bact[0],R3[t][c,u])
  C.add(-Uact[t],*(v for E,H,P,v in Ls));ini.amo(C,[v for E,H,P,v in Ls]);S.append(Ls)
 for t in range(T-1):
  for E,H,P,v in S[t]:
   for F,I,P2,w in S[t+1]:
    if H!=F:continue
    for c,u in P2.items():C.add(-v,-w,-G(j-(K-t)*d,d,P[u],c,u))
 for t,Ls in enumerate(Us):
  terminal=j-(K-t)*d
  for a,h,L,R in Ls:
   for E,H,P,v in S[t]:
    if a not in H:C.add(-h,-v);continue
    for c,u in P.items():
     if c!=a:C.add(-h,-v,G(terminal,d,u,a,c))
 return R4,R3,S,Us,Vs,Ds

def build(n,K,out,norm=None,mode='joint',depth=2,unbalanced=False,cyclic=False):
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
  if inside(i-1,i+1):
   for c in Q:
    if c==b:continue
    L=col(i-1,1,b,a);R=row(i+1,1,b,c);C.atleast(L+R,2,(X(i,a,c,b),));base.heavy_rect(C,i,a,b,c)
 for j,d,b in product(range(n),(-1,1),Q):
  k=K
  while k>=2 and not inside(j-k*d,j+d):k-=1
  if k>=2:endpoint(C,j,d,b,k,unbalanced,mode)
  if depth and inside(j-d,j+d):
   t=depth
   while t>1 and not inside(j+t*d):t-=1
   ini.initial_endpoint(C,j,d,b,t,inside(j-2*d),unbalanced)
 if norm:
  i=n//2-1
  x,y={'b0':(1,0),'b1':(1,2),'b2':(2,2),'b3':(2,3)}[norm]
  for a in Q:
   if a!=0:
    v=X(i,a,1,0);C.add(v if a==x else -v)
  for a in Q:
   if a!=1:
    v=X(i+1,0,a,1);C.add(v if a==y else -v)
 C.write(out)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('K',type=int);p.add_argument('out');p.add_argument('--norm',choices=['b0','b1','b2','b3']);p.add_argument('--mode',choices=['cuts','dense','densebal','joint'],default='joint');p.add_argument('--depth',type=int,default=2);p.add_argument('--unbalanced',action='store_true');p.add_argument('--cyclic',action='store_true');a=p.parse_args();build(a.n,a.K,a.out,a.norm,a.mode,a.depth,a.unbalanced,a.cyclic)
