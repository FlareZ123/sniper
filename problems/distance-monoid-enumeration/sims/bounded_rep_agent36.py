import sys,time
import numpy as np
from scipy.optimize import linprog,milp,Bounds,LinearConstraint
from formal_integrality_census_agent36 import unpack,integral
from itertools import combinations_with_replacement

def system(a):
 n=len(a)-1;rows={};I=np.eye(n,dtype=int);E=np.vstack([np.zeros((1,n),dtype=int),I]);
 for i in range(1,n+1):rows[tuple(E[i]-E[i-1])]=1
 for i,j in combinations_with_replacement(range(1,n+1),2):
  r=a[i][j];s=E[i]+E[j];v=tuple(s-E[r]);rows[v]=max(0,rows.get(v,0))
  if r<n:rows[tuple(E[r+1]-s)]=1
 A=np.array(list(rows),dtype=int);b=np.array(list(rows.values()),dtype=int)
 return A,b

def valid(A,b,x,n):
 return all(int(x[k])>=2**(k+1)-1 for k in range(n)) and x[-1]==2**n-1 and np.all(A@x>=b)

def bounded(a):
 n=len(a)-1;M=2**n-1;A,b=system(a)
 lo=np.array([2**(k+1)-1 for k in range(n)]);hi=np.array([M-(n-1-k) for k in range(n)])
 z=linprog(np.zeros(n),A_ub=-A,b_ub=-b,bounds=list(zip(lo,hi)),method='highs')
 if z.status==2:return None,'lp'
 assert z.success
 for x in (np.rint(z.x).astype(int),np.floor(z.x+1e-8).astype(int),np.ceil(z.x-1e-8).astype(int)):
  if valid(A,b,x,n):return x,'lp'
 z=milp(np.zeros(n),integrality=np.ones(n),bounds=Bounds(lo,hi),constraints=LinearConstraint(A,b,np.inf))
 if z.status==2:
  z=milp(np.zeros(n),integrality=np.ones(n),bounds=Bounds(lo,hi),constraints=LinearConstraint(A,b,np.inf),options={'presolve':False})
  if z.status==2:return None,'milp'
 assert z.success,(z.status,z.message)
 x=np.rint(z.x).astype(int);assert valid(A,b,x,n),(A,b,x)
 return x,'milp'

def run(n,path,start=0,stop=10**9):
 from collections import Counter
 counts=Counter();t0=time.time()
 for ix,line in enumerate(open(path),1):
  if ix<=start:continue
  if ix>stop:break
  line=line.strip();a=unpack(line,n);x,s=bounded(a)
  if x is None:
   w,c=integral(a)
   if w is not None:
    print('UNRESOLVED',ix,line,w,s,flush=True);return
   counts['nonintegral']+=1
  else:counts[s]+=1
  if ix%1000==0:print(ix,dict(counts),round(time.time()-t0,2),flush=True)
 print('FINAL',n,start,stop,dict(counts),'seconds',round(time.time()-t0,2),flush=True)
if __name__=='__main__':run(int(sys.argv[1]),sys.argv[2],*map(int,sys.argv[3:]))
