#!/usr/bin/env python3
"""Exact constructive Chebyshev evaluation lattice; SymPy HNF, exact rational LLL."""
from fractions import Fraction as F
from math import isqrt
from time import monotonic
import sympy as sp
from sympy.matrices.normalforms import hermite_normal_form
import subprocess
from pathlib import Path

def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 while len(c)>1 and not c[-1]:c.pop()
 return c

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b):c[i+j]+=u*v
 return c

def scale(a,s):return [s*v for v in a]

def power(a,n):
 c=[1]
 while n:
  if n&1:c=mul(c,a)
  n//=2
  if n:a=mul(a,a)
 return c

def deriv(a):return [i*a[i] for i in range(1,len(a))] or [0]

def evalq(a,x):
 z=F(0)
 for c in a[::-1]:z=z*x+c
 return z

def shifted_cheb(b):
 a,c=[1],[-1,2]
 for _ in range(1,b):a,c=c,add(mul([-2,4],c),scale(a,-1))
 return c

def sign(n):return (n>0)-(n<0)

def cheb_sign(b,x):
 a,q=x.numerator,x.denominator;z=2*a-q
 u,v=1,z
 for _ in range(1,b):u,v=v,2*z*v-q*q*u
 return sign(v)

def isolate(b,bits):
 lo,hi=F(1,2),F(1,2)+F(1,b)
 sl,sh=cheb_sign(b,lo),cheb_sign(b,hi);assert sl*sh==-1
 for _ in range(bits):
  mid=(lo+hi)/2;s=cheb_sign(b,mid);assert s
  if s==sl:lo=mid
  else:hi=mid
 return lo,hi

def ceil_log4(n):return ((n-1).bit_length()+1)//2

def triangular_coordinates(H,x):
 b=len(x);c=[F(0)]*b
 for i in range(b-1,-1,-1):
  c[i]=(F(x[i])-sum(int(H[i,j])*c[j] for j in range(i+1,b)))/int(H[i,i])
 return c

def exact_lll(rows):
 """Standard delta=3/4 LLL with exact rational nearest-integer operations."""
 n=len(rows);y=[list(map(int,row)) for row in rows];mu=[[F(0)]*n for _ in range(n)];star=[];norm=[]
 dot=lambda a,b:sum(u*v for u,v in zip(a,b))
 for i in range(n):
  w=list(map(F,y[i]))
  for j in range(i):
   mu[i][j]=dot(y[i],star[j])/norm[j]
   w=[u-mu[i][j]*v for u,v in zip(w,star[j])]
  star.append(w);norm.append(dot(w,w));assert norm[-1]>0
 def reduce(i,j):
  q=mu[i][j]+F(1,2);z=q.numerator//q.denominator
  if not z:return
  y[i]=[u-z*v for u,v in zip(y[i],y[j])]
  for h in range(j):mu[i][h]-=z*mu[j][h]
  mu[i][j]-=z
 k=1;steps=0
 while k<n:
  steps+=1
  reduce(k,k-1)
  if norm[k]>=(F(3,4)-mu[k][k-1]**2)*norm[k-1]:
   for j in range(k-2,-1,-1):reduce(k,j)
   k+=1;continue
  q=mu[k][k-1];old=norm[k-1];new=norm[k]+q*q*old
  c=old/new;mu[k][k-1]=q*c
  norm[k],norm[k-1]=norm[k]*c,new
  y[k],y[k-1]=y[k-1],y[k]
  for j in range(k-1):mu[k][j],mu[k-1][j]=mu[k-1][j],mu[k][j]
  for i in range(k+1,n):
   t=mu[i][k];mu[i][k]=mu[i][k-1]-q*t;mu[i][k-1]=t+mu[k][k-1]*mu[i][k]
  k=max(1,k-1)
 assert all(abs(mu[i][j])<=F(1,2) for i in range(n) for j in range(i))
 assert all(norm[i]>=(F(3,4)-mu[i][i-1]**2)*norm[i-1] for i in range(1,n))
 return y,steps

