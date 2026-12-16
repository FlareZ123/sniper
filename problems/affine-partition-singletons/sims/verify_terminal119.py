#!/usr/bin/env python3
"""Exact incidence separation for a mass-48 direction multiset at a matched double.
Run inherited weighted_pencils30 in modes 1 12, 1 11, 1 10, 2 12 to generate
unit.out, unit11.out, unit10.out, double.out.  Only standard library for replay.
"""
from itertools import combinations, product
from math import comb
from pathlib import Path
import json,sys
I=range(5); J=range(2,5); IP=list(combinations(I,2)); JP=list(combinations(J,2))

def profiles(total,slots=18,k=5):
 if total<0 or slots<0:return
 if k==1:
  if total<=slots:yield (total,)
  return
 for n in range(min(total//k,slots)+1):
  for p in profiles(total-n*k,slots-n,k-1):yield p+(n,)

def read(name):
 return {p[:5] for l in Path(name+'.out').read_text().splitlines() if l.startswith('P ') for p in [tuple(map(int,l.split()[1:7]))] if p[5]==0}

def feat(a,p,q):
 return (1,*p,*(comb(x,2) for x in p),*(p[i]*p[j] for i,j in IP),*(int(a==i) for i in range(3)),*(a*x for x in p),sum(q),comb(sum(q),2),*(q[j] for j in J),*(a*q[j] for j in J),*(p[i]*q[j] for i in I for j in J),*(comb(q[j],2) for j in J),*(q[i]*q[j] for i,j in JP))

def cols():
 unit=[read('unit'),read('unit11'),read('unit10')];doubles=read('double')
 assert list(map(len,unit))==[182,43,9] and len(doubles)==8
 for a,pp in enumerate([profiles(12),unit[0],doubles]):
  for p in sorted(pp):
   assert sum((i+1)*p[i] for i in I)==12+17*a
   if a==0 and sum(p)<3:continue
   for qq in product(*(range(p[j]+1) for j in J)):
    q=(0,0,*qq);n=sum(q)
    if n>(1,2,0)[a]:continue
    if a==1:
     p2=tuple(p[i]-q[i]+(q[i+1] if i<4 else 0) for i in I)
     if p2 not in unit[n]:continue
    yield feat(a,p,q)

def rhs(h,b):
 return (307,*(18*x for x in h),*(comb(x,2) for x in h),*(h[i]*h[j] for i,j in IP),260,46,1,*((i+3)*h[i] for i in I),108,15,*(18*b[j] for j in J),*((j+3)*b[j] for j in J),*(h[i]*b[j]+17*(i==j)*b[j] for i in I for j in J),*(comb(b[j],2) for j in J),*(b[i]*b[j] for i,j in JP))

def rows():
 # mass equations sum i H_i=250, sum i(6-i) H_i=574.
 for h5 in range(51):
  for h4 in range((250-5*h5)//4+1):
   R=250-5*h5-4*h4; D=5*R-(574-5*h5-8*h4)
   if D<0:continue
   for h3 in range(min(R//3,D//6)+1):
    z=D-6*h3
    if z%2:continue
    h2=z//2;h1=R-3*h3-2*h2
    if h1<0:continue
    h=(h1,h2,h3,h4,h5)
    assert sum((i+1)*h[i] for i in I)==250 and sum((i+1)*(5-i)*h[i] for i in I)==574
    if sum(h)<56 or sum(h[2:])<6:continue
    for b3 in range(min(6,h3)+1):
     for b4 in range(min(6-b3,h4)+1):
      b5=6-b3-b4
      if b5>h5:continue
      yield rhs(h,(0,0,b3,b4,b5))

def dot(x,y):
 assert len(x)==len(y)
 return sum(a*b for a,b in zip(x,y))

def verify(y):
 assert len(y)==58 and all(type(z)==int for z in y)
 C=list(cols());N=0;hi=None;lo=min(dot(c,y) for c in C)
 for r in rows():
  N+=1;v=dot(r,y);hi=v if hi is None else max(hi,v)
 assert (len(C),N,lo,hi)==(388,93345,0,-2741),(len(C),N,lo,hi)
 print('PASS',len(C),'columns,',N,'RHS; min',lo,'max',hi)

if __name__=='__main__':verify(json.loads(Path(sys.argv[1]).read_text()))
