#!/usr/bin/env python3
"""Exact Rouché disks for the family H_k, 4<=k<1024.
Discovery (mpmath) is optional and not used by the integer checker.
Certificate: one row k u v, center (u+i*v)/2^30, radius 2^-20.
"""
from pathlib import Path
from math import isqrt
import sys
D=1<<30;R=1<<10

def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def scale(a,s):return (a[0]*s,a[1]*s)
def floorabs(a):return isqrt(a[0]*a[0]+a[1]*a[1])
def ceilabs(a):
 s=floorabs(a);return s+int(s*s<a[0]*a[0]+a[1]*a[1])
def power(a,k):
 z=(1,0)
 while k:
  if k&1:z=mul(z,a)
  k//=2
  if k:a=mul(a,a)
 return z

def pair_mul(a,b):return mul(a[0],b[0]),add(mul(a[1],b[0]),mul(a[0],b[1]))
def pair_pow(a,k):
 if not k:return (1,0),(0,0)
 v=power(a[0],k-1)
 return mul(v,a[0]),scale(mul(v,a[1]),k)

def bound_mul(a,b):
 u,v,w=a;x,y,z=b
 return u*x,v*x+u*y,w*x+2*v*y+u*z

def bound_pow(a,k):
 if not k:return (1,0,0)
 u,v,w=a
 if k==1:return a
 z=u**(k-2)
 return u*u*z,k*u*v*z,k*(k-1)*v*v*z+k*u*w*z

def check(k,u,v):
 assert k>=4 and u>R and v>R
 y=(u,v);one=(D+u,v);two=(D+2*u,2*v);yp2=(2*D+u,v)
 B=add(add((D*D,0),scale(y,3*D)),mul(y,y));B1=(3*D+2*u,2*v)
 # Each exact pair stores D^degree*f(c), D^(degree-1)*f'(c).
 # Each bound triple stores scaled suprema for f, f', f'' on the disk.
 e=[(y,(1,0)),(one,(1,0)),(two,(2,0)),(yp2,(1,0)),(B,B1)]
 b=[(ceilabs(y)+R,1,0),(ceilabs(one)+R,1,0),(ceilabs(two)+2*R,2,0),(ceilabs(yp2)+R,1,0),(ceilabs(B)+R*(ceilabs(B1)+R),ceilabs(B1)+2*R,2)]
 terms=[(D,[(2,1),(1,2*k)]),(1,[(0,2),(4,k)]),(D*D,[(0,k),(1,k)]),(D,[(0,k+1),(3,k)])]
 F=(0,0);F1=(0,0);F2=0
 for d,fs in terms:
  a=((1,0),(0,0));q=(1,0,0)
  for i,s in fs:
   a=pair_mul(a,pair_pow(e[i],s));q=bound_mul(q,bound_pow(b[i],s))
  F=add(F,scale(a[0],d));F1=add(F1,scale(a[1],d));F2+=d*q[2]
 L=2*ceilabs(F)+R*R*F2;H=2*R*floorabs(F1)
 assert L<H,(k,u,v)
 return (H-L)*1000000//H

def discover(out):
 import mpmath as mp
 mp.mp.dps=50
 prev=None
 with open(out,'w') as f:
  for k in range(4,1024):
   def F(y):return 1+2*y+y*y*(1+y/(1+y)**2)**k+(y/(1+y))**k+y*(y*(y+2)/(1+y)**2)**k
   z=(2*mp.log(k)-2*mp.log(2*mp.log(k))+mp.j*mp.pi)/k
   guesses=[prev,z,0.1+0.5j,0.3+0.5j,0.1+0.3j,0.5+0.5j]
   good=False
   for a in guesses:
    if a is None:continue
    try:
     c=mp.findroot(F,(a,a*(1+mp.j/100)),maxsteps=150)
     u=int(mp.nint(c.real*D));v=int(mp.nint(c.imag*D))
     q=check(k,u,v);good=True;prev=c;break
    except (ValueError,AssertionError,ZeroDivisionError):pass
   assert good,k
   print(k,u,v,file=f,flush=True)
   if k%100==0:print('DISCOVERY',k,'margin ppm',q,flush=True)

def replay(path):
 if path.endswith('.b64'):
  import base64,zlib
  vals=[];w=shift=0
  for b in zlib.decompress(base64.b64decode(Path(path).read_text())):
   w|=(b&127)<<shift
   if b&128:shift+=7
   else:vals.append(w//2 if not w&1 else -(w//2)-1);w=shift=0
  assert shift==0 and len(vals)==2040
  a=[];u=v=0
  for i in range(0,len(vals),2):u+=vals[i];v+=vals[i+1];a.append((4+i//2,u,v))
 else:
  a=[tuple(map(int,l.split())) for l in Path(path).read_text().splitlines() if l.strip()]
 assert [k for k,u,v in a]==list(range(4,1024))
 margin=1000000
 for k,u,v in a:
  margin=min(margin,check(k,u,v))
  if k%100==0:print('CHECK',k,'minimum margin ppm',margin,flush=True)
 print('PASS',len(a),'exact Rouché disks, minimum margin ppm',margin)
if __name__=='__main__':
 if len(sys.argv)==3 and sys.argv[1]=='--discover':discover(sys.argv[2])
 else:assert len(sys.argv)==2;replay(sys.argv[1])
