"""Exact rational dual verification, not a floating-point LP proof.
Run Python 3 with scipy: python a4_degree_certificate_agent78.py 21 63.
Optionally append a JSONL filename to save the exact sparse multipliers;
pass --verify FILE to replay every required case without scipy.
"""
from fractions import Fraction as F
from math import comb
import json, sys
C2=lambda x:x*(x-1)//2

def B(n):
 a,b,c=[(n+i)//3 for i in range(3)]
 return n*(a-1)*(b-1)*(c-1)//2

def ceil(x):return -(-x.numerator//x.denominator)

def bounds(n,e):
 dm=max(d for d in range(2,n) if (n-d)*d+d*d//4>=e)
 am=max(a for a in range((n+2)//3,n) if a*(n-a)+(n-a)**2//4>=e)
 return dm,am

def scalar(n,e,dm,am):
 lam=F(dm-1,dm*dm//4); mu=F(1,am)
 return max(e*((1-mu)*F(n-3,3)*k-(1+lam-2*mu)*C2(k)) for k in range(am+1))

def model(n,e,alpha,dm):
 ds=list(range(2,dm+1));m=len(ds);ks=list(range(alpha+1));N=4*m+len(ks)
 x=lambda d:d-2;y=lambda d:m+d-2;z=lambda d:2*m+d-2;w=lambda d:3*m+d-2;c=lambda j:4*m+j
 eq=[];beq=[];ub=[];bub=[]
 def EQ(row,b):eq.append(row);beq.append(b)
 def UB(row,b):ub.append(row);bub.append(b)
 EQ({x(d):1 for d in ds},n)
 EQ({x(d):d for d in ds},2*e)
 EQ({c(j):1 for j in ks},e)
 EQ({**{y(d):1 for d in ds},**{c(j):-j for j in ks}},0)
 EQ({**{z(d):1 for d in ds},**{c(j):-2*C2(j) for j in ks}},0)
 EQ({**{w(d):1 for d in ds},**{c(j):-2*j*j for j in ks}},0)
 for d in ds:
  UB({y(d):1,x(d):-min(d*d//4,d*alpha//2)},0)
  UB({z(d):1,y(d):-min(n-1-d,alpha-1)},0)
  UB({z(d):-1,x(d):n-1-d},0)
  UB({w(d):1,y(d):-d},0)
  UB({w(d):1,y(d):-(n-1),z(d):1},0)
  for h in range(min(alpha,d-1)+1):
   UB({w(d):-1,y(d):2*(2*h+1),x(d):-d*h*(h+1)},0)
 UB({**{x(d):d*d for d in ds},**{y(d):-1 for d in ds}},n*e)
 UB({y(d):3*d-2*n for d in ds},0)
 UB({y(d):1 for d in ds},3*((n//3)*((n+1)//3)*((n+2)//3)))
 UB({x(d):-1 for d in ds if d<=n-alpha-1},-alpha)
 UB({x(d):-1 for d in ds if 5*d<=3*n},-1)
 for h in range(1,alpha+1):
  UB({**{c(j):2 for j in ks if j>=h},**{x(d):-d for d in ds if d>=h+1}},0)
  UB({**{c(j):j for j in ks if j>=h},**{y(d):-1 for d in ds if d>=h+1}},0)
 mu=F(1,alpha);obj=[F(0)]*N;U=[0]*N
 for j in ks:
  obj[c(j)]=(1-mu)*F(n-3,3)*j-(1-2*mu)*C2(j);U[c(j)]=e
 for d in ds:
  D=d*d//4;slope=F(d-2,D-1) if d>2 else F(0)
  obj[z(d)]=-slope/2;obj[x(d)]=-(1-slope)*F(n-1-d,2)
  U[x(d)]=n;U[y(d)]=n*min(D,d*alpha//2)
  U[z(d)]=U[y(d)]*min(n-1-d,alpha-1);U[w(d)]=U[y(d)]*d
 return obj,U,eq,beq,ub,bub

def verify(data,ls,ns):
 obj,U,eq,beq,ub,bub=data;r=list(obj);v=F(0)
 assert len(ls)==len(ub) and len(ns)==len(eq) and min(ls,default=F(0))>=0
 for row,b,l in list(zip(ub,bub,ls))+list(zip(eq,beq,ns)):
  if not l:continue
  v+=b*l
  for j,a in row.items():r[j]-=a*l
 return v+sum(u*max(0,s) for u,s in zip(U,r))

def find_certificate(data,target):
 import numpy as np
 from scipy.optimize import linprog
 from scipy.sparse import lil_matrix,hstack,vstack,csr_matrix
 obj,U,eq,beq,ub,bub=data;N=len(obj)
 def matrix(rows):
  a=lil_matrix((len(rows),N))
  for i,r in enumerate(rows):
   for j,v in r.items():a[i,j]=v
  return a.tocsr()
 A=matrix(ub);E=matrix(eq);b=np.array(bub);f=np.array(beq)
 cf=np.array([float(v) for v in obj])
 M=hstack([A.T,E.T],format='csr')
 R=vstack([-M,csr_matrix(np.concatenate([b,f]).reshape(1,-1))],format='csr')
 res=linprog(np.zeros(len(b)+len(f)),A_ub=R,b_ub=np.concatenate([-cf,[float(target)-.25]]),bounds=[(0,None)]*len(b)+[(None,None)]*len(f),method='highs')
 assert res.success,res.message
 scale=10**10
 ls=[F(max(0,round(float(z)*scale)),scale) for z in res.x[:len(b)]]
 ns=[F(round(float(z)*scale),scale) for z in res.x[len(b):]]
 return ls,ns

def cases(n):
 s=n//3;E0=n*n//3;bb=B(n);f=F((2*n-3)*s-3*s*s,6);el=ceil(F(bb)/f)
 for e in range(max(1,el),E0-s+2):
  dm,am=bounds(n,e)
  if scalar(n,e,dm,am)<bb:continue
  for a in range(2,am+1):
   if scalar(n,e,dm,a)>=bb:yield e,a,dm

def sparse(v):return [(i,z.numerator,z.denominator) for i,z in enumerate(v) if z]
def dense(rows,n):
 r=[F(0)]*n;seen=set()
 for i,a,b in rows:
  assert 0<=i<n and i not in seen and b>0;seen.add(i);r[i]=F(a,b)
 return r

def main(start=21,stop=63,filename=None,replay=False):
 found={}
 if replay:
  with open(filename) as f:
   for line in f:
    n,e,a,d,l,z=json.loads(line);key=(n,e,a,d)
    assert key not in found;found[key]=(l,z)
 out=open(filename,'w') if filename and not replay else None
 total=0;least=None
 for n in range(start,stop):
  count=0;gap=None
  for e,a,dm in cases(n):
   data=model(n,e,a,dm);key=(n,e,a,dm)
   if replay:
    l,z=found.pop(key);ls=dense(l,len(data[4]));ns=dense(z,len(data[2]))
   else:ls,ns=find_certificate(data,B(n))
   v=verify(data,ls,ns);g=B(n)-v
   assert g>0,(key,v,B(n))
   if out:out.write(json.dumps([*key,sparse(ls),sparse(ns)])+'\n')
   gap=g if gap is None else min(gap,g);count+=1
  total+=count
  if gap is not None:least=gap if least is None else min(least,gap)
  print(n,B(n),count,'minimum gap',float(gap) if gap is not None else 'scalar',flush=True)
 if out:out.close()
 assert not found,'extraneous replay cases'
 print('PASS',total,'exact rational certificates; least gap',least)

if __name__=='__main__':
 args=sys.argv[1:]
 if args and args[0]=='--verify':main(filename=args[1],replay=True)
 else:main(*(int(v) for v in args[:2]),filename=args[2] if len(args)>2 else None)
