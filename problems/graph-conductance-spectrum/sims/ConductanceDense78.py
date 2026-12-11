"""Exact degree-class cut refinement. Numerical LP merely proposes integer duals.
Compile ConductanceDense78Cut.cpp into ConductanceDense78Cut.so beside this file.
"""
from collections import Counter
from fractions import Fraction
from itertools import product,combinations_with_replacement
from math import comb,lcm
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
import sys,time
from ConductanceDense78Gate import gate
import ctypes as C
lib=C.CDLL(str(Path(__file__).resolve().with_name('ConductanceDense78Cut.so')))
lib.check.argtypes=[C.c_int,C.c_int,C.c_int,C.POINTER(C.c_int),C.POINTER(C.c_int),C.POINTER(C.c_int),C.POINTER(C.c_int),C.POINTER(C.c_int),C.POINTER(C.c_int)]
lib.check.restype=C.c_int

def graphical(ds):
 ss=sorted(ds,reverse=True);s=sum(ss)
 if s%2 or min(ss,default=0)<0:return False
 return all(sum(ss[:k])<=k*(k-1)+sum(min(k,d) for d in ss[k:]) for k in range(1,len(ss)+1))
def profiles(n,L):
 allowed={M for M in range(L,L*n//2+1) if any(gate(n,L,q,d,M) for q in range(n//2+1) for d in (range(L+1) if n%2==0 else [0]))}
 for ds in combinations_with_replacement(range(L+1),n-1):
  ds=ds+(L,);s=sum(ds)
  if s%2 or s//2 not in allowed or not graphical(ds):continue
  yield ds

def initial(ds):return (),(),tuple((d,d,c,0) for d,c in sorted(Counter(ds).items()))
def split(state):
 D,A,groups=state;r=len(D);j=max(range(len(groups)),key=lambda i:(groups[i][1],-groups[i][2],groups[i][0]));d,need,c,mask=groups[j];groups=list(groups);groups[j]=(d,need,c-1,mask);groups=[g for g in groups if g[2]]
 capacity=[0]*(len(groups)+1)
 for i in range(len(groups)-1,-1,-1):capacity[i]=capacity[i+1]+(groups[i][2] if groups[i][1]>0 else 0)
 def choices(i,left,gr):
  if i==len(groups):
   if left==0 and graphical([rr for _,rr,cc,_ in gr for z in range(cc)]):yield D+(d,),A+(mask,),tuple(sorted(gr))
   return
  dd,rr,cc,mm=groups[i];maxa=min(cc,left) if rr else 0;mina=max(0,left-capacity[i+1])
  for a in range(mina,maxa+1):
   if cc-a:gr.append((dd,rr,cc-a,mm))
   if a:gr.append((dd,rr-1,a,mm|(1<<r)))
   yield from choices(i+1,left-a,gr)
   if a:gr.pop()
   if cc-a:gr.pop()
 yield from choices(0,need,[])
def fastcheck(state):
 D,A,G=state;r=len(D);n=r+sum(g[2] for g in G);q=len(G)
 def ints(vals):return (C.c_int*len(vals))(*vals)
 ds,rr,cc,mm=map(ints,zip(*G))
 return lib.check(n,r,q,ints(D),ints(A),ds,rr,cc,mm)
def matrices(state):
 D,A,G=state;r=len(D);n=r+sum(g[2] for g in G);m=n*(n-1)//2-(sum(D)+sum(d*c for d,_,c,_ in G))//2
 degs=[g[0] for g in G];rem=[g[1] for g in G];counts=[g[2] for g in G];q=len(G)
 pairs=[(i,j) for i in range(q) for j in range(i,q) if (i!=j or counts[i]>=2) and min(rem[i],rem[j])>0]
 caps=[min(counts[i]*counts[j] if i!=j else comb(counts[i],2),counts[i]*rem[i]//(2 if i==j else 1),counts[j]*rem[j]//(2 if i==j else 1)) for i,j in pairs]
 degsum=[a*b for a,b in zip(rem,counts)]
 de=lcm(1,*(counts[i]*counts[j] if i!=j else counts[i]*(counts[i]-1) for i,j in pairs),*counts)
 factors=[de//(counts[i]*counts[j] if i!=j else counts[i]*(counts[i]-1)) for i,j in pairs]
 roots=[(s.bit_count(),sum(n-1-D[i] for i in range(r) if s>>i&1),sum((A[i]&s).bit_count() for i in range(r) if s>>i&1),tuple((g[3]&s).bit_count() for g in G)) for s in range(1<<r)]
 rows=[];bs=[]
 for t in product(*(range(a+1) for a in counts)):
  size=sum(t);vol=sum(x*(n-1-d) for x,d in zip(t,degs));b=0
  for z,v,e,nb in roots:
   vv=v+vol
   if 0<vv<=m:b=max(b,comb(size+z,2)-(2*vv-1)//9-e-sum(x*y for x,y in zip(t,nb)))
  if b<=0:continue
  coef=[(t[i]*t[j] if i!=j else t[i]*(t[i]-1))*f for (i,j),f in zip(pairs,factors)]
  rows.append(coef);bs.append(b)
 return pairs,caps,degsum,de,rows,bs

def check(state):
 c=fastcheck(state)
 if c:return 'easy'+str(c)
 pairs,caps,degsum,de,rows,bs=matrices(state)
 if not rows:return 'survive'
 if not pairs:return 'survive'
 eq=np.array([[int(i==k)+int(j==k) for i,j in pairs] for k in range(len(degsum))],dtype=float);ar=np.array(rows,dtype=float)/de
 res=linprog(np.r_[np.zeros(len(pairs)),-1],A_ub=np.c_[-ar,np.ones(len(rows))],b_ub=-np.array(bs),A_eq=np.c_[eq,np.zeros(len(degsum))],b_eq=degsum,bounds=[(0,c) for c in caps]+[(None,None)],method='highs')
 if res.status!=0:return 'error'
 if res.x[-1]>=-1e-8:return 'survive'
 for scale in [10**6,10**9,10**12]:
  lam=[max(0,round(-x*scale)) for x in res.ineqlin.marginals];y=[round(-x*scale) for x in res.eqlin.marginals];W=[0]*len(pairs);lower=0
  for l,coef,b in zip(lam,rows,bs):
   if l:lower+=l*b*de;W=[w+l*c for w,c in zip(W,coef)]
  upper=de*sum(d*v for d,v in zip(degsum,y))+sum(max(0,w-de*(y[i]+y[j]))*cap for w,(i,j),cap in zip(W,pairs,caps))
  if lower>upper:return 'certified'
 return 'uncertified'

def score(state):
 D,A,G=state;assert not G;n=len(D);m=n*(n-1)//2-sum(D)//2;best=Fraction(1)
 for s in range(1,1<<(n-1)):
  v=sum(n-1-D[i] for i in range(n) if s>>i&1);e=comb(s.bit_count(),2)-sum((A[i]&s).bit_count() for i in range(n) if s>>i&1);den=min(v,2*m-v)
  if den==0:return Fraction(0)
  best=min(best,Fraction(v-2*e,den))
  if best<=Fraction(5,9):return best
 return best

def search(ds):
 count=Counter();high=set()
 def go(st):
  D,A,G=st;count['nodes']+=1
  if not G:
   h=score(st);count['leaf']+=1
   if h>Fraction(5,9):high.add((h,A));count['high']+=1
   return
  ans=check(st);count[ans]+=1
  if ans.startswith('easy') or ans=='certified':return
  for ch in split(st):go(ch)
 go(initial(ds));return count,high

def run(n,L,begin=0,end=10**9):
 count=Counter();vals=set();ph=0;t0=time.time();tot=0
 for i,ds in enumerate(profiles(n,L)):
  if i<begin:continue
  if i>=end:break
  c,h=search(ds);count.update(c);tot+=1
  if h:ph+=1;vals.update(v for v,a in h);print('HIGH',i,ds,sorted(h),flush=True)
  if tot%1000==0:print('progress',i,dict(count),time.time()-t0,file=sys.stderr,flush=True)
 print('FINAL',n,L,begin,end,tot,dict(count),'profiles_high',ph,'ratios',sorted(vals),'seconds',time.time()-t0,flush=True)
if __name__=='__main__':run(int(sys.argv[2]),int(sys.argv[1]),*map(int,sys.argv[3:]))
