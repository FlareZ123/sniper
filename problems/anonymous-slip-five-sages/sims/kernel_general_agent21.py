"""Independent integer rank check for n=5..7, using modular pivoting.
The manuscript proves rank over every field analytically, not just these primes.
"""
import itertools as I, numpy as np
for n in (5,6,7):
 p=list(I.permutations(range(n),2)); t=list(I.permutations(range(n),3)); d={a:i for i,a in enumerate(p)}; e={a:i+2*len(p) for i,a in enumerate(t)}; rows=list(I.permutations(range(n))); M=np.zeros((len(rows),2*len(p)+len(t)),dtype=np.int64)
 for i,r in enumerate(rows):
  M[i,d[r[:2]]]=M[i,len(p)+d[r[-2:]]]=1
  for j in range(n-2):M[i,e[r[j:j+3]]]=1
 for q in (2,3,5,7,101):
  A=M.copy();rank=0
  for j in range(A.shape[1]):
   z=np.flatnonzero(A[rank:,j]);
   if len(z)==0:continue
   r=rank+z[0];A[[rank,r]]=A[[r,rank]];A[rank]=(A[rank]*pow(int(A[rank,j]),-1,q))%q
   v=A[rank+1:,j].copy();ix=np.flatnonzero(v);A[rank+1+ix]=(A[rank+1+ix]-v[ix,None]*A[rank])%q;rank+=1
  assert rank==n*n*(n-2),(n,q,rank);print(n,q,rank,flush=True)
