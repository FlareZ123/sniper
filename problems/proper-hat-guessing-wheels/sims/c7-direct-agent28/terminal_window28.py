#!/usr/bin/env python3
"""Length-independent shared-terminal relaxation for proper five-color cycles.
Open windows allow repeated rule tables in the actual periodic lift. Sound for m>=6.
No literal winning worlds or length-specific Petersen distances.
"""
from itertools import product,combinations
import argparse
import c7_shared28 as base
Q=range(5); PAIRS=list(combinations(Q,2)); ST=base.STATES

def eq(C,x,y,guard=()):C.add(*guard,-x,y);C.add(*guard,x,-y)
def rel(C):return {(c,u):C.new() for c,u in product(Q,repeat=2) if c!=u}
def overlaps(C,R):
 return {(a,b):C.OR([C.AND([R[a,u],R[b,u]]) for u in Q if u not in (a,b)]) for a,b in PAIRS}
def dense(C,R):
 for c in Q:C.atleast([R[c,u] for u in Q if u!=c],2)
 O=overlaps(C,R);K=[C.new() for _ in Q]
 for (a,b),v in O.items():C.add(K[a],K[b],v);C.add(-K[a],-K[b],v)
 return O

def advance(C,j,d,old,new):
 # column c, predecessor z. Exact relation recurrence.
 for c,z in new:
  W=[C.AND([old[z,u],-base.G(j,d,u,c,z)]) for u in Q if u!=z]
  eq(C,new[c,z],C.OR(W))

def balanced_stage(C,R,active):
 # Type II: unique disjoint triple partitioning Q with sizes 1,2,2.
 K={E:C.new() for E in PAIRS};C.exact(list(K.values()),1,(-active,))
 for k in K.values():C.add(-k,active)
 O=overlaps(C,R)
 for c in Q:C.add(-active,*(R[c,u] for u in Q if u!=c))
 for E,k in K.items():
  D=set(Q)-set(E)
  for a,b in combinations(sorted(D),2):C.add(-k,-O[a,b])
  for u in Q:C.add(-k,*(R[c,u] for c in sorted(D) if c!=u))
  for c in D:C.atmost([R[c,u] for u in Q if u!=c],2,(-k,))
  for c in E:
   C.atleast([R[c,u] for u in Q if u!=c],2,(-k,))
   C.atleast([O[tuple(sorted((c,a)))] for a in sorted(D)],2,(-k,))
  C.add(-k,O[E])
 return K

