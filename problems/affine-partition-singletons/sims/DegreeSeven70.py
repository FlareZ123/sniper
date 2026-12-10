#!/usr/bin/env python3
"""Degree-seven rectangular slope constraints over F17. No dependencies."""
from itertools import combinations_with_replacement
from math import comb
import sys
P=17
D={((a+b+c)%P,(a*b+a*c+b*c)%P,a*b*c%P) for a,b,c in combinations_with_replacement(range(P),3)}
def add(a,b):
 z=[0]*max(len(a),len(b))
 for i,v in enumerate(a):z[i]+=v
 for i,v in enumerate(b):z[i]+=v
 return [x%P for x in z]
def scale(a,s):return [x*s%P for x in a]
def mul(a,b):
 z=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):z[i+j]+=x*y
 return [x%P for x in z]
def slope_moments(E1,E2,E3):
 ps=[[4],E1]
 for j in range(2,8):
  v=mul(E1,ps[j-1])
  if j==2:v=add(v,scale(E2,-2))
  else:v=add(v,scale(mul(E2,ps[j-2]),-1))
  if j==3:v=add(v,scale(E3,3))
  if j>=4:v=add(v,mul(E3,ps[j-3]))
  ps.append(v)
 return {(a,j-a):(ps[j][a] if a<len(ps[j]) else 0)*pow(comb(j,a),-1,P)%P for j in range(8) for a in range(j+1)}
def rec_ok(M,X,Y):
 def poly(R):
  z=[1]
  for r in R:z=mul(z,[-r,1])
  return z
 px,py=poly(X),poly(Y)
 for a in range(4):
  for b in range(4-a):
   if sum(px[i]*M[a+i,b] for i in range(5))%P:return False
   if sum(py[i]*M[a,b+i] for i in range(5))%P:return False
 return True
def axis(k):
 if k==4:return [(0,0,0,0)]
 if k==3:return [(0,0,0,1)]
 if k==2:return [(0,0,1,b) for b in range(1,P)]
 raise ValueError(k)
def elem2(X):return sum(X[i]*X[j] for i in range(4) for j in range(i+1,4))%P
def val(f,m):return sum(c*pow(m,i,P) for i,c in enumerate(f))%P
def run(kx,ky,third):
 tested=0;splitpass=0;recpass=0;bad=0;examples=[]
 for X in axis(kx):
  for Y in axis(ky):
   E1=[sum(Y)%P,sum(X)%P]
   for C in range(P):
    E2=[elem2(Y),C,elem2(X)]
    choices=((A,-A*m0%P,m0) for A in range(1,P) for m0 in range(1,P)) if third else ((A,B,None) for A in range(P) for B in range(P) if A or B)
    for A,B,m0 in choices:
     tested+=1; E3=[0,B,A]
     if third:
      a,b,c=(val(f,m0) for f in (E1,E2,E3))
      if not b or c or (a,b,c) not in D:continue
     good=0
     for m in range(1,P):
      if m==m0:continue
      a,b,c=(val(f,m) for f in (E1,E2,E3))
      if c and (a,b,c) in D:good+=1
     if good<6-third:continue
     splitpass+=1
     if rec_ok(slope_moments(E1,E2,E3),X,Y):
      recpass+=1
      if (kx,ky,third)==(3,2,0):
       b=Y[-1]
       if A or B!=b or C!=(1+b)%P:bad+=1
      else:bad+=1
      if len(examples)<5:examples.append((X,Y,E1,E2,E3,m0))
 print((kx,ky,third),'tested',tested,'splitpass',splitpass,'recpass',recpass,'bad',bad,'examples',examples,flush=True)
 assert not bad
def one(kx,lo=1,hi=17):
 test=splitpass=recpass=bad=0;badex=[]
 for b in range(lo,hi):
  for c in range(b,P):
   X=(0,0,0,0 if kx==4 else 1);Y=(0,1,b,c)
   S=sum(Y)%P;R=elem2(Y);T=b*c%P
   E1=[S,X[-1]]
   for C in range(P):
    E2=[R,C]
    for A in ([0] if kx==4 else range(P)):
     for B in range(P):
      test+=1; E3=[T,B,A]
      good=0
      for m in range(1,P):
       a,d,e=(val(f,m) for f in (E1,E2,E3))
       if e and (a,d,e) in D:good+=1
      if good<6:continue
      splitpass+=1
      if not rec_ok(slope_moments(E1,E2,E3),X,Y):continue
      recpass+=1
      if kx==4:ok=(A==B==C==0)
      else:
       yy=[1,b,c];ok=False
       for i,a in enumerate(yy):
        others=[v for j,v in enumerate(yy) if i!=j]
        if A==0 and C==sum(others)%P and B==others[0]*others[1]%P:ok=True
      if not ok:
       bad+=1
       if len(badex)<10:badex.append((b,c,C,A,B))
 print(kx,lo,hi,'tests',test,'splitpass',splitpass,'recpass',recpass,'bad',bad,'ex',badex,flush=True)
 assert not bad
if __name__=='__main__':
 if sys.argv[1]=='high':
  for a,b,c in [(4,3,0),(4,2,1),(3,3,1),(4,2,0),(3,3,0),(3,2,1)]:run(a,b,c)
 elif sys.argv[1]=='three-two':run(3,2,0)
 elif sys.argv[1]=='one':one(*map(int,sys.argv[2:]))
 else:raise ValueError(sys.argv[1])
