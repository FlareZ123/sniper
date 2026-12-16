#!/usr/bin/env python3
"""Exhaustive normalized CNFs for adjacent robust P5 arcs (ten colours).
No fixed strategy templates: only the classified cubic Lehman orbit of one
endpoint matrix is normalized. All other matrices remain arbitrary.
See im-results/p5-robust-arcs-agent84.md for the game-to-CNF proof.
"""
from itertools import product, combinations, permutations
import argparse

TYPES=((7,56,70,100,112,131,137,152),(7,50,76,100,112,131,137,152))
CASES=((0,0),(1,0),(1,3))
Q=tuple(range(10)); COMMON=tuple(range(3,10))

class CNF:
 def __init__(self):self.n=0;self.clauses=[]
 def var(self):self.n+=1;return self.n
 def add(self,*lits):
  c=[]
  for x in lits:
   if x is True:return
   if x is False:continue
   if -x in c:return
   if x not in c:c.append(x)
  self.clauses.append(c)
 def neg(self,x):return not x if isinstance(x,bool) else -x
 def exact(self,ls,k):
  ls=list(ls);k-=sum(x is True for x in ls);ls=[x for x in ls if not isinstance(x,bool)]
  if k<0 or k>len(ls):self.add();return
  for a in combinations(ls,k+1):self.add(*(-x for x in a))
  for a in combinations(ls,len(ls)-k+1):self.add(*a)
 def andvar(self,x,y):
  if x is False or y is False:return False
  if x is True:return y
  if y is True:return x
  z=self.var();self.add(-z,x);self.add(-z,y);self.add(z,-x,-y);return z
 def save(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.clauses)}\n')
   for cl in self.clauses:f.write(' '.join(map(str,cl))+' 0\n')

def check_normalization():
 """The two independent row/column orbit types are from lehman8_110.cpp.
 Check the additional row orbits needed when l is a distinguished label."""
 observed=[]
 for typ,T in enumerate(TYPES):
  autos=[]
  for p in permutations(range(8)):
   rows=tuple(sum(1<<p[j] for j in range(8) if b>>j&1) for b in T)
   if set(rows)==set(T):autos.append(tuple(T.index(b) for b in rows))
  orbits=sorted({tuple(sorted({a[i] for a in autos})) for i in range(8)})
  covers=[r for r in combinations(range(8),3) if T[r[0]]|T[r[1]]|T[r[2]]==255]
  assert len(covers)==8
  observed.extend((typ,o[0]) for o in orbits)
  print('type',typ,'automorphisms',len(autos),'row orbits',orbits,'cover triples',covers)
 assert tuple(observed)==CASES
 print('PASS all distinguished-row normalizations')

def encode(case=-1,extra=True):
 C=CNF();ng=C.neg;av=C.andvar;data=[];lists=[]
 for start,missing in ((0,1),(1,2)):
  D=tuple(x for x in Q if x not in (0,missing));U=[];B=[];S=[];tight={};req={}
  for side in range(2):
   u={(b,x):(True if b==x else C.var()) for b,x in product(D,repeat=2)};U.append(u)
   z={(c,b):(False if b==c else C.var()) for c,b in product(D,repeat=2)};B.append(z)
   for x in D:
    C.exact([u[x,b] for b in D],3);C.exact([u[b,x] for b in D],3)
    C.exact([z[x,b] for b in D],3);C.exact([z[b,x] for b in D],3)
   s={};S.append(s)
   for c,a in product(D,repeat=2):
    p=[av(z[c,b],u[b,a]) for b in D];s[c,a]=C.var();t=s[c,a]
    # BU[c,a] = 1 + slack[c,a].
    C.add(*p)
    for i,j in combinations(p,2):C.add(ng(i),ng(j),t)
    for p3 in combinations(p,3):C.add(*(ng(v) for v in p3))
    for i in range(len(p)):C.add(-t,*(p[:i]+p[i+1:]))
   for x in D:C.exact([s[x,a] for a in D],1);C.exact([s[a,x] for a in D],1)
   for a,b in product(D,repeat=2):
    for x in D:
     va=start+(0 if side==0 else 4);vi=start+(1 if side==0 else 3)
     ext,inner=(a,b) if side==0 else (b,a)
     req[va,a,b,x]=u[inner,x] if x not in (inner,ext) else False
     c,outer=(b,a) if side==0 else (a,b)
     req[vi,a,b,x]=av(z[c,x],ng(u[x,outer]))
    tight[va,a,b]=True if ext==inner else ng(u[inner,ext]);tight[vi,a,b]=ng(s[c,outer])
  for a,b in product(D,repeat=2):
   for x in D:
    v=av(ng(B[0][x,a]),ng(B[1][x,b])) if x not in (a,b) else False
    req[start+2,a,b,x]=v
   C.exact([req[start+2,a,b,x] for x in D],2);tight[start+2,a,b]=True
  data.append((D,U,B,S));lists.append((req,tight))
 # A common guess must meet both lists whenever both have two targets.
 for v in range(1,5):
  for a,b in product(COMMON,repeat=2):
   L,TL=lists[0];R,TR=lists[1]
   inter=[av(L[v,a,b,x],R[v,a,b,x]) for x in COMMON]
   C.add(ng(TL[v,a,b]),ng(TR[v,a,b]),*inter)
 if extra:
  DA,UA,BA,_=data[0];DB,UB,BB,_=data[1]
  for a,x in product(COMMON,repeat=2):
   if a==x:continue
   C.add(-UB[0][a,1],-UB[0][a,x],BA[0][a,x]);C.add(-UB[0][a,1],-UB[0][a,x],UA[0][x,2])
   C.add(-UA[1][a,2],-UA[1][a,x],BB[1][a,x]);C.add(-UA[1][a,2],-UA[1][a,x],UB[1][x,1])
 if case>=0:
  typ,distinguished=CASES[case];T=TYPES[typ];order=list(COMMON);order.insert(distinguished,2);D,U,B,_=data[0];u=U[0];z=B[0]
  # P[x,j] assigns actual column label x to a template column index j.
  P={(x,j):(C.var() if T[i]>>j&1 else False) for i,x in enumerate(order) for j in range(8)}
  for x in order:C.exact([P[x,j] for j in range(8)],1)
  for j in range(8):C.exact([P[x,j] for x in order],1)
  for i,b in enumerate(order):
   for x,j in product(order,range(8)):
    C.add(ng(P[x,j]),u[b,x] if T[i]>>j&1 else ng(u[b,x]))
  covers=[sum(1<<j for j in r) for r in combinations(range(8),3) if T[r[0]]|T[r[1]]|T[r[2]]==255];assert len(covers)==8
  W={(x,c):(False if c>>i&1 else C.var()) for i,x in enumerate(order) for c in covers}
  for x in order:C.exact([W[x,c] for c in covers],1)
  for c in covers:C.exact([W[x,c] for x in order],1)
  for x,c in product(order,covers):
   for i,b in enumerate(order):C.add(ng(W[x,c]),z[x,b] if c>>i&1 else ng(z[x,b]))
 return C

def main():
 p=argparse.ArgumentParser();p.add_argument('cnf',nargs='?');p.add_argument('--case',type=int,choices=(-1,0,1,2),default=-1);p.add_argument('--no-extra',action='store_true');p.add_argument('--check-normalization',action='store_true');a=p.parse_args()
 if a.check_normalization:check_normalization()
 if a.cnf:
  C=encode(a.case,not a.no_extra);C.save(a.cnf);print('vars',C.n,'clauses',len(C.clauses),'case',a.case)
if __name__=='__main__':main()
