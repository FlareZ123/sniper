#!/usr/bin/env python3
"""Necessary exact-frontier local base. Unknown vertices only relax constraints."""
from itertools import combinations
from functools import lru_cache
from oddstar_frontier_common_agent7 import CNF, iffand, guarded_atmost

@lru_cache(maxsize=1)
def makebase(q,g,holes,strong=False,selected_holes=True,heavy_hub=True,only2=False):
 n=q+5*g;h=n;L=list(range(n));V=L+[h];R0=list(range(q));Good=[i for i in L if i not in holes];C=CNF();k=q//4
 U=lambda i:C.v('unsat',i);F=lambda i,j,w:C.v('hit',*sorted((i,j)),w);R=lambda i,j:C.v('res',i,j);G=lambda i,j,w:C.v('group',i,*sorted((j,w)));A=lambda b,i:C.v('mark',b,i);K=lambda i,k:C.v('deficit',i,k);H=lambda i:C.v('heavyrecipient',i);M=lambda i,j:C.v('selected',i,j)
 def label(i):return -1 if i<q else (i-q)//5
 C.add(U(h))
 if only2:assert q==8 and not heavy_hub and not selected_holes
 else:C.add(K(h,k));C.add(H(h) if heavy_hub else -H(h))
 for i in L:C.add(R(h,i) if i<q else -R(h,i));C.add(R(i,h) if i in holes else -R(i,h))
 for i,j in combinations(L,2):
  same=label(i)==label(j) and i>=q;f,r=F(h,i,j),F(h,j,i)
  C.add(G(h,i,j) if same else -G(h,i,j))
  if same:C.add(f,r);C.add(-f,-r)
  else:
   if i>=q:C.add(-f)
   if j>=q:C.add(-r)
   if i<q and j<q and q==4:C.add(f,r)
 for j in R0:C.add(*(F(h,i,j) for i in R0 if i!=j))
 if q==8:
  for S in combinations(R0,3):C.add(*(F(h,i,j) for i in S for j in S if i!=j))
 if q>=8:
  for S in combinations(R0,5):
   miss=[]
   for i,j in combinations(S,2):
    z=C.v('nonconf',i,j);iffand(C,z,[-F(h,i,j),-F(h,j,i)]);miss.append(z)
   C.add(*miss)
  arcs=[F(h,i,j) for i in R0 for j in R0 if i!=j];C.atmost([-x for x in arcs],len(arcs)-(2*q-2*k),('internalmin',))
 if q>=12:
  for S in combinations(R0,k+1):
   ind=C.v('ind',*S);iffand(C,ind,[-F(h,i,j) for i in S for j in S if i!=j]);guarded_atmost(C,[F(h,i,j) for i in S for j in R0 if j!=i],2*len(S)-5,('indcost',*S),[ind])
 for i,j in combinations(V,2):
  C.atmost([F(i,j,z) for z in V if z not in (i,j)],2,('image',i,j));C.add(-R(i,j),-R(j,i))
 for i in L:
  O=[j for j in V if j!=i]
  for j in O:C.add(-R(i,j),U(i))
  for j,l in combinations(O,2):
   z=G(i,j,l);x,y=F(i,j,l),F(i,l,j);C.add(-z,-R(i,j));C.add(-z,-R(i,l));C.add(-z,x,y);C.add(-z,-x,-y);C.add(-x,R(i,j),z);C.add(-y,R(i,l),z)
  for j,l,w in combinations(O,3):
   x,y,z=G(i,j,l),G(i,j,w),G(i,l,w);C.add(-x,-y,z);C.add(-x,-z,y);C.add(-y,-z,x)
  for j in O:C.atmost([G(i,j,l) for l in O if l!=j],4,('groupsize',i,j))
 if only2:
  # Retained unsaturated vertices all have k=2, q=8, D=2, no selection.
  for i in V:
   O=[j for j in V if j!=i]
   C.atmost([R(i,j) for j in O],8,('rescap',i))
   for S in combinations(O,3):C.add(*[-R(i,j) for j in S],*(F(i,j,l) for j in S for l in S if j!=l))
  for j in V:
   hits=[]
   for i in V:
    if i==j:continue
    arr=[]
    for l in V:
     if l in (i,j):continue
     z=C.v('rawhit',i,l,j);iffand(C,z,[R(i,l),F(i,l,j)]);arr.append(z)
    base=C.v('base',i,j);C.add(-R(i,j),*arr,base);hits+=arr+[base]
   C.atmost(hits,4,('satcap',j));guarded_atmost(C,hits,2,('lightcap',j),[U(j)])
  return C
 # actual equality types; all selections unique
 for i in V:
  kinds=[K(i,d) for d in (1,2,3,4)];C.amo(kinds);C.add(-U(i),*kinds)
  for z in kinds:C.add(-z,U(i))
  C.add(-K(i,3),H(i));C.add(-K(i,4),-H(i));C.add(-H(i),U(i))
  O=[j for j in V if j!=i]
  for d in (1,2,3,4):guarded_atmost(C,[R(i,j) for j in O],4*d,('rescap',i,d),[K(i,d)])
  for j,l in combinations(O,2):C.add(-K(i,1),-R(i,j),-R(i,l),F(i,j,l),F(i,l,j))
  if strong:
   for S in combinations(O,3):C.add(-K(i,2),*[-R(i,j) for j in S],*(F(i,j,l) for j in S for l in S if j!=l))
  C.amo([M(i,j) for j in O])
  for j in O:C.add(-M(i,j),K(i,1));C.add(-M(i,j),R(i,j));C.add(-M(i,j),H(j));C.add(-M(i,j),U(j));C.add(-H(j),-R(i,j),M(i,j));C.add(-K(j,4),-R(i,j))
  if i==h and k==1:C.add(*(M(i,j) for j in R0))
  elif strong and i not in holes:
   for S in combinations(O,4):C.add(-K(i,1),*[-R(i,j) for j in S],*[M(i,j) for j in S])
  if i in holes and selected_holes:
   xs=[]
   for j in O:
    for l in O:
     if j==l:continue
     z=C.v('cross',i,j,l);iffand(C,z,[R(i,j),F(i,j,l),-R(i,l)]);xs.append(z)
   C.atmost(xs,2,('crosscap',i))
 for j in V:
  hits=[];marks=[]
  for i in V:
   if i==j:continue
   arr=[]
   for l in V:
    if l in (i,j):continue
    z=C.v('rawhit',i,l,j);iffand(C,z,[R(i,l),F(i,l,j)]);arr.append(z);C.add(-H(j),-z,M(i,j));C.add(-K(j,4),-z)
   base=C.v('base',i,j);C.add(-R(i,j),*arr,base);hits+=arr+[base];marks.append(M(i,j))
   guarded_atmost(C,arr,2,('selectedhits',i,j),[M(i,j)])
   guarded_atmost(C,arr,1,('uniqueheavy',i,j),[K(i,1),U(j),R(i,j),-M(i,j)])
   if (i in holes and selected_holes) or (i==h and k==1):
    C.add(-R(i,j),*arr)
    for z in arr:C.add(-M(i,j),*[a for a in arr if a!=z])
  guarded_atmost(C,hits,4,('satcap',j),[-U(j)])
  guarded_atmost(C,hits,2,('lightcap',j),[U(j),-H(j)])
  guarded_atmost(C,hits,4,('heavycap',j),[H(j)])
  guarded_atmost(C,hits,2,('high3cap',j),[K(j,3)])
  guarded_atmost(C,marks,2,('markcap',j),[H(j)])
  guarded_atmost(C,marks,1,('mark3cap',j),[K(j,3)])
 return C
