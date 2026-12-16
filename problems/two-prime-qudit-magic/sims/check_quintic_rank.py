#!/usr/bin/env python3
"""Exact modular rank checks of quintic vanishing spaces; requires numpy."""
import itertools
import numpy as np
from check_sos_rank import P,W,V,idx,weight,transform,start,startbar,add
D=9
S=np.array([[idx[add(x,t)] for x in V] for t in V])
powers=np.array([pow(W,i,P) for i in range(3)])
def basis(a,b,freq=None):
 ha=list(itertools.combinations_with_replacement(range(D),a))
 hb=list(itertools.combinations_with_replacement(range(D),b))
 w={}
 for m in hb:w.setdefault(weight(m),[]).append(m)
 M=[(x,y) for x in ha for y in w.get(weight(x),[])]
 if freq is None:
  return np.array([x for x,y in M],dtype=int).reshape(-1,a),np.array([y for x,y in M],dtype=int).reshape(len(M),b),None
 seen=set();reps=[];coeff=[]
 for x,y in M:
  if (x,y) in seen:continue
  orbit=[(tuple(sorted(S[t,j] for j in x)),tuple(sorted(S[t,j] for j in y))) for t in range(D)]
  seen.update(orbit)
  C={}
  for j,m in enumerate(orbit):C[m]=(C.get(m,0)+powers[(V[j][0]*freq[0]+V[j][1]*freq[1])%3])%P
  if any(C.values()):
   reps.append((x,y));coeff.append([powers[(u*freq[0]+v*freq[1])%3] for u,v in V])
 return np.array([x for x,y in reps],dtype=int).reshape(-1,a),np.array([y for x,y in reps],dtype=int).reshape(len(reps),b),np.array(coeff,dtype=int)
def evaluate(A,B,ha,hb,C):
 if C is None:
  return (np.prod(A[ha],axis=-1,dtype=np.int64)%P)*(np.prod(B[hb],axis=-1,dtype=np.int64)%P)%P
 z=np.zeros(len(ha),dtype=np.int64)
 for t in range(D):
  z+=C[:,t]*(np.prod(A[S[t,ha]],axis=-1,dtype=np.int64)%P)*(np.prod(B[S[t,hb]],axis=-1,dtype=np.int64)%P)
 return z%P
def rank_mod(A):
 A=np.asarray(A,dtype=np.int64)%P;m,n=A.shape;k=0
 iv=np.array([0]+[pow(i,-1,P) for i in range(1,P)])
 for j in range(n):
  nz=np.flatnonzero(A[k:,j])
  if not len(nz):continue
  i=k+nz[0];A[[k,i],j:]=A[[i,k],j:];A[k,j:]=(A[k,j:]*iv[A[k,j]])%P
  if k+1<m:A[k+1:,j:]=(A[k+1:,j:]-A[k+1:,j:j+1]*A[k:k+1,j:])%P
  k+=1
  if k==m:break
 return k
if __name__=='__main__':
 spec=[(5,0,None,143,143),(4,1,(0,0),55,55),(4,1,(1,0),55,55),(3,2,None,825,824)]
 data=[]
 for i in range(1200):
  a,b=transform(start,startbar);data.append((np.array(a,dtype=np.int64),np.array(b,dtype=np.int64)))
 for a,b,f,n,r in spec:
  H=basis(a,b,f);assert len(H[0])==n
  rank=rank_mod(np.array([evaluate(x,y,*H) for x,y in data]))
  print(a,b,f,'dimension',n,'rank',rank,flush=True)
  assert rank==r
 print('PASS')
