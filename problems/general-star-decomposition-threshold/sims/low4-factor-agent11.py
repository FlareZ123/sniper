"""Exploratory random factor tests; a witness checker, not a proof of universal feasibility.
Run with OPENBLAS_NUM_THREADS=1 python low4-factor-agent11.py 4 20.
Requires numpy and scipy (milp). Every reported feasible solution is checked exactly.
"""
import numpy as np
import scipy.sparse as sp
from scipy.optimize import milp,Bounds,LinearConstraint
from collections import Counter
import random,sys
AL={1:[0,1],2:[0,1],3:[0,1],4:[1,2],5:[2],6:[0,3]}
def solve(rows):
 L=len(rows);R=max(max(row) for row in rows)+1
 edges=[(i,j) for i,row in enumerate(rows) for j in row]; E=len(edges)
 vdeg=Counter(j for i,j in edges); assert all(1<=v<=6 for v in vdeg.values())
 vals=[[0,3,4] for i in range(L)]+[AL[vdeg[j]] for j in range(R)]
 num=E+sum(map(len,vals)); A=sp.lil_matrix((2*(L+R),num),dtype=float)
 b=np.zeros(2*(L+R)); b[1::2]=1
 for k,(i,j) in enumerate(edges):A[2*i,k]=1;A[2*(L+j),k]=1
 k=E
 for i,vs in enumerate(vals):
  for v in vs:A[2*i,k]=-v;A[2*i+1,k]=1;k+=1
 res=milp(np.zeros(num),integrality=np.ones(num),bounds=Bounds(0,1),constraints=LinearConstraint(A.tocsr(),b,b),options={'time_limit':3})
 return res.status,res.x[:E] if res.x is not None else None
def random_rows(L,R,seed):
 rng=random.Random(seed)
 for rep in range(50):
  a=[1]*R
  for _ in range(4*L-R):
   j=rng.choice([j for j in range(R) if a[j]<6]);a[j]+=1
  slots=[j for j,x in enumerate(a) for _ in range(x)]
  for rep2 in range(50):
   rng.shuffle(slots); rows=[sorted(slots[4*i:4*i+4]) for i in range(L)]
   if all(len(set(row))==4 for row in rows):return rows
 return None
if __name__=='__main__':
 L0,L1=map(int,sys.argv[1:]);n=0
 for L in range(L0,L1):
  for R in range(max(4,(4*L+5)//6),min(4*L,2*L)+1):
   for seed in range(8):
    rows=random_rows(L,R,seed)
    if rows is None:continue
    st,x=solve(rows); n+=1
    if st!=0:print('NOT VERIFIED',st,L,R,seed,rows,flush=True);raise SystemExit
    a=[int(round(v)) for v in x]; assert all(v in (0,1) for v in a)
    i=0; cnt=Counter()
    for row in rows:
     assert sum(a[i:i+4]) in (0,3,4)
     for j,v in zip(row,a[i:i+4]): cnt[j]+=v
     i+=4
    deg=Counter(j for row in rows for j in row)
    assert all(cnt[j] in AL[d] for j,d in deg.items())
   print('pass',L,R,'tests',n,flush=True)
