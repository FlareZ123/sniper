"""Uniform R6 pure opposite-half-scalar boundary, excluding common mass >=2."""
import itertools as I
from math import prod
import numpy as np
from mass_p1_three_exceptions_agent44 import dot,profiles
from mass_p1_pure_good_cross44 import cert_Q,cert_mod,chunks,comps

E=(4,5,6,8);Q=(7,9);G=dict(profiles(E))[Q]
MODE={}
for w,g in enumerate(G):
 u=tuple(dot(w,t)for t in E);MODE[u]=min(g,MODE.get(u,100))
def cols(d):return [(u,e)for u,g in MODE.items()if g<=3 for s in range(4-g)for e in comps(s,d)]
def row(cs,z,par):return [(-1)**sum(a*b for a,b in zip(u,par))*prod(a**b for a,b in zip(z,e))for u,e in cs]

def central(big,small=None):
 cs=cols(4);A=[];B=[]
 for c,d in I.product(range(4),repeat=2):
  delta=d-c;ks=(1-(delta//2)%2,) if delta%2==0 else (0,1)
  for kpar,y in I.product(ks,range(2) if small is None else range(small+1)):
   ypar=y%2
   par=((kpar-ypar)%2,c%2,d%2,ypar)if big==4 else (ypar,c%2,d%2,(kpar-ypar)%2)
   for i,j in set(e[:2]for u,e in cs) if small is None else [(i,0)for i in range(4)]:
    A.append([(-1)**sum(a*b for a,b in zip(u,par))*c**e[2]*d**e[3]*(1 if small is None else y**e[1]) if (e[:2]==(i,j)if small is None else e[0]==i)else 0 for u,e in cs]);B.append(0)
 for c,d in I.product(range(4),repeat=2):
  delta=d-c
  if delta<0 or delta%2:continue
  k=delta//2
  for x,x2,y in comps(k,3):
   par=((k-y)%2,c%2,d%2,y%2)if big==4 else (y%2,c%2,d%2,(k-y)%2)
   A.append(row(cs,(x,y,c,d),par));B.append(int(c==d==0))
 ans=cert_Q(A,B)
 assert ans is not None
 rhs,c=ans
 assert abs(rhs)==2
 print('UNIFORM',big,small,len(A),len(cs),rhs,len(c),flush=True)

def finite(p,a,b):
 common=[(n,t)for m,t in zip((a,b),(4,8))for n in chunks(2*m+1,p)]
 ns=tuple(n for n,t in common)+(3,3);ts=tuple(t for n,t in common)+(5,6);sc=np.array([2]*len(common)+[1,-1])
 X=np.array([x for x in I.product(*(range(n+1)for n in ns))if sum(v*s for v,s in zip(x,sc))%p==0],dtype=np.int64)
 Y=np.zeros(len(X),dtype=np.int64);Y[0]=1;Y[-1]=-1
 assert tuple(X[0])==(0,)*len(ns) and tuple(X[-1])==ns
 Z=np.delete(X,len(common)-1,axis=1);cs=cols(Z.shape[1])
 pc={e:np.prod(np.power(Z,np.array(e),dtype=np.int64)%p,axis=1)%p for u,e in cs}
 sg={u:1-2*(X@np.array([u[E.index(t)]for t in ts])%2)for u,e in cs}
 A=np.column_stack([sg[u]*pc[e]for u,e in cs]);ans=cert_mod(A,Y,p)
 assert ans is not None,(p,a,b)
 print('FINITE',p,a,b,A.shape,ans,flush=True)

if __name__=='__main__':
 central(4);central(8);central(4,5)
 n=0
 for p in (11,13,17,19,23):
  for a in range(3,p-2):
   finite(p,a,p-1-a);n+=1
 assert n==58
 print('PASS: all opposite-half-scalar families with both common masses >=2',flush=True)
