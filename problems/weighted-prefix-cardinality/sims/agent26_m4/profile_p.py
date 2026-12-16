"""Exact profile occupancy screen using D* capacities, integer dual checks.
Numerical LP proposes nonnegative multipliers only; no numerical verdict used.
"""
import argparse, math, time, collections, json
import numpy as np
from scipy.optimize import linprog
from functools import lru_cache

J=3; S=4; H=6; A=5*H
T=[(a,b) for b in range(2,S+1) for a in range(1,6) if a<J or a+b<=J+S]
D=10**12

def info(w):
 b=w.bit_count()-1
 return (w.bit_length()-1-b,b)
def g(j,s):
 if s<0:return 0
 if j==0:return 3**s
 return sum(math.comb(v+j-1,j-1)*3**(s-v) for v in range(s+1))
def score(a,b):
 return g(J-a,S-b) if a<J else 2**(a-J)*g(0,S-b-a+J)
SCORE=[score(*t) for t in T]

def coeff_base(n):
 # P[k,a] = [x^a]F1(x)^k; integer arrays (small H)
 p=np.zeros((H+1,A+1),dtype=np.int64);p[0,0]=1
 for k in range(1,H+1):
  for a,v in enumerate(n):
   if v:p[k,a:]+=v*p[k-1,:A+1-a]
 return p

@lru_cache(maxsize=1024)
def pure_delta(n,t,h):
 # number of literal factor lists using one candidate type only,
 # newly appearing at multiplicity h (relative to h-1).
 a,b=t;P=coeff_base(n);out=np.zeros_like(P)
 for r in range(1,H//b+1):
  dx=h**r-(h-1)**r
  for k in range(H-b*r+1):
   if a*r<=A:
    out[k+b*r,a*r:]+=math.comb(k+r,r)*dx*P[k,:A+1-a*r]
 return out

def rows_root(n,caps,counts,pressure):
 P=coeff_base(n);rhs=caps-P
 assert np.min(rhs)>=0
 units=[(i,h) for i,m in enumerate(counts) for h in range(1,m+1)]
 cs=np.array([SCORE[i] for i,h in units],dtype=np.int64)
 if not len(units):return [],[],cs,units
 Q=np.array([pure_delta(n,T[i],h).ravel() for i,h in units]).T
 b=rhs.ravel();idx=np.flatnonzero(Q.sum(axis=1)>b)
 # each finite capacity row is exact integer; redundant rows dropped.
 M=Q[idx];B=b[idx]
 # Bernoulli Kraft at rational biases, rounded down to integer necessary rows.
 mass=[];budget=[]; scale=10**7
 for p in range(2,19):
  den=20; N=J+S; total=den**N
  w=lambda a,b:p**a*(den-p)**b*den**(N-a-b)
  fixed=sum(n[a]*w(a,1) for a in range(1,6))
  assert fixed<=total
  row=[scale*w(*T[i])//total for i,h in units]; bb=scale*(total-fixed)//total
  if sum(row)>bb:mass.append(row);budget.append(bb)
 # include unconditional maximum run bound. x=p/den, y reciprocal sum x^k for k<=10.
 # Any accepted concatenation has initial/final runs <=5 and internal <=10;
 # sum of weighted accepted words with exactly t b's <=const*(sum x^k)^t.
 for p in [5,8,10,12,13,14,15,16,17]:
  den=20; sn=sum(p**k*den**(10-k) for k in range(11)); yd=den**10
  # x^a y^b = p^a yd^b / (den^a sn^b)
  # floor weights with individually chosen denominators, and compute fixed budget using exact fractions.
  from fractions import Fraction as F
  x=F(p,den); y=F(yd,sn); fixed=sum(n[a]*x**a*y for a in range(1,6));assert fixed<=1
  row=[int(scale*x**T[i][0]*y**T[i][1]) for i,h in units];bb=int(scale*(1-fixed))
  if sum(row)>bb:mass.append(row);budget.append(bb)
 for (p,den),yn in zip([(2,5),(1,2),(11,20),(3,5),(5,8),(2,3),(7,10),(3,4),(4,5)],pressure):
  from fractions import Fraction as F
  x=F(p,den); y=F(yn,10**9); fixed=sum(n[a]*x**a*y for a in range(1,6));assert fixed<=1
  row=[int(scale*x**T[i][0]*y**T[i][1]) for i,h in units];bb=int(scale*(1-fixed))
  if sum(row)>bb:mass.append(row);budget.append(bb)
 if mass:M=np.concatenate((M,np.asarray(mass,dtype=np.int64)),axis=0);B=np.concatenate((B,np.asarray(budget,dtype=np.int64)))
 return M,B,cs,units

def exact_dual(M,B,cs,target):
 if int(cs.sum())<target:return True,0,[]
 if not len(B):return False,int(cs.sum())*D,[]
 # use raw row normalization; proposed multipliers are checked against integer rows.
 norm=np.maximum(1,np.maximum(M.max(axis=1),B));res=linprog(-cs.astype(float),A_ub=M/norm[:,None],b_ub=B/norm,bounds=(0,1),method='highs')
 if not res.success:return False,None,[]
 lam=[max(0,int(round(-v*D/n))) for v,n in zip(res.ineqlin.marginals,norm)]
 pos=[i for i,v in enumerate(lam) if v]
 # Python ints avoid overflow from scaled products.
 red=[D*int(c)-sum(lam[i]*int(M[i,k]) for i in pos) for k,c in enumerate(cs)]
 upper=sum(lam[i]*int(B[i]) for i in pos)+sum(max(0,r) for r in red)
 return upper<D*target,upper,[ (i,lam[i]) for i in pos ]

def main():
 p=argparse.ArgumentParser();p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int,default=4976);p.add_argument('--output',default='profile4.json');a=p.parse_args()
 lines=open('m0s4.txt').readlines();capslines=open('cap4p.txt').readlines();assert len(lines)==len(capslines)==4976
 closed=collections.Counter();out=[];t0=time.monotonic()
 for k in range(a.start,a.end):
  vals=list(map(int,lines[k].split()));cut=vals.index(0);base=vals[:cut];n=[0]*6
  for w in base:
   aa,b=info(w);assert b==1;n[aa]+=1
  c=list(map(int,capslines[k].split()));assert c[0]==k and c[1+len(T)]==0
  counts=c[1:1+len(T)];pressure=c[2+len(T):11+len(T)];assert c[11+len(T)]==0;caps=np.array(c[12+len(T):],dtype=np.int64).reshape(H+1,A+1)
  target=g(J,S)-sum(score(*info(w)) for w in base)
  M,B,cs,units=rows_root(tuple(n),caps,counts,pressure)
  ok,u,l=exact_dual(M,B,cs,target)
  closed['closed' if ok else 'open']+=1
  out.append([k,ok,target,u,l])
  if k%100==0:print(k,dict(closed),'sec',round(time.monotonic()-t0,1),flush=True)
 with open(a.output,'w') as f:json.dump(out,f)
 print('FINAL',dict(closed),time.monotonic()-t0)
if __name__=='__main__':main()
