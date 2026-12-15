#!/usr/bin/env python3
from fractions import Fraction as F
from math import comb, prod, factorial
from threecore77 import coeff,divshift,digits,fr,rising

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,x in enumerate(a):c[i]+=x
 for i,x in enumerate(b):c[i]+=x
 return c

def scale(a,c):return [c*x for x in a]

def parameters(r,s,b):
 q=r+s;n=q+1;p=prod(range(q+2,q+b+1));B=comb(q,s)
 u=F(s,r+1)+F(r,s+1);mu=F(r*s,q)
 # V_1=1/(s+1), (s+i)V_i=F_(i-1)(t+1)-(s-1)sum_(j<i)V_j.
 sumV=[]
 P=[F(1)]
 for i in range(1,b+1):
  V=scale(add(P,scale(sumV,1-s)),F(1,s+i))
  sumV=add(sumV,V)
  if i<b:P=scale(mul(P,[i,1]),F(1,i))
 c=scale(add(mul(P,[F(s,r+1)-mu,F(n,b)-F(s,r+1)]),scale(mul(V,[1,-1]),n)),p*B)
 A=[r*s*comb(r-1,k)*comb(s-1,k) for k in range(min(r,s))]
 H=[]
 for k,a in enumerate(A):
  poly,rr=divshift(P,k) if len(P)>1 else ([],P[0])
  c=add(c,scale(poly,p*a));H.append(p*a*rr)
 assert all(x.denominator==1 for x in c+H),(r,s,b,c,H)
 return [int(x) for x in c],[int(x) for x in H]

def construct(r,s,b,check=True):
 K=max(r,s,b+1)-1;c,H=parameters(r,s,b);res=[];rem=c[:]
 for k,h in enumerate(H):
  base=K if k==0 else k
  if not h:continue
  for w,ds in digits(abs(h),base,b+1):
   xs=ds if k==0 else tuple(k-x for x in ds)
   poly,rr=divshift(coeff(xs),k)
   if check:assert rr==prod(x-k for x in xs) and rr*h>0 and all(0<=x<=K for x in xs)
   rem=[a-w*d for a,d in zip(rem,poly)];res.append((k,w,xs))
 if check:
  got=[0]*len(H)
  for k,w,xs in res:got[k]+=w*prod(x-k for x in xs)
  assert H==got
 f=rem[:];out=[]
 for d in range(b,0,-1):
  if f[0]<0:return False,(r,s,b,'constant',d,rem,f)
  for w,xs in digits(f[0],K,d):
   pc=coeff(xs);f=[a-w*x for a,x in zip(f,pc)];out.append((w,(0,)*(b-d)+xs))
  assert f[0]==0
  f=f[1:]
 if f[0]<0:return False,(r,s,b,'leading',rem,f)
 if f[0]:out.append((f[0],(0,)*b))
 if check:
  recovered=[0]*(b+1)
  for w,xs in out:
   assert w>=0 and len(xs)==b and all(0<=x<=K for x in xs)
   recovered=[a+w*x for a,x in zip(recovered,coeff(xs))]
  assert recovered==rem
 return True,(res,out,rem)

def fast_count(r,s,b,t):
 return sum((fr(t,s)-fr(u,s))*(fr(t,r)*fr(u+1,b-1)-fr(t+1,b-1)*fr(u,r)) for u in range(t))

def eval_words(r,s,b,t,data):
 res,out,rem=data; common=rising(t,r)*rising(t,s)
 return sum(w*(common//(t+k))*prod(t+x for x in xs) for k,w,xs in res)+common*sum(w*prod(t+x for x in xs) for w,xs in out)

if __name__=='__main__':
 import sys,time
 B=int(sys.argv[1]) if len(sys.argv)>1 else 12;R=int(sys.argv[2]) if len(sys.argv)>2 else 32
 for b in range(1,B+1):
  bad=[];n=0;start=time.time();neg=0
  for r in range(b,R+1):
   for s in range(1,R+1):
    good,data=construct(r,s,b,False);n+=1
    if not good:
     bad.append(data[:5]);neg+=min(data[-2])<0
  print(b,n,'bad',len(bad),'negative initial',neg,bad[:10],round(time.time()-start,1),flush=True)
  for r in range(b,min(b+3,R+1)):
   for s in range(1,6):
    good,data=construct(r,s,b,True)
    if good:
     for t in range(1,5):assert eval_words(r,s,b,t,data)==factorial(r+s+b)*fast_count(r,s,b,t),(r,s,b,t)
