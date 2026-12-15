#!/usr/bin/env python3
"""Exact concave mean envelopes over arbitrary cost intervals."""
from fractions import Fraction as F
from math import ceil,floor
from phasefree142_v9 import regions,joint_segments,seg_int

def chord(a,b,l,r):
 if l==r:return a,F(0)
 slope=(b-a)/(r-l);return a-slope*l,slope

def basecap(h,j):return min(1+h,F(j+1),(h+j+1)/2)
def jointcap(h,j):return min(2*h+1,h+j)

def forms(G,l,r,K):
 rl,ru,ul,uu,el,eu,H,B,T,S=G
 fs=[(F(1),1-eu)]
 for j in range(1,K+1):
  n=min(1-eu,H[j]-2*eu)
  if n>=0:
   a,b=chord(basecap(l,j),basecap(r,j),l,r);fs.append((a,b+n))
  j0=ceil(min(2*r+1,r+1+j))
  n=max((H[j]-1)/(j0+1)-2*eu,(H[j]-1-(j0-1)*ru*uu)/2-2*eu)
  if n>=0:
   a,b=chord(jointcap(l,j),jointcap(r,j),l,r);fs.append((a,b+n))
 return list(set(fs))

def integral_step(A,h):
 k=floor(h);return sum(A[1:k+1])+(h-k)*A[k+1] if h>k else sum(A[1:k+1])

def nofeedback(Q,l,r,a,b):
 lo,hi=1,ceil(r)
 while lo<=hi:
  mid=(lo+hi)//2
  if b+Q[mid]>0:lo=mid+1
  else:hi=mid-1
 h=max(l,min(r,F(hi)))
 return a+b*h+integral_step(Q,h)<=0

def test(G,Q,f,l,r):
 rl,ru,ul,uu,el,eu,H,B,T,S=G;R=F(2,3)-eu*eu/6
 a=F(1,2)-R*f[0];b=(1-el)/2-R*f[1]
 if nofeedback(Q,l,r,a,b):return True
 fe=(f[0],f[1]+2*eu);V=a
 for j in range(1,ceil(r)+1):
  for x,y,p,q in joint_segments(T[j],S[j],fe,l,r,j):
   if x>r:return True
   y=min(y,r);c=b+B[j]+p
   lo=max(l,x);hi=y
   if lo<=hi:
    def value(h):return V+c*(h-x)+q*(h*h-x*x)/2
    vs=[value(lo),value(hi)]
    if q<0 and lo<-c/q<hi:vs.append(value(-c/q))
    if max(vs)>0:return False
    if c+q*hi<=0:return True
   V+=c*(y-x)+q*(y*y-x*x)/2
 return True

def check(G,Q,l,r,K):
 return all(test(G,Q,f,lo,hi) for f,lo,hi in regions(forms(G,l,r,K),l,r))
