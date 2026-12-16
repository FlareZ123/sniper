#!/usr/bin/env python3
"""Exact rank/slack inequalities for arbitrary spiders; no extrapolation from scans."""
from random import Random

def legs(L):
 H=[[1],[1,1],[1,2]]
 for l in range(3,L+1):
  h=[0]*(1+2*l//3+2)
  for m,a in enumerate((H[l-1],H[l-2],H[l-3])):
   for i,x in enumerate(a):h[i+m]+=x
  while h[-1]==0:h.pop()
  H.append(h)
 K=[[1],[1]];J=[[0],[0]]
 for l in range(2,L+1):
  A=H[l-1];B=[0]+H[l-2];K.append([(A[i] if i<len(A) else 0)+(B[i] if i<len(B) else 0) for i in range(max(len(A),len(B)))]);J.append(B)
 return H,K,J

def packed(poly,b):
 x=0
 for c in poly[::-1]:x=(x<<b)+c
 return x

def unpack(x,b):
 a=[];mask=(1<<b)-1
 while x:a.append(x&mask);x>>=b
 return a

def check(ls,H,K,J):
 N=sum(ls);b=N+2;u=k=j=1
 for L in ls:u*=packed(H[L],b);k*=packed(K[L],b);j*=packed(J[L],b)
 U=unpack(u,b);V=unpack(k-j,b);R=unpack(u+((k-j)<<b),b);D=len(U)-1
 for a in range(D):assert 4*N*N*(a+1)*U[a+1]>= (D-a)**3*U[a],(ls,a)
 checked=0;bad=[];min_margin=1
 for i in range(1,len(R)-1):
  lhs=R[i]**2;rhs=R[i-1]*R[i+1]
  if lhs<rhs:bad.append(i)
  min_margin=min(min_margin,(lhs-rhs)/lhs)
  if N>=400 and (i<=N//4+2 or (2<=i<=D and ((i-1)*U[i-1])**3>=125*N*N*U[i-2]**3)):
   assert lhs>rhs,(ls,i);checked+=1
 return D,checked,bad,min_margin

def main():
 H,K,J=legs(1600);local=0
 for L in range(1,1001):
  D=len(H[L])-1
  assert D==(2*L+1)//3
  for a in range(D):
   assert 4*L*L*(a+1)*H[L][a+1]>=(D-a)**3*H[L][a];local+=1
 rng=Random(161284);total=checked=0;worst=1
 for _ in range(150):
  N=rng.randrange(10,1500);k=rng.randrange(1,min(N,100)+1)
  if rng.randrange(3)==0:
   L=max(1,N//k);ls=[max(1,L+rng.choice([-3,-2,-1,0,0,0,1,2,3])) for _ in range(k)]
  elif rng.randrange(2)==0:
   cuts=sorted(rng.sample(range(1,N),k-1));ls=[b-a for a,b in zip([0]+cuts,cuts+[N])]
  else:
   ls=[1]*k
   for _ in range(N-k):ls[rng.randrange(k)]+=1
  D,c,bad,margin=check(ls,H,K,J);assert not bad,(ls,bad);total+=D;checked+=c;worst=min(worst,margin)
 assert 156*2*380 <377*378
 assert 82*13*14*13*200 <100*12*197*198
 from fractions import Fraction as F
 x=F(20,13);assert 1+x+x*x/2+x*x*x/6>F(676,160)
 print('local slack rows:',local,'random product slack rows:',total,'certified LC rows:',checked,'random cases:',150,'worst relative curvature:',worst)
if __name__=='__main__':main()
