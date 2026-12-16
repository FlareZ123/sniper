#!/usr/bin/env python3
"""Exact local cubic carry and rounded word transport for all separated overhangs."""
from math import comb,factorial
from collections import defaultdict
from fractions import Fraction
from OverlapPeel77 import mul,scale

def endpoints(C,A,d):
 signed=[]
 for b in range(d+1):
  raw=sum(C[j]*comb(j,b)*(1-A)**(j-b)*A**b for j in range(b,d+1))
  q,r=divmod(raw,A**d);assert r==0
  signed.append(q)
 c=defaultdict(int,{(d-b,b):w for b,w in enumerate(signed)})
 for b in range(d,0,-1):
  for a in range(d-b+1):
   q,r=divmod(c[(a,b)],A);c[(a,b)]=r
   c[(a+1,b-1)]+=q*(A-1);c[(a,b-1)]+=q
 return [c[(d-m,0)] for m in range(d+1)]

def data(z,i,j,u,v):
 q=z+i+j;x=z+j;y=z+i;p=x+u;r=y+v;a=q+u+v;A=a-1;P=q+u;R=q+v;N=p+q+r
 B=list(range(z,q));U=list(range(x,p));V=list(range(y,r));Up=list(range(q,P));Vp=list(range(q,R));W=list(range(q,a));Bp=list(range(x,q))+list(range(y,q))
 products=list(map(sorted,[B+U+V,B+Up+V,B+U+Vp,Bp+W,Bp+Up+Vp,B+W]))
 f=factorial(N)
 D=f//(factorial(p)*factorial(q)*factorial(r))
 B1=f//(factorial(P+1)*factorial(x-1)*factorial(r))
 B2=f//(factorial(p)*factorial(R+1)*factorial(y-1))
 B3=f//(factorial(a+2)*factorial(q)*factorial(z-2))
 E=f//(factorial(P+1)*factorial(R+1)*factorial(z-2))
 C=f//(factorial(a+2)*factorial(x-1)*factorial(y-1))
 X=[A-1,1];Y=[A+1,-1];Z=[A+2,-2]
 e=[[D//A*(A-1),D//A,0,0],
    endpoints(scale(mul(X,Y),-B1),A,2)+[0],
    endpoints(scale(mul(X,Y),-B2),A,2)+[0],
    endpoints(scale(mul(Y,Z),-B3),A,2)+[0],
    endpoints(scale(mul(Y,Y),E),A,2)+[0],
    endpoints(scale(mul(mul(X,Y),Z),C),A,3)]
 return products,e,A,Fraction(p*q,P*(P+1)),Fraction(q*r,R*(R+1))

def transport(low,high,k):
 assert len(low)==len(high)
 for l,h in zip(low,high):
  assert 0<l<=h
  k=(h*k+l-1)//l
 return k

def verify(z,i,j,u,v):
 products,e,A,al,be=data(z,i,j,u,v)
 def pay(src,targets,m):
  return e[src][m]>=sum(transport(products[src],products[t],max(0,-e[t][m])) for t in targets if e[t][m]<0)
 signs=all(e[t][m]>=0 for t,m in [(0,0),(0,1),(1,2),(2,2),(3,1),(4,0),(4,2),(5,0),(5,3)])
 assert signs and all(e[t][3]>=0 for t in range(6))
 if not pay(0,[1,2],0) or not pay(5,[3],0) or not pay(0,[1,2,4,5],1):return False
 src=1 if al>=be else 2
 return pay(src,[3,5],2)

def analytic():
 # Base inequalities; after division each left side decreases with A.
 assert 4*5040*4<=11**5
 assert 6*24<=7*11**2
 assert 10*(20160+16*16**3)<=16**5
 assert 3*(5040+32*120**4)<=120**5
 assert 18*(5040+240*80**3)<=80**5
 assert 18*(5040+1440*40**2)<=40**5

def finite():
 n=0
 for q in range(4,42):
  cap=120 if q==4 else (80 if q==5 else 40)
  for z in range(2,q-1):
   for i in range(1,q-z):
    j=q-z-i
    for u in range(q,cap-2*q+1):
     for v in range(max(q,u+j-i),cap-q-u+1):
      assert verify(z,i,j,u,v),(z,i,j,u,v)
      n+=1
 print('finite',n,'all larger-weight sources passed')
 assert n==12871

if __name__=='__main__':analytic();finite()
