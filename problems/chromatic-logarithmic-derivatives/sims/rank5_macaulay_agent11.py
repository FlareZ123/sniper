"""Exact rank-five Macaulay/cardinality cap conversion.
Inputs: nonnegative integer Hilbert-function upper caps U_j, U_0=1,U_1=5.
Outputs: tighter caps and rational adjacent-ratio bounds. No curvature signs.
"""
from math import comb
from fractions import Fraction as F
from functools import lru_cache
from collections import defaultdict
import numpy as np
@lru_cache(None)
def growth(j):
 B=comb(j+4,4)
 out=np.zeros(B+1,dtype=np.int64)
 if j==1:
  x=np.arange(B+1,dtype=np.int64);out=x*(x+1)//2
 else:
  prev=growth(j-1)
  for a in range(j,j+5):
   x=comb(a,j);y=min(B+1,comb(a+1,j));out[x:y]=comb(a+1,j+1)+prev[:y-x]
 assert np.all(out[:-1]<=out[1:]);assert out[-1]==comb(j+5,4)
 return out
@lru_cache(None)
def prefix_arg(j):
 A=growth(j);n=len(A);out=np.zeros(n,dtype=np.int32);k=1
 for u in range(1,n):
  if int(A[u])*k>int(A[k])*u:k=u
  out[u]=k
 return out
def caps(U):
 D=len(U)-1;U=list(map(int,U));assert U[0]==1 and U[1]==5
 R=[F(0),F(5)]
 for j in range(1,D):
  U[j+1]=min(U[j+1],int(growth(j)[U[j]]))
  if not U[j+1]:R.append(F(0));continue
  A=growth(j);v=U[j];w=U[j+1];x=min(v,int(np.searchsorted(A,w,side='right'))-1)
  r=F(0)
  if x:
   k=int(prefix_arg(j)[x]);r=F(int(A[k]),k)
  if x<v:r=max(r,F(w,x+1))
  R.append(min(R[-1],r,F(j+5,j+1)))
 return U,R
def moncount(gs,D):
 gs=sorted(set(gs),key=lambda g:(sum(g),g));min_g=[]
 for g in gs:
  if not any(all(a<=b for a,b in zip(h,g)) for h in min_g):min_g.append(g)
 a={(0,)*5:1}
 for g in min_g:
  b=defaultdict(int,a)
  for h,c in a.items():
   q=tuple(map(max,zip(g,h)))
   if sum(q)<=D:b[q]-=c
  a={h:c for h,c in b.items() if c}
 B=[comb(j+4,4) for j in range(D+1)];U=[0]*(D+1)
 for h,c in a.items():
  s=sum(h)
  for j in range(s,D+1):U[j]+=c*B[j-s]
 assert all(0<=u<=b for u,b in zip(U,B));return U
if __name__=='__main__':
 D=49
 for L in [10,11,12,13,14]:
  G=[(L-1,0,0,0,0),(0,L-1,0,0,0),(0,0,L-1,0,0),(0,0,1,L-2,0),(0,0,0,1,L-2)]
  U,R=caps(moncount(G,D));print(L,[(U[j],str(R[j])) for j in [10,20,30,40,49]])
