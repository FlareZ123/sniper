"""Exact polynomial tail certificate. Run with arguments 4 5 6."""
from fractions import Fraction as Q
from math import comb,factorial,prod
from multicolor_tv_operator_agent53 import repcols,types,fall

def mul(p,q):
 r=[Q(0)]*(len(p)+len(q)-1)
 for i,a in enumerate(p):
  for j,b in enumerate(q):r[i+j]+=a*b
 return r

def D(k,n):return (n+1)**(k-1)*prod(n**(r-1)-fall(n-1,r-1) for r in range(2,k+1))
def interp(values):
 d=len(values)-1;v=list(values);p=[Q(0)]*(d+1);b=[Q(1)]
 for i in range(d+1):
  for j,a in enumerate(b):p[j]+=v[0]*a/factorial(i)
  v=[y-x for x,y in zip(v,v[1:])];b=mul(b,[-i,1])
 return p

def evaluate(p,x):
 r=0
 for c in p[::-1]:r=r*x+c
 return r

def shift(p,M):return [sum(p[j]*comb(j,i)*M**(j-i) for j in range(i,len(p))) for i in range(len(p))]

def polynomials(k):
 # P(x) with x=n-k, common denominator D(k,n)
 degree=k*(k-1)//2;values=[]
 for n in range(k,k+degree+1):
  F=repcols(k,n);values.append(F)
 U={}
 for a in types(k):
  rows=set().union(*(v[a].keys() for v in values));U[a]={b:interp([D(k,k+i)*v[a].get(b,0) for i,v in enumerate(values)]) for b in rows}
 for n in range(k+degree+1,k+degree+2*(k-1)+1):
  F=repcols(k,n);dd=D(k,n)
  for a in types(k):
   rows=set(U[a])|set(F[a]);assert all(evaluate(U[a].get(b,[0]),n-k)==dd*F[a].get(b,0) for b in rows),(k,n,a)
 d=interp([Q(D(k,n)) for n in range(k,k+degree+1)])
 assert all(evaluate(d,n-k)==D(k,n) for n in range(k+degree+1,k+degree+2*(k-1)+1))
 return U,d

def bound(k,U,d,M):
 degree=len(d)-1;dp=shift(d,M-k);plus={};minus={}
 for a,col in U.items():
  p=[0]*(degree+1);q=p.copy()
  for b,z in col.items():
   z=shift(z,M-k)
   for i,x in enumerate(z):p[i]+=max(x,0);q[i]+=max(-x,0)
  plus[a]=p;minus[a]=q
 for a,p in plus.items():
  for b,q in minus.items():
   if len(b)==k:continue
   s=[x-y-z for x,y,z in zip(dp,p,q)]
   if min(s)<0 or s[0]<=0:return False
 return True
if __name__=='__main__':
 import sys,time
 expected={4:5,5:10,6:16}
 for k in map(int,sys.argv[1:]):
  t=time.time();U,d=polynomials(k)
  if k in expected:
   M=expected[k];assert bound(k,U,d,M);print('PASS',k,M,'degree',len(d)-1,'types',len(U),'rows',sum(map(len,U.values())),'sec',time.time()-t,flush=True)
  else:
   for M in range(k,10*k*k):
    if bound(k,U,d,M):print('PASS',k,M,'degree',len(d)-1,'types',len(U),'rows',sum(map(len,U.values())),'sec',time.time()-t,flush=True);break
   else:raise Exception('no tail')
