#!/usr/bin/env python3
"""Finite checks of full orbit-color rigidity and binary translate-label compression."""
from itertools import product
from pathlib import Path
import runpy, random
import numpy as np
P=Path(__file__).parent
G=runpy.run_path(str(P/"large-abelian-kernel-check-agent21.py"));Group=G["Group"];check_full=G["check_full"]
refine=runpy.run_path(str(P/"large-inverted-cyclic-check-agent21.py"))["refine"]
BASE=runpy.run_path(str(P/"large-elementary-kernel-check-agent21.py"))["BASE"]

def canon(G,U):
 return min(tuple(sorted(G.translate(U,t))) for t in G.vals)

def compression_witness():
 rng=random.Random(701);N=Group((2,)*6);B=Group((4,)+(2,)*8)
 Q=Group((2,)*4);z=Q.zero;J={tuple(int(i==j) for i in range(4)) for j in range(4)}
 lift=lambda q,u:(q[0]+2*u[0],)+u[1:4]+q[1:]+u[4:]
 beta=lambda x:(-x[0]%4,)+tuple(x[i]^x[i+3] for i in range(1,4))+x[4:]
 eta=lambda q:(0,)+q[1:]+(0,0)
 xi=lambda q:q+(0,0)
 assert all(len(J&Q.translate(J,a))<=2 for a in Q.vals[1:])
 forbidden={u for u in N.vals if not any(u[4:])}
 def choose(t,used,ban=(),k=3):
  C=sorted(set(N.vals)-set(ban)) if t==N.zero else sorted({min(u,N.add(u,t)) for u in N.vals})
  for trial in range(10000):
   U=set(rng.sample(C,k))
   if t!=N.zero:U|=N.translate(U,t)
   ca=canon(N,U)
   if ca in used:continue
   used.add(ca);assert N.periods(U)==({t} if t!=N.zero else set());return U
  raise AssertionError('no unused class')
 R={};used=set()
 for q in Q.vals:
  U=choose(eta(q),used,forbidden if q==z else ())
  R[q]=set(N.vals)-U if q in J else U
 assert len(set(canon(N,U) for U in R.values()))==Q.n
 W={z:{N.vals[i] for i in BASE}};used={canon(N,W[z])}
 A0=np.array([[int(N.add(x,y) in W[z]) for y in N.vals]for x in N.vals],np.uint8)
 assert refine(A0)[0]==2*N.n
 for q in Q.vals[1:]:W[q]=choose(xi(q),used)
 assert len(set(canon(N,U) for U in W.values()))==Q.n
 lo=sum(2*len(R[q])-N.n for q in J)
 hi=max(sum(min(len(R[q]),len(R[Q.add(q,a)])) for q in Q.vals) for a in Q.vals[1:])
 assert lo>hi,(lo,hi)
 print('compressed witness fine count gap',lo,hi,'quotient',Q.n,'kernel',N.n,flush=True)
 Rset={lift(q,u) for q in Q.vals for u in R[q]};Wset={lift(q,u) for q in Q.vals for u in W[q]}
 check_full(B,beta,B.zero,B.zero,Rset,Wset)

def colored_cases(G,beta,shifts=None):
 n=G.n;pts=G.vals;ix={x:i for i,x in enumerate(pts)};I=np.arange(n)
 add=np.array([[ix[G.add(x,y)] for y in pts]for x in pts]);neg=np.array([ix[G.neg(x)]for x in pts]);b=np.array([ix[beta(x)]for x in pts]);p=neg[b]
 assert np.array_equal(b[b],I) and not np.array_equal(b,I)
 D=set(add[b,neg]);K=set(np.flatnonzero(p==I));S=set(np.flatnonzero(add[I,I]==0));P=set(np.flatnonzero(b==I));Z=set(add[I,I]);square=S&P
 if shifts is None:shifts=list(product(sorted(K),sorted(square)))
 num=0
 for v,c in shifts:
  w=add[v,c];L=D|set(add[list(D),v]);ob2=(K==L and len(K)*2>=n)
  obA=False
  if len(Z)==2 and K==S and len(set(add[p,neg]))==2:
   zz=next(iter(Z-{0}));dd=next(iter(set(add[p,neg])-{0}));obA=w in (zz,dd)
  forms=[(I,0),(b,w)]
  if len(D)==2 and w not in D and add[w,w]==0:
   d=next(iter(D-{0}));chi=b!=I
   la=I.copy();la[chi]=add[la[chi],add[d,w]];mu=I.copy();mu[chi]=add[mu[chi],w]
   forms.extend([(la,0),(mu,w)])
  allowed=np.array(sorted(set(range(n))-L),dtype=int);inside=np.array(sorted(L),dtype=int);extra=False
  for A,tA in forms:
   for C,tC in forms:
    E=np.unique(add[C,neg[A]]);E2=np.unique(add[A,neg[C]])
    for u in range(n):
     if np.array_equal(A,I) and np.array_equal(C,I) and u==0:continue
     valid=True
     for J,F,t in [(C,E,tC),(A,E2,tA)]:
      q=add[t,neg[u]]
      if len(allowed):
       V=add[add[J[allowed],q][:,None],F[None,:]]
       if not np.all((V==allowed[:,None])|(V==p[allowed,None])):valid=False;break
      V=add[add[J[inside],q][:,None],F[None,:]]
      if not np.isin(V,list(L)).all():valid=False;break
     if valid:extra=True;break
    if extra:break
   if extra:break
  assert extra==(ob2 or obA),(G.dims,v,c,extra,ob2,obA)
  num+=1
 print('orbit colors',G.dims,'beta',tuple(b[:min(8,n)]),'cases',num,'PASS',flush=True)
 return num

def algebra_cases():
 rng=random.Random(702);tot=0;tests=[]
 for dims in [(4,2,2,2,2),(4,4,4),(8,8),(8,4,2),(16,4)]:
  G=Group(dims);tests.append((G,lambda x,G=G:G.neg(x)))
 G=Group((4,2,2,2,2));tests.append((G,lambda x:(-x[0]%4,x[1]^(x[0]%2))+x[2:]));tests.append((G,lambda x:((x[0]+2*x[1])%4,)+x[1:]));tests.append((G,lambda x:(-x[0]%4,x[1]^x[2],x[2],x[3]^x[4],x[4])))
 G=Group((4,4,4));tests.append((G,lambda x:(x[1],x[0],-x[2]%4)));tests.append((G,lambda x:(x[0],-x[1]%4,x[2])))
 G=Group((8,8));tests.append((G,lambda x:(x[1],x[0])));tests.append((G,lambda x:(3*x[0]%8,5*x[1]%8)))
 for G,beta in tests:
  I={x:i for i,x in enumerate(G.vals)};K=[I[x] for x in G.vals if beta(x)==G.neg(x)];C=[I[x] for x in G.vals if x==G.neg(x) and beta(x)==x];pairs=list(product(K,C))
  if len(pairs)>200:pairs=rng.sample(pairs,200)
  tot+=colored_cases(G,beta,pairs)
 print('total orbit-color cases',tot,flush=True)

if __name__=='__main__':
 compression_witness();algebra_cases()
