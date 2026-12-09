# Exact arithmetic diagnostics for the analytic residual theorem.
# These tests are not proof dependencies.
import math,random

def fall(n,k):
 return math.factorial(n)//math.factorial(n-k) if n>=k>=0 else 0

def R(b):
 v=[1]+[0]*len(b)
 for i,d in enumerate(b):
  for l in range(i+1,0,-1):v[l]+=max(0,d-l+1)*v[l-1]
 return v

def V(x,d):
 j=len(d);a=x-j;d=[min(x,e) for e in d]
 rr=R(d);rs=R([max(0,e-1) for e in d]);
 return sum(fall(a+h,2*h)*max(0,(a-h)**3-(a-h))*rr[j-h] for h in range(min(j,max(0,a-2))+1)) if a>=2 else 0, sum(fall(a-1+h,2*h)*rs[j-h] for h in range(min(j,max(0,a-1))+1))

from math import comb
from fractions import Fraction
import random

def multiaffine(x,d):
 j=len(d);y=x-2*j
 assert y>=2
 c=[y**3-y,y*y-1,y,1]
 Gprod=1
 for i in range(j-1,-1,-1):
  u=x-2*i; b=d[i];G=u*(u-1)+b
  cc=[0]*4
  for t in range(4):
   if t==0 or (t==3 and i==j-1):cc[t]+=G*c[t]
   else:
    cc[t]+=(G-t*u)*c[t]
    cc[t-1]+=(4-t)*u*b*c[t]
  c=cc;Gprod*=G
 return c[0],Gprod

if __name__=='__main__':
 rng=random.Random(231219)
 n=0
 for j in range(0,51):
  for y in [2,3,4,5,8,15,30]:
   x=2*j+y
   for _ in range(40):
    d=sorted(rng.choices(range(x+1),k=j));A,B=multiaffine(x,d);T,U=V(x,d)
    assert A>=T and B>=U,(x,d,A,T,B,U);n+=1
 print('multiaffine exact profile checks',n)
def diagonal(x,d):
 j=len(d);assert x==2*j+1 and j>=1
 c=[0,0,1,1];D=1
 for i in range(j-1,-1,-1):
  u=x-2*i;b=d[i];G=u*(u-1)+b
  cc=[0]*4
  for t in range(4):
   if t==0 or (t==3 and i==j-1):cc[t]+=G*c[t]
   elif t==2 and i==j-1:
    cc[t]+=(G-u)*c[t];cc[t-1]+=u*b*c[t]
   else:
    cc[t]+=(G-t*u)*c[t];cc[t-1]+=(4-t)*u*b*c[t]
  cc[0]+=2*u*b*D
  D*=G-u;c=cc
 return c[0],D

if __name__=='__main__':
 n=0
 for j in range(1,101):
  x=2*j+1
  for _ in range(100):
   d=sorted(rng.choices(range(x+1),k=j));A,B=diagonal(x,d);T,U=V(x,d)
   assert A>=T and B>=U,(x,d,A,T,B,U);n+=1
 print('diagonal y=1 exact profile checks',n)

def general_dense(x,d):
 j=len(d);a=x-j;assert a>=3 and j>=a
 r=j-a+2;p=a-1;rp=r-1;y=r
 M0=1
 for k in range(p,j):M0*=max(0,d[k]-(k-p+1))
 A,B=0,1
 for i in range(p-1,-1,-1):
  u=x-2*i;b=d[i];G=u*(u-1)+b
  A=G*A+2*u*b*B;B*=G-u
 A*=M0;B*=M0
 p3=a-3;r3=j-p3;y3=x-2*p3
 M3=1
 for k in range(p3,j):M3*=max(0,d[k]-(k-p3))
 H,_=multiaffine(x,d[:p3]);H*=M3
 C1=Fraction(fall(j,rp),fall(x-1,rp));C3=Fraction(fall(j,r3),fall(x,r3))
 l1=C1*Fraction(3*(r+1),2*(r+2));l3=C3*Fraction(4*(r+2),r+5)
 rr=R(d);lo=rr[r]*fall(2*a-2,2*a-4)*6
 T,U=V(x,d);hi=T-lo
 assert l1+l3<=1,(a,j,l1,l3)
 assert lo<=l1*A and U<=l1*B and hi<=l3*H,(a,j,d,lo,l1*A,U,l1*B,hi,l3*H)
 return A,B,H

if __name__=='__main__':
 n=0
 for a in range(3,61):
  for j in sorted({a,a+1,a+2,a+3,a+5,a+10,a+20,2*a,3*a}):
   x=j+a
   for _ in range(40):
    d=sorted(rng.choices(range(x+1),k=j));general_dense(x,d);n+=1
 print('two-prefix near-diagonal and tail exact checks',n)
