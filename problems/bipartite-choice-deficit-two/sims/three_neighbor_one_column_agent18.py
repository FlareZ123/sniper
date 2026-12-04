#!/usr/bin/env python3
"""Exact replay of positive-product/square certificates for the one-column case.
Supports are fixed. Coefficients are reconstructed by rational elimination, then
checked for nonnegativity and exact polynomial identity. No optimizer is used.
"""
import base64,json,zlib
from collections import defaultdict
from fractions import Fraction
from itertools import combinations
SUPPORT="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"

def mul(A,B):
 c=defaultdict(int)
 for i,v in A.items():
  for j,w in B.items():c[tuple(sorted(i+j))]+=v*w
 return {k:v for k,v in c.items() if v}
def add(A,B,c=1):
 z=defaultdict(int,A)
 for k,v in B.items():z[k]+=c*v
 return {k:v for k,v in z.items() if v}

def build(full,mask,eq,regime):
 V=[{(i,):1} for i in range(5)];one={():1}
 if eq==0:
  A=V[:2]+[{():1,(0,):-1,(1,):-1}];U=V[2:]
 else:
  A=V[:3];U=V[3:]+[{():1,(3,):-1,(4,):-1}]
 R=[add(add(one,A[i],-1),U[i],-1) for i in range(3)]
 t=add(add(A[0],A[1]),A[2]);z=add(add(U[0],U[1]),U[2]);Q=add({():-1},t,3)
 qs=[add(add({():-1},A[i],3),A[j],3) for i,j in combinations(range(3),2)]
 if full:
  assert eq==1 and mask==7
  F=V+[U[2],add(one,t,-1),Q,add(A[0],A[1],-1),add(A[1],A[2],-1)]
  if regime:F.append(qs[regime-1])
  if regime<3:F.append(add({},qs[regime],-1))
 else:
  F=A+U+R+[add(one,z,-1) if eq==0 else add(one,t,-1),Q]
  if mask==1:F.append(add(A[1],A[2],-1))
  if mask==3:F.append(add(A[0],A[1],-1))
  if mask==3:F.append(qs[0] if regime else add({},qs[0],-1))
  F=[f for f in F if f]
 R=[r if mask>>i&1 else {} for i,r in enumerate(R)]
 p={}
 for h,(i,j) in enumerate(combinations(range(3),2)):
  k=3-i-j
  B=add(add(mul(A[i],A[j]),mul(A[i],R[j])),mul(A[j],R[i]))
  if (full and h<regime) or (not full and mask==3 and h==0 and regime):B=add(B,mul(qs[h],mul(R[i],R[j])),-1)
  p=add(p,mul(U[k],B));p=add(p,mul(mul(U[i],U[j]),add(A[k],mul(Q,R[k]),-1)))
 p=add(p,mul(Q,mul(U[0],mul(U[1],U[2]))),-1)
 fs=A+U;S=[]
 for i in range(6):
  f=add(one,fs[i],-2);S.append(mul(f,f))
 for i,j in combinations(range(6),2):
  for f in [add(fs[i],fs[j],-1),add(add(one,fs[i],-1),fs[j],-1)]:S.append(mul(f,f))
 if not full and mask==1 and eq==1:
  for i,j in combinations(range(len(F)),2):
   f=add(F[i],F[j],-1);S.append(mul(f,f))
 for i,j in combinations(range(3),2):
  for f in [add(add(A[i],A[j]),add(U[i],U[j]),-1),add(add(A[i],U[j]),add(A[j],U[i]),-1),add(add(one,A[i],-2),A[j],-1),add(add(one,A[j],-2),A[i],-1)]:S.append(mul(f,f))
 return F,S,p

def solve(cols,target):
 mons=sorted(set(target).union(*(set(p) for p in cols)),key=lambda m:(len(m),m))
 n=len(cols);rows=[]
 for m in mons:
  row={i:Fraction(p[m]) for i,p in enumerate(cols) if m in p}
  if m in target:row[n]=Fraction(target[m])
  if row:rows.append(row)
 for k in range(n):
  i=min((i for i in range(k,len(rows)) if rows[i].get(k)),key=lambda i:len(rows[i]),default=-1)
  assert i>=0,('rank',k,n)
  rows[k],rows[i]=rows[i],rows[k];pivot=rows[k];val=pivot[k]
  pivot={j:v/val for j,v in pivot.items()};rows[k]=pivot
  for i in range(k+1,len(rows)):
   row=rows[i];val=row.get(k)
   if val:
    for j,v in pivot.items():
     q=row.get(j,0)-val*v
     if q:row[j]=q
     else:row.pop(j,None)
 assert all(not row for row in rows[n:]),'inconsistent'
 x=[Fraction(0)]*n
 for k in range(n-1,-1,-1):x[k]=rows[k].get(n,0)-sum(v*x[j] for j,v in rows[k].items() if k<j<n)
 return x

def check():
 supports=json.loads(zlib.decompress(base64.b64decode(SUPPORT)))
 cases=[(True,7,1,r) for r in range(4)]+[(False,m,e,r) for e in range(2) for m in [1,3] for r in range(1 if m==1 else 2)]
 assert len(supports)==len(cases)==10
 for case,sup in zip(cases,supports):
  F,S,target=build(*case);cols=[]
  for lab in sup:
   if lab[0]=='P':p={():1};seq=lab[1]
   else:assert lab[0]=='S';p=S[lab[1]];seq=lab[2]
   for j in seq:p=mul(p,F[j])
   cols.append(p)
  x=solve(cols,target);out={}
  for q,p in zip(x,cols):
   assert q>=0,(case,q)
   out=add(out,p,q)
  assert out==target,(case,out,target)
  print('PASS',case,len(sup),flush=True)
if __name__=='__main__':check()
