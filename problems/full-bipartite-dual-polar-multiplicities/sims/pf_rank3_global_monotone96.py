#!/usr/bin/env python3
"""Exact integer/rational certificates for global D=3 PF-order monotonicity.
No external dependencies. u=q-2,w=E-2. The mathematical bridge is in
im-results/pf-rank3-global-monotone-agent96.md.
"""
from math import comb,factorial
from collections import Counter
from fractions import Fraction

def add(a,b):
 c=a.copy()
 for k,v in b.items():c[k]=c.get(k,0)+v
 return {k:v for k,v in c.items() if v}
def neg(a):return {k:-v for k,v in a.items()}
def mul(a,b):
 c={}
 for (i,j),v in a.items():
  for (k,l),w in b.items():c[i+k,j+l]=c.get((i+k,j+l),0)+v*w
 return {k:v for k,v in c.items() if v}
def scale(a,c):return {k:v*c for k,v in a.items() if v*c}
def powp(a,n):
 b={(0,0):1}
 for _ in range(n):b=mul(a,b)
 return b
def sub(a,b):return add(a,neg(b))
def diff(a,p):return {((i-1,j) if p==0 else (i,j-1)):v*(i if p==0 else j) for (i,j),v in a.items() if (i if p==0 else j)>0}
def sumps(xs):
 z={}
 for x in xs:z=add(z,x)
 return z
one={(0,0):1}; q={(1,0):1,(0,0):2}; v={(0,1):1,(0,0):1}
A=mul(v,sumps([one,q,powp(q,2)]));b2=mul(sub(q,one),add(v,scale(one,2)));b3=mul(sub(powp(q,2),one),add(one,mul(add(v,one),q)))
B=sumps([mul(powp(v,2),sumps([q,powp(q,2),powp(q,3)])),b2,b3]);C=sumps([mul(powp(v,3),powp(q,3)),mul(mul(b2,v),powp(q,2)),mul(b3,v)])
m=[one,A,add(B,scale(one,3)),add(C,scale(A,2)),add(B,scale(one,3)),A,one]
h=[one]
for r in range(1,11):h.append(sumps([scale(mul(m[j],h[r-j]),(-1)**(j+1)) for j in range(1,min(6,r)+1)]))
D=[sub(mul(A,diff(h[r],0)),scale(mul(diff(A,0),h[r]),r)) for r in range(11)]

def net(p,dx=10,dy=23,H=8):
 n=max(i for i,j in p); m=max(j for i,j in p)
 a=[[p.get((i,j),0)*dx**i*dy**j*H**(n+m-i-j) for j in range(m+1)] for i in range(n+1)]
 Q=[[sum(a[i][j]*factorial(i)*factorial(n-i)*comb(k,i) for i in range(k+1)) for j in range(m+1)] for k in range(n+1)]
 R=tuple(tuple(sum(Q[i][j]*factorial(j)*factorial(m-j)*comb(l,j) for j in range(l+1)) for l in range(m+1)) for i in range(n+1))
 return R

def transpose(a):return tuple(zip(*a))
def split1(a):
 n=len(a)-1;b=a;left=[];right=[]
 for k in range(n+1):
  left.append(tuple(x<<(n-k) for x in b[0]));right.append(tuple(x<<(n-k) for x in b[-1]));b=tuple(tuple(x+y for x,y in zip(row,nxt)) for row,nxt in zip(b,b[1:]))
 return tuple(left),tuple(reversed(right))
def split(a,d):
 if d==0:return split1(a)
 l,r=split1(transpose(a));return transpose(l),transpose(r)
def pos(a):return all(x>0 for row in a for x in row)
def negative(a):return all(x<0 for row in a for x in row)

