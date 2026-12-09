#!/usr/bin/env python3
"""Independent top-degree-only split relaxation for A56's reducible normal form.
No quartic coefficient function, Fourier values of subset sums or endpoint product
factorization are assumed. All linear systems are exact F5 arrays.
"""
from itertools import combinations, combinations_with_replacement, product
from collections import defaultdict, Counter
import numpy as np

p=5
Y=np.array([(1,0,0,0)]*2+[(0,1,0,0)]*2+[(0,0,1,0)]*2+[(0,0,0,1)]*2+[(0,1,0,4)]*2+[(0,1,4,0)]*2,dtype=np.int16)
B=np.array([[4,3,4,4],[3,3,4,4],[4,4,0,3],[4,4,3,0]],dtype=np.int16)
h=np.array([3,2,1,1],dtype=np.int16)
V=np.array([[k//5**i%5 for i in range(4)] for k in range(625)],dtype=np.int16)
E=np.eye(4,dtype=np.int16)
MON=[list(combinations_with_replacement(range(4),d)) for d in range(5)]
IX=[{t:i for i,t in enumerate(m)} for m in MON]
NEXT=[np.array([[IX[d+1][tuple(sorted(t+(j,)))] for j in range(4)] for t in MON[d]]) for d in range(4)]

def mul(q,v):
 d=next(i for i,mon in enumerate(MON) if len(mon)==len(q))
 out=np.zeros(len(MON[d+1]),dtype=np.int16)
 for i in range(len(q)):
  for j in range(4):out[NEXT[d][i,j]]+=q[i]*v[j]
 return out%5

def prod(*vs):
 q=np.array([1],dtype=np.int16)
 for v in vs:q=mul(q,v)
 return q

def psi(u,v,w):
 return int((u@h*(v@B@w)+v@h*(u@B@w)+w@h*(u@B@v))%5)

W=[sum(1<<j for j in range(12) if ((j+4)&w).bit_count()%2) for w in range(16)]
C=defaultdict(list)
for J in combinations(range(12),3):
 mask=sum(1<<j for j in J);C[min(mask^w for w in W)].append(J)
classes=list(C.values())
assert Counter(map(len,classes))=={1:28,2:72,3:16}
T=np.array([psi(*(E[j] for j in J)) for J in MON[3]],dtype=np.int16)

def linmul(v,d):
 # R_d coefficient row multiplied by L_v, matrix d -> d+1.
 M=np.zeros((len(MON[d]),len(MON[d+1])),dtype=np.int16)
 for i in range(len(MON[d])):
  for j in range(4):M[i,NEXT[d][i,j]]+=v[j]
 return M%5

def affine(A,b):
 # Return a solution x0 and columns spanning the kernel, or None.
 R=np.column_stack([A,b]).astype(np.int16)%5
 n=R.shape[1]-1;row=0;piv=[]
 for j in range(n):
  z=np.flatnonzero(R[row:,j])
  if len(z)==0:continue
  k=row+z[0];R[[row,k]]=R[[k,row]]
  R[row]=R[row]*pow(int(R[row,j]),-1,5)%5
  fac=R[:,j:j+1].copy();fac[row]=0
  R=(R-fac*R[row])%5
  piv.append(j);row+=1
  if row==len(R):break
 if np.any(R[row:,-1]):return None
 free=[i for i in range(n) if i not in piv]
 x=np.zeros(n,dtype=np.int16);x[piv]=R[:row,-1]
 N=np.zeros((n,len(free)),dtype=np.int16)
 if free:
  N[free,np.arange(len(free))]=1;N[piv,:]=-R[:row,free]%5
 assert np.all((A@x-b)%5==0) and np.all(A@N%5==0)
 return x,N

# Full cubic equations checked directly in this independent normalization.
for cl in classes:
 assert sum(psi(*(Y[i] for i in J)) for J in cl)%5==1

# Precompute products and contraction matrices.
CM=[linmul(v,3) for v in V]
enc=lambda v:int(v@np.array([1,5,25,125],dtype=np.int16))

def for_type(g):
 y=Y[g];avoid=[];cont=[]
 for cl in classes:
  good=[J for J in cl if g in J]
  if not good:
   W3=sum((prod(*(Y[j] for j in J)) for J in cl),np.zeros(20,dtype=np.int16))%5
   avoid.append(W3@linmul(y,3)%5)
  else:
   assert len(good)==1
   A2=prod(*(Y[j] for j in good[0] if j!=g))
   B3=sum((prod(*(Y[j] for j in J)) for J in cl if J!=good[0]),np.zeros(20,dtype=np.int16))%5
   cont.append((A2,B3))
 assert len(avoid)==61 and len(cont)==55
 a0=affine(np.array(avoid,dtype=np.int16),np.full(61,3,dtype=np.int16))
 assert a0 is not None
 x0,N0=a0
 # Q4(a,-,-,-)=Psi; 20 equations. Re-use the avoiding affine space.
 pairs=[]
 for a in range(1,625):
  M=CM[a];r=affine(M@N0%5,(T-M@x0)%5)
  if r is not None:
   c,N=r;pairs.append((a,(x0+N0@c)%5,N0@N%5))
 print('g',g+4,'avoiding free',N0.shape[1],'pair candidates',len(pairs), 'nullity',dict(Counter(N.shape[1] for a,x,N in pairs)),flush=True)
 # Top-only endpoint constraints. All three permutations of the selected two
 # positions are represented by two equations; the third follows from contraction.
 # Q4(L_u L_w A2 + L_y B3) = 3
 # Q4(L_u L_y A2 + L_w B3) = 3
 # Precompute exact linear rows in each endpoint and quadratic rows when needed.
 A2=np.array([a for a,b in cont],dtype=np.int16);B3=np.array([b for a,b in cont],dtype=np.int16)
 LY=A2@linmul(y,2)%5
 LB=B3@linmul(y,3)%5
 # For all u, rows with L_u(L_y A2-B3).
 D=LY-B3
 DU=np.array([D@M%5 for M in CM],dtype=np.int16)
 # Products A2 * L_u, then multiply by L_w. 625 x 55 x 20.
 AU=np.array([A2@linmul(u,2)%5 for u in V],dtype=np.int16)
 out=[];tests=0;linearpass=0
 for a,x,N in pairs:
  base=B3@CM[a]%5
  for u in range(625):
   w=enc((V[a]-V[u])%5)
   if u>w:continue # unordered endpoints, other equation follows from contraction
   R2=(DU[u]+base)%5
   r=affine(R2@N%5,(3-R2@x)%5);tests+=1
   if r is None:continue
   linearpass+=1;c,N2=r;xx=(x+N@c)%5;NN=N@N2%5
   R1=(AU[u]@CM[w]+LB)%5
   q=affine(R1@NN%5,(3-R1@xx)%5)
   if q is not None:out.append((a,u,w,NN.shape[1]- (NN.shape[1]-q[1].shape[1])))
 print('g',g+4,'unordered endpoint tests',tests,'linear pass',linearpass,'survivors',out,flush=True)
 return pairs,out

if __name__=='__main__':
 import sys
 G=list(map(int,sys.argv[1:])) or list(range(12))
 for g in G:for_type(g)
