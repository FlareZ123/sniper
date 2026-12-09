#!/usr/bin/env python3
"""Exact Petersen census with every edge length at least 3, through order 51.
Canonical augmentation by adding one unit to one edge; independent multiset Burnside counts.
"""
import collections, importlib.util, sys, time
from pathlib import Path
import numpy as np
path=Path(__file__).with_name('balanced-flow-census-agent1.py')
if not path.exists():path=Path(__file__).with_name('balanced-flow-census.py')
spec=importlib.util.spec_from_file_location('balanced',path);B=importlib.util.module_from_spec(spec);spec.loader.exec_module(B)

def multiset_counts(perms,p,tmax):
 sums=[0]*(tmax+1)
 for perm in perms:
  used=set();cy=[]
  for i in range(p):
   if i in used:continue
   j=i;k=0
   while j not in used:used.add(j);k+=1;j=perm[j]
   cy.append(k)
  a=[1]+[0]*tmax
  for d in cy:
   for i in range(d,tmax+1):a[i]+=a[i-d]
  sums=[a+b for a,b in zip(sums,a)]
 assert all(x%len(perms)==0 for x in sums)
 return [x//len(perms) for x in sums]

def run(maxn):
 G=B.kernel('petersen');E,b,mask,k,coef,pop=B.flow_terms(G);p=len(E);assert p==15 and b==6
 perms=B.edge_permutations(G,E);assert len(perms)==120
 tmax=maxn+b-1-3*p;assert 0<=tmax<=15
 powers=np.array([[1<<(4*j) for j in g] for g in perms],dtype=np.int64)
 shifts=np.arange(0,4*p,4,dtype=np.int64)
 A=((mask[:,None]>>np.arange(p))&1).astype(np.int16)
 base=3*pop[mask].astype(np.int16)-k
 want=multiset_counts(perms,p,tmax);print('Burnside by increment',want,flush=True)
 reps={0};total=0;wit=0;t=time.monotonic()
 for q in range(tmax+1):
  assert len(reps)==want[q];m=3*p+q;n=m-b+1;w=0;nexts=set()
  for code in sorted(reps):
   digits=((code>>shifts)&15).astype(np.int16);assert digits.sum()==q
   if q<tmax:
    images=powers@digits.astype(np.int64);assert int(images.min())==code
    # For every edge i, canonicalize the vector obtained by adding a unit at i.
    # No nibble can carry because total increment <=15.
    children=(images[:,None]+powers).min(axis=0)
    nexts.update(map(int,children))
   exp=base+A@digits;assert exp.min()>=0 and exp.max()<m
   r=[int(x) for x in np.bincount(exp,weights=coef,minlength=m)]
   P=B.numerator(r,m,b);Q=B.quotient(P,b);z=B.certify(B.bernstein(Q))
   if z:
    a,d=z;assert 0<a<d and B.homogeneous(P,a,d)<=0
    w+=1;print('WITNESS','n',n,'code',code,'at',f'{a}/{d}','lengths',list(map(int,digits+3)),'sign',(B.homogeneous(P,a,d)>0)-(B.homogeneous(P,a,d)<0),flush=True)
  total+=len(reps);wit+=w;print('COUNT',n,len(reps),w,'seconds',time.monotonic()-t,flush=True);reps=nexts
 print('PASS',total,'witnesses',wit,'seconds',time.monotonic()-t,flush=True)
if __name__=='__main__':run(int(sys.argv[1]))