def certify(r):
 ns=[net(h[j]) for j in range(2,r+1)]+[net(D[r])]
 counts=Counter();depth_max=0
 # format leaves tree nested [axis,left,right] or integer leaf, 0 derivative; 1 hr nonzero; j+2 lower hj<0
 def go(a,depth):
  nonlocal depth_max
  depth_max=max(depth_max,depth)
  if pos(a[-1]):counts['D+']+=1;return 0
  if pos(a[-2]):counts['h+']+=1;return 1
  if negative(a[-2]):counts['h-']+=1;return 2
  for j,b in enumerate(a[:-2],start=2):
   if negative(b):counts[f'h{j}-']+=1;return j+1
  if depth>=24:raise RuntimeError(('depth limit',r,depth))
  d=depth%2; pairs=[split(b,d) for b in a];counts['split']+=1
  return [d,go([x[0] for x in pairs],depth+1),go([x[1] for x in pairs],depth+1)]
 tree=go(ns,0)
 return tree,counts,depth_max
def positive_coeffs(p):
 return all(c>=0 for c in p.values()) and p.get((0,0),0)>0

def shifted8(p,a,b):
 # 8^(n+m) p((a+x)/8,(b+y)/8), x,y>=0.
 n=max(i for i,j in p); m=max(j for i,j in p); out={}
 for (i,j),c in p.items():
  for k in range(i+1):
   for l in range(j+1):
    out[k,l]=out.get((k,l),0)+c*comb(i,k)*comb(j,l)*a**(i-k)*b**(j-l)*8**(n+m-i-j)
 return out

def homogen(k,j):
 return sum(comb(k,l)*2**l*(-2)**(k-l)*comb(3-k,j-l) for l in range(k+1) if 0<=j-l<=3-k)

def center_cert():
 T=[C,neg(B),A,scale(one,-1)]
 for axis,N in ((0,mul(q,powp(add(q,one),2))),(1,B)):
  F=[sub(mul(N,diff(t,axis)),mul(diff(N,axis),t)) for t in T]
  blocks=[sumps([scale(F[k],homogen(k,j)) for k in range(4)]) for j in range(4)]
  assert all(positive_coeffs(p) for p in blocks)
  print('center axis',axis,'constant coefficients',[p[(0,0)] for p in blocks])

VNUMS=[31,27,23,21,18,16,14,12,11,10]
SLO=[10014,8971,7907,7381,6553,5994,5415,4809,4509,4198]
def ratios_cert():
 for axis in (0,1):
  dk={k:sub(scale(mul(diff(A,axis),m[k]),k),mul(A,diff(m[k],axis))) for k in range(2,7)}
  assert all(positive_coeffs(p) for p in dk.values())
  F=sub(scale(mul(A,dk[2]),2),scale(dk[3],5))
  G=sub(scale(mul(A,dk[4]),2),scale(dk[5],5))
  assert positive_coeffs(G)
  if axis==1:assert positive_coeffs(F)
  else:
   assert positive_coeffs(shifted8(F,10,0))
   for j,Vn in enumerate(VNUMS):assert positive_coeffs(shifted8(F,j,Vn-8))
 print('ratio/staircase coefficient checks PASS')

def evalp(p,u,w):return sum(c*u**i*w**j for (i,j),c in p.items())
def corner_cert():
 y=Fraction(361,100)
 assert Fraction(111,50)**2<5
 for j,(Vn,slo) in enumerate(zip(VNUMS,SLO)):
  Q,V=Fraction(17+j,8),Fraction(Vn,8);a,b,c=[evalp(p,Q-2,V-1) for p in (A,B,C)]
  delta=a*a*b*b-4*b**3-4*a**3*c-27*c*c+18*a*b*c
  T=lambda z:-z**3+a*z*z-b*z+c
  lo,hi=Fraction(slo,2048),Fraction(slo+1,2048)
  assert delta<0 and 0<lo<hi<a and T(lo)>0>T(hi)
  assert y*y-(c/hi+4)*y+(a-lo)**2<0
 print('ten exact upper-corner root-angle brackets PASS')

if __name__=='__main__':
 import json
 center_cert();ratios_cert();corner_cert()
 out={};leaves=0
 for r in range(3,10):
  tr,c,dep=certify(r);out[r]=tr
  leaves+=sum(c.values())-c['split']
  print('edge order',r,dict(c),'depth',dep)
 assert leaves==79
 print('complete exact Bernstein cover:',leaves,'leaves')
 print(json.dumps(out,separators=(',',':')))
