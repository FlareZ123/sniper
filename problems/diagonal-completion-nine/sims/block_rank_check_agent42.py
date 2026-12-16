"""Exact finite-field tangent-span witness for equal missing square blocks.
A full span of U_i^T X_i V_i (normal map) certifies generic complex rank.
The analytic theorem, not this finite experiment, covers all sizes.
"""
from math import isqrt
from random import Random
import numpy as np
P=1009
rng=Random(420131)
def rank_mod(rows,p=P):
    a=np.asarray(rows,dtype=np.int64)%p
    m,n=a.shape; r=0
    for j in range(n):
        q=np.flatnonzero(a[r:,j]);
        if not len(q): continue
        i=r+int(q[0]); a[[i,r]]=a[[r,i]]
        a[r]=(a[r]*pow(int(a[r,j]),-1,p))%p
        if r+1<m:a[r+1:]=(a[r+1:]-a[r+1:,j:j+1]*a[r:r+1])%p
        r+=1
        if r==m:return r
    return r
def tangent_rank(m,k,r):
    u=np.array([[rng.randrange(P) for _ in range(r)] for _ in range(m*k)])
    v=np.array([[rng.randrange(P) for _ in range(r)] for _ in range(m*k)])
    if rank_mod(u)!=r or rank_mod(v)!=r:return -1
    rows=[np.outer(u[i*k+a],v[i*k+b]).ravel() for i in range(m) for a in range(k) for b in range(k)]
    return rank_mod(rows)
if __name__=='__main__':
    checks=0
    for m in range(3,13):
      for k in range(1,7):
        r=(3*k)//2 if m==3 else isqrt(m*k*k)
        z=max(tangent_rank(m,k,r) for _ in range(3))
        assert z==r*r,(m,k,r,z)
        checks+=1
        print(m,k,r,z,flush=True)
    print('PASS',checks,'exact modular tangent-span witnesses')
