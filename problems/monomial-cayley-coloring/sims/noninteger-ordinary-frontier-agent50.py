"""Independent ordinary cutoff 79: LP only proposes, exact cuts certify.
Python 3 + scipy/numpy (generator), generated file and exact replay.
Run with OPENBLAS_NUM_THREADS=1 python3 thisfile.py [output-cut-file].
"""
import sys,time,math,hashlib
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
F=(2,2,1,-1,-2,-1,-1,-1,-2,-1,1,2,2)
S=(-5,-3,-1,1,3,5)
EXPECTED=[6,24,58,148,342,654,960,1278,1660,2156,2672,3246,3872,4408,4842,5246,5646,6022,6330,6558,6772,6698,6546,6340,6110,5786,5464,4978,4488,4054,3650,3306,3010,2712,2468,2250,2054,1882,1710,1556,1430,1332,1248,1150,1068,968,868,790,704,612,526,462,402,340,282,226,178,136,106,82,58,44,32,24,16,8,4,0]
def norm(v):
 c=[0]*(len(v)+12)
 for i,a in enumerate(v):
  for j,b in enumerate(F):c[i+j]+=a*b
 return sum(map(abs,c))
def canonical(v):
 r=v[::-1]; neg=tuple(-a for a in v)
 return min(v,r,neg,neg[::-1])
def solve(n,old,cuts):
 N=n+12; A=np.zeros((n,N+1))
 for i in range(n):A[i,i:i+13]=F
 B=np.zeros((2*N,N+1));B[:N,:N]=np.eye(N);B[N:,:N]=-np.eye(N);B[:,-1]=-1
 cost=np.zeros(N+1);cost[-1]=1
 cand={canonical(w+(s,)) for w in old for s in S if (w+(s,))[1:] in old}
 C=[];rhs=[];new=set()
 for w in sorted(cand):
  if C and np.any(3*np.abs(np.asarray(C,dtype=np.int64)@np.asarray(w,dtype=np.int64))>np.asarray(rhs,dtype=np.int64)):continue
  res=linprog(cost,A_ub=B,b_ub=np.zeros(2*N),A_eq=A,b_eq=w,bounds=[(None,None)]*N+[(0,None)],method='highs')
  # If numerical solver fails, retain; never delete from numerical claims.
  if res.success and res.fun>1/3+1e-10:
   v=res.eqlin.marginals
   for scale in [100,10000,1000000,100000000]:
    z=tuple(round(float(x)*scale) for x in v);g=math.gcd(*z)
    if g:z=tuple(x//g for x in z)
    k=norm(z)
    if 3*abs(sum(a*b for a,b in zip(w,z)))>k:
     assert sum(map(abs,z))*19<2**62
     C.extend([z,z[::-1]]);rhs.extend([k,k]);cuts.append(z)
     break
   else:
    new.update([w,w[::-1],tuple(-x for x in w),tuple(-x for x in w[::-1])])
  else:new.update([w,w[::-1],tuple(-x for x in w),tuple(-x for x in w[::-1])])
 print(n,len(new),flush=True)
 return new
def replay(path):
 from collections import defaultdict
 C=defaultdict(list)
 for l in Path(path).read_text().splitlines():
  n,*v=map(int,l.split()); assert len(v)==n and 0<n<=68 and any(v)
  b=norm(v);assert b==norm(v[::-1]);assert sum(map(abs,v))*19<2**62
  C[n].extend([(v,b),(v[::-1],b)])
 old={()}
 counts=[]
 for n in range(1,69):
  cand=[w+(s,) for w in old for s in S if (w+(s,))[1:] in old]
  if C[n] and cand:
   # Each dot <= 5||v||1, and scaling by 3 stays below the signed 64-bit bound.
   A=np.asarray(cand,dtype=np.int64);B=np.asarray([v for v,b in C[n]],dtype=np.int64);rhs=np.asarray([b for v,b in C[n]],dtype=np.int64)
   ok=np.all(3*np.abs(A@B.T)<=rhs,axis=1);old={v for v,k in zip(cand,ok) if k}
  else:old=set(cand)
  counts.append(len(old))
 print('Exact replay',counts)
 assert not old
def witness():
 D=1343166633984
 x=[-140003316824,-171621241080,-416556786960,-197952767248,-13609743968,-369549294560,-92841673280,255406762944,-183824463232,367120681088,-241643442432,-125477619968]
 s=[-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,-1,-1,-1,1,1,-1,-1,-1,1,1,-1,-1,-1,1,1,1,1,-1,-1,-1,1,1,-1,-1,-1,1,1,1,1,1,1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,-1,-1,-1,1,1,-1,-1,-1,1,1,1,1]
 for i,v in enumerate(s):
  z=D*v-sum(a*b for a,b in zip(F[:12],x[i:i+12]));assert z%2==0;x.append(z//2)
 assert len(x)==79 and all(3*abs(t)<=D for t in x)
 assert all(sum(a*b for a,b in zip(F,x[i:i+13]))==D*v for i,v in enumerate(s))
 print('Exact witness N=78')
if __name__=='__main__':
 path=Path(sys.argv[1] if len(sys.argv)>1 else '/tmp/agent50-ordinary-cuts.txt')
 old={()};cuts=[];counts=[]
 for n in range(1,69):
  old=solve(n,old,cuts);counts.append(len(old))
 path.write_text(''.join(str(len(v))+' '+' '.join(map(str,v))+'\n' for v in cuts))
 print('cut rows',len(cuts),'sha256',hashlib.sha256(path.read_bytes()).hexdigest())
 print('reference counts identical',counts==EXPECTED)
 replay(path);witness()
 print('PASS: sharp cutoff N=79')