def build(m,verbose=True):
 b=1<<(isqrt(m).bit_length()-1)
 r=b+ceil_log4(32*b*m)+1
 d=m//2-2*r-1;k=d//b
 assert d>=b>=4
 B=shifted_cheb(b);L=B[-1];assert L==2**(2*b-1)
 Q=L**(d-b+1);D=Q
 U=2**((b+2)//4+1)
 lo,hi=isolate(b,Q.bit_length()+b.bit_length()+3);beta=(lo+hi)/2
 T=[Q]+[int(Q*beta**j+F(1,2)) for j in range(1,b)]
 assert all(0<=t<=Q for t in T)
 E=[[D*int(i==j) for i in range(b)] for j in range(b)]
 H={b-1:sp.eye(b)*D}
 start=monotonic()
 for j in range(b,d+1):
  prev=E[-1];u=prev[-1]
  assert all((u*v)%L==0 for v in B[:-1])
  new=[(prev[i-1] if i else 0)-u*B[i]//L for i in range(b)]
  E.append(new);H[j]=hermite_normal_form(H[j-1].row_join(sp.Matrix(new)))
 assert abs(int(H[d].det()))==D**(b-1)
 if verbose:print('HNF',m,b,d,'seconds',monotonic()-start,flush=True)
 M=H[d].copy();M[0,:]=sp.Matrix(1,b,T)*H[d]
 start=monotonic()
 helper=Path(__file__).with_name('coin_lll_gmp_agent49')
 if helper.is_file():
  inp=str(b)+'\n'+'\n'.join(' '.join(map(str,row)) for row in M.T.tolist())+'\n'
  out=subprocess.check_output([str(helper.resolve())],input=inp.encode()).split()
  steps=int(out[0]);y=list(map(int,out[1:]));assert len(y)==b
 else:
  R,steps=exact_lll(M.T.tolist());y=R[0]
 assert any(y) and sum(v*v for v in y)<=D*D*U*U
 x0=y[0]-sum(T[j]*y[j] for j in range(1,b));assert x0%Q==0
 x=[x0//Q]+y[1:];assert all(c.denominator==1 for c in triangular_coordinates(H[d],x))
 if verbose:print('LLL',m,'seconds',monotonic()-start,'steps',steps,flush=True)
 a=[0]*(d+1)
 for j in range(d,b-1,-1):
  c=triangular_coordinates(H[j-1],x);v=triangular_coordinates(H[j-1],E[j])
  C=[L*e for e in c];V=[L*e for e in v]
  assert all(z.denominator==1 for z in C+V)
  i=next(i for i,z in enumerate(V) if int(z)%2)
  a[j]=int(C[i])*pow(int(V[i]),-1,L)%L
  x=[u-a[j]*v for u,v in zip(x,E[j])]
  assert all(z.denominator==1 for z in triangular_coordinates(H[j-1],x))
 assert all(v%D==0 for v in x);a[:b]=[v//D for v in x]
 assert any(a) and all(0<=z<L for z in a[b:])
 # Refine the isolated root until both derivative errors are <=1/4.
 H2=1+sum(abs(v) for v in deriv(deriv(a))+deriv(deriv(B)))
 bits=max(Q.bit_length()+b.bit_length()+3,H2.bit_length()+4)
 if bits>Q.bit_length()+b.bit_length()+3:lo,hi=isolate(b,bits);beta=(lo+hi)/2
 ap=evalq(deriv(a),beta);bp=evalq(deriv(B),beta)
 A=add(a,scale(B,1 if ap*bp>=0 else -1))
 tpoly=[0,1,-1];g=mul(power(tpoly,r),A);p=mul(tpoly,add(mul(g,g),power(B,2*k)))
 assert len(p)-1<=m
 Mval=F((b+1)*U,Q);eta=min(F(1,8),F(b,2*H2))
 assert Mval<b*eta and H2*(hi-lo)<=F(1,4)
 z=16*Mval;assert z<1
 logK=2*k*((d-b+1)*(2*b-1)-(16*(b+1)*U).bit_length())
 exponent=logK-12*r-11
 assert exponent>0
 n=1<<exponent;assert n>=max(m*m,32)
 height=sum(abs(v) for v in p);c=F(1,16**(2*r+1))
 assert 100*m*m*z**(2*k-2)<=c
 assert F(height*m**3,n)<=c
 upper=F(n,4)*z**(2*k)+50*m*m*z**(2*k-1)+F(height*m*m,8*n)+F(2*height*m**4,n)-c/128
 assert upper<0
 if verbose:print('RESULT',m,'b',b,'r',r,'d',d,'k',k,'certified logN lower exponent',exponent,'p degree',len(p)-1,'p height bits',max(abs(v).bit_length() for v in p),flush=True)
 return dict(m=m,b=b,r=r,d=d,k=k,B=B,P=a,A=A,p=p,Q=Q,U=U,exponent=exponent)

if __name__=='__main__':
 import sys,json
 if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(0)
 for m in map(int,sys.argv[1:] or [128,256]):
  out=build(m)
  with open('coin-lll-%d.json'%m,'w') as f:json.dump(out,f)