def endpoint(C,j,d,b,unbalanced=False,mode='joint'):
 X,G,row,col=base.X,base.G,base.row,base.col; th=C.threshold
 groups=[[],[]] # prev triple stage, next edge stage
 for a in Q:
  if a==b:continue
  groups[1].append((a,b,col(j-d,d,b,a),row(j,d,a,b),[]))
 for a,z in product(Q,repeat=2):
  if z in (a,b):continue
  groups[0].append((a,z,col(j-2*d,d,z,a),row(j,d,z,b),[G(j-d,d,a,b,z)]))
 # Flags: near size 2 (p=0,r=2), near size 3 (p=r=1), near size 4 (p=2,r=0).
 Us=[[],[]];Vs=[[],[]];Ds=[[],[]]
 hf={u:th(row(j+d,d,b,u),2) for u in Q if u!=b}
 pres={u:th(row(j+d,d,b,u),1) for u in Q if u!=b}
 for t,gp in enumerate(groups):
  for a,z,L,R,hit in gp:
   L1,L2,L3=[th(L,k) for k in (1,2,3)];R1,R2,R3=[th(R,k) for k in (1,2,3)]
   h=C.AND([-L1,-R3]+[-v for v in hit]);Us[t].append((a,h,L,R))
   h4=C.AND([-R1,-L3]+[-v for v in hit]);Ds[t].append((a,h4,L,R))
   for u,v in zip([u for u in Q if u!=b],R):eq(C,hf[u],-v,(-h,))
   # Reverse dense endpoint multiplicity also follows from terminal relation below.
   if unbalanced and t==1:continue
   h3=C.AND([L1,R1,-L2,-R2]+[-v for v in hit]);Vs[t].append((a,h3,L,R))
   for u,v in zip([u for u in Q if u!=b],R):
    eq(C,pres[u],-v,(-h3,));base.special(C,j+d,d,b,set(Q)-{b,u},(-h3,-v))
 # dense actual terminal relations always exist, independent of active contexts.
 R4=[rel(C),rel(C)];O4=[dense(C,R) for R in R4];advance(C,j-3*d,d,*R4)
 # If no initial pair of columns is disjoint, no later pair can be disjoint.
 Oinit={}
 for a,c in PAIRS:
  Oinit[a,c]=C.OR([C.AND([-G(j+d,d,b,a,u),-G(j+d,d,b,c,u)]) for u in Q if u not in (a,c,b)])
 some_init=C.OR([-v for v in Oinit.values()])
 for O in O4:
  for v in O.values():C.add(v,some_init)
 # Enforce terminal dense demands simultaneously for all active contexts.
 for t,Ls in enumerate(Ds):
  terminal=j-(3-t)*d
  for a,h,L,R in Ls:
   for c,v in zip([c for c in Q if c!=a],L):
    for u in Q:
     if u!=c:C.add(-h,v,-R4[t][c,u],G(terminal,d,u,a,c))
 if mode=='dense':return
 # Actual balanced relation common across contexts, nested in dense relation.
 Bact=[C.OR([h for a,h,L,R in Vs[0]+Vs[1]]),C.OR([h for a,h,L,R in Vs[1]])]
 R3=[rel(C),rel(C)];advance(C,j-3*d,d,*R3)
 for t in (0,1):
  for k,v in R3[t].items():C.add(-v,R4[t][k])
 K=[balanced_stage(C,R3[t],Bact[t]) for t in (0,1)]
 for E,k in K[0].items():
  for F,l in K[1].items():
   if set(E)&set(F):C.add(-k,-l)
 for t,Ls in enumerate(Vs):
  terminal=j-(3-t)*d
  for a,h,L,R in Ls:
   for E,k in K[t].items():
    if a not in E:C.add(-h,-k)
    else:
     x=next(v for v in E if v!=a);C.add(-h,-k,L[[c for c in Q if c!=a].index(x)])
   for c,v in zip([c for c in Q if c!=a],L):
    for u in Q:
     if u!=c:C.add(-h,v,-R3[t][c,u],G(terminal,d,u,a,c))
 if mode=='densebal':return
 # Common selected sparse relation; same stage nested in actual R4, and R3 if a balanced context exists.
 Uact=[C.OR([h for a,h,L,R in Us[0]+Us[1]]),C.OR([h for a,h,L,R in Us[1]])]
 S=[]
 for t in (0,1):
  Vs0=[]
  for E,H,P in ST:
   v=C.new();Vs0.append((E,H,P,v));C.add(-v,Uact[t])
   for c,u in P.items():C.add(-v,R4[t][c,u]);C.add(-v,-Bact[0],R3[t][c,u])
  C.exact([v for E,H,P,v in Vs0],1,(-Uact[t],));S.append(Vs0)
 for E,H,P,v in S[0]:
  for F,I,T,w in S[1]:
   if H!=F:C.add(-v,-w);continue
   for c,u in T.items():C.add(-v,-w,-G(j-3*d,d,P[u],c,u))
 for t,Ls in enumerate(Us):
  terminal=j-(3-t)*d
  for a,h,L,R in Ls:
   for E,H,P,v in S[t]:
    if a not in H:C.add(-h,-v);continue
    for c,u in P.items():
     if c!=a:C.add(-h,-v,G(terminal,d,u,a,c))

def build(n,out,unbalanced=False,cyclic=False,mode='joint',norm=None,forbid_u0=False):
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
     C.add(th(L,1),th(R,3),-X(i+1,a,a,b))
     C.add(th(R,1),th(L,3),-X(i,b,b,a))
  if inside(i-1,i+1):
   for c in Q:
    if c==b:continue
    L=col(i-1,1,b,a);R=row(i+1,1,b,c);C.atleast(L+R,2,(X(i,a,c,b),));base.heavy_rect(C,i,a,b,c)
 for j,d,b in product(range(n),(-1,1),Q):
  if inside(j-3*d,j+d):endpoint(C,j,d,b,unbalanced,mode)
 if norm:
  i=n//2-1;Y=(0,2) if norm=='u0' else (2,3)
  for v in col(i,1,1,0):C.add(-v)
  for y in Q:
   if y!=1:
    v=X(i+1,0,y,1);C.add(v if y in Y else -v)
 C.write(out)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('out');p.add_argument('--unbalanced',action='store_true');p.add_argument('--cyclic',action='store_true');p.add_argument('--mode',choices=['dense','densebal','joint'],default='joint');p.add_argument('--norm',choices=['u0','u1']);p.add_argument('--forbid-u0',action='store_true');a=p.parse_args();build(a.n,a.out,a.unbalanced,a.cyclic,a.mode,a.norm,a.forbid_u0)
