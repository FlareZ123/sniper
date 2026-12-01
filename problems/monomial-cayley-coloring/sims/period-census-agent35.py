#!/usr/bin/env python3
"""Exact finite periodic/antiperiodic character generator. Requires SymPy."""
import sympy as s
from sympy.matrices.normalforms import hermite_normal_form
from math import prod,lcm
f=[1,-1,1,-1,0,0,-1,1,-1,1,-1,1,-1,1,-1,0,0,-1,1,-1,1];d=20
def mulx(v):return [-v[-1]*f[0]]+[v[i-1]-v[-1]*f[i] for i in range(1,d)]
V=[[1]+[0]*19]
for i in range(170):V.append(mulx(V[-1]))
def get(m,anti):return s.Matrix(d,d,lambda i,j:V[m+j][i]+(1 if anti else -1)*(i==j))
cases=total=0
for m in range(1,151):
 for anti in [False,True]:
  M=get(m,anti).T;H=hermite_normal_form(M);ds=[int(H[i,i]) for i in range(d)];D=prod(ds)
  assert all(t>0 for t in ds) and all(H[i,j]==0 for i in range(d) for j in range(i))
  if D>100000000:continue
  inv=M.inv();U=inv*H
  assert all(x.q==1 for x in U) and abs(U.det())==1
  inds=[i for i in range(d) if ds[i]>1]
  L=s.Matrix(d,len(inds),lambda i,j:inv[i,inds[j]])
  E=lcm(*(int(x.q) for x in L));assert D%E==0
  print(m,int(anti),D,E,len(inds),flush=True)
  for j,i in enumerate(inds):
   R=[sum(V[n][k]*L[k,j] for k in range(d))*E for n in range(m)]
   assert all(x.q==1 for x in R)
   print(ds[i],*(int(x)%E for x in R),flush=True)
  cases+=1;total+=D
assert (cases,total)==(168,967480464)
