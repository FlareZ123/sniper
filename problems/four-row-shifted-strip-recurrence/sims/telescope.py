#!/usr/bin/env python3
"""Exact polynomial certificate for OEIS A181198 / Kauers-Koutschan Conj. 18.
No dependencies beyond Python 3; sampling constructs a witness, bounded-degree
identity tests then prove it at every integer n >= 2. See ../README.md.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import comb

def mul(a,b):
 c=defaultdict(int)
 for (i,j),v in a.items():
  if v:
   for (k,l),w in b.items():
    if w:c[i+k,j+l]+=v*w
 return {k:v for k,v in c.items() if v}
def prod(*args):
 a={(0,0):1}
 for b in args:a=mul(a,b)
 return a
def lin(c,k=0,l=0):return {(0,0):c,(1,0):k,(0,1):l}
def add(a,b,scale=1):
 a=dict(a)
 for k,v in b.items():a[k]=a.get(k,0)+scale*v
 return {k:v for k,v in a.items() if v}
def shift(i,j,dk,dl):return {(a,b):comb(i,a)*comb(j,b)*dk**(i-a)*dl**(j-b) for a in range(i+1) for b in range(j+1)}
def sym(a):return add(a,{(j,i):v for (i,j),v in a.items()})
def basis(d):return [(i,k-i) for k in range(d+1) for i in range(k+1)]
def P(n):return [-64*(2*n-1)**2*(2*n+1)*(4*n-1)*(4*n+1)*(4*n+3)*(4*n+5)*(7*n*n+14*n+6),-8*(n+1)*(2*n+1)*(4*n+3)*(4*n+5)*(364*n**5+84*n**4-1025*n**3-534*n*n+157*n+54),3*(n+1)*(2*n+3)*(3*n+4)*(3*n+5)*(7*n*n-1)*(n+2)**3]
b=basis(11);out=[(i,j) for i,j in basis(15) if i>=j];d=len(b)
def matrix(n):
 p=P(n);r=[p[0]//(2*n-1)*(n+1)**2*n*(n+2)*(2*n+3),p[1]//(2*n+1)*(n+2)*(n+1)*(2*n+3),p[2]]
 L={}
 for t in range(3):
  a=prod(*[lin(2*n+j,1,1) for j in range(2*t)],*[lin(2*n+j,-1,-1) for j in range(2*t)],*[lin(n-j,-1,0) for j in range(2-t)],*[lin(n-j,0,-1) for j in range(2-t)],*[lin(n-1+j,1,0) for j in range(4) if j not in (t,t+1)],*[lin(n-1+j,0,1) for j in range(4) if j not in (t,t+1)],lin(0,1,-1),lin(0,1,-1))
  L=add(L,a,r[t])
 A=prod(lin(2*n,1,1),lin(n,-1,0),lin(n-1,1,0),lin(0,1,1));B=prod(lin(0,1,0),lin(2*n,-1,-1),lin(n+2,1,0),lin(0,1,1))
 C=prod(lin(n,-1,0),lin(0,0,1),lin(n-1,1,0),lin(n+2,0,1));D=prod(lin(0,1,0),lin(n,0,-1),lin(n+2,1,0),lin(n-1,0,1))
 cols=[]
 for X,Y,dk,dl in [(A,B,1,0),(C,D,1,-1)]:
  for i,j in b:
   z=sym(add(mul(X,shift(i,j,dk,dl)),mul(Y,{(i,j):1}),-1));cols.append([z.get(k,0) for k in out])
 return list(map(list,zip(*cols,[L.get(k,0) for k in out])))
def pivots(M,p=1000003):
 M=[[x%p for x in r] for r in M];rows=list(range(len(M)));i=0;cols=[]
 for j in range(len(M[0])-1):
  k=next((k for k in range(i,len(M)) if M[k][j]),None)
  if k is None:continue
  rows[i],rows[k]=rows[k],rows[i];M[i],M[k]=M[k],M[i];v=pow(M[i][j],-1,p)
  M[i]=[x*v%p for x in M[i]]
  for k in range(i+1,len(M)):
   v=M[k][j]
   if v:M[k]=[(x-v*y)%p for x,y in zip(M[k],M[i])]
  cols.append(j);i+=1
  if i==len(M):break
 assert all(r[-1]==0 for r in M[i:])
 return rows[:i],cols

def solve(M,rows,cols):
 A=[[M[i][j] for j in cols]+[M[i][-1]] for i in rows];N=len(A);prev=1
 for k in range(N-1):
  if A[k][k]==0:
   i=next(i for i in range(k+1,N) if A[i][k]);A[k],A[i]=A[i],A[k]
  p=A[k][k]
  for i in range(k+1,N):
   v=A[i][k]
   for j in range(k+1,N+1):
    z=A[i][j]*p-v*A[k][j];assert z%prev==0;A[i][j]=z//prev
   A[i][k]=0
  prev=p
 x=[F(0)]*N
 for i in reversed(range(N)):x[i]=F(A[i][-1]-sum(A[i][j]*x[j] for j in range(i+1,N)),A[i][i])
 assert all(sum(r[j]*v for j,v in zip(cols,x))==r[-1] for r in M)
 return x

def den(n):return n*(n-1)*(n+1)**2*(n+2)**2*(n+3)**8

def eval_newton(coef,n,origin=2):
 # Newton forward differences, degree <= len(coef)-1
 return [sum(c[j]*comb(n-origin,k) for k,c in enumerate(coef) if k<=n-origin) for j in range(len(coef[0]))]

def build():
 rows,cols=pivots(matrix(23));assert len(cols)==59
 print('pivots',len(cols),flush=True)
 vals=[]
 for n in range(2,40):
  x=solve(matrix(n),rows,cols);vals.append([den(n)*v for v in x])
  if n%5==0:print('interpolate',n,flush=True)
 coef=[]
 while vals:
  coef.append(vals[0]);vals=[[b-a for a,b in zip(u,v)] for u,v in zip(vals,vals[1:])]
 while len(coef)>1 and not any(coef[-1]):coef.pop()
 print('numerator degree',len(coef)-1,flush=True)
 return rows,cols,coef

def verify(cols,coef):
 # matrix entries polynomial degree <= 3; bound 4 conservative. RHS degree <= 25, den degree14.
 # Thus degree <= max(degN+4,39). Check that many+1 distinct n for exact identity.
 bound=max(len(coef)-1+4,39)
 for n in range(2,bound+3):
  x=eval_newton(coef,n);M=matrix(n);assert all(sum(r[j]*v for j,v in zip(cols,x))==r[-1]*den(n) for r in M),(n,'identity')
 print('polynomial coefficient identity degree bound',bound,flush=True)
 # Upper boundary U(n,n)=0, degree at most degN+11.
 for n in range(2,len(coef)+13):
  x=eval_newton(coef,n);assert sum(v*n**sum(b[j]) for j,v in zip(cols,x) if j<d)==0
 print('upper boundary identically zero',flush=True)
 # lower flux R1(1,0)*G(1,0) = (2n-1)*(n+3)*U(1,0)*(2n)!*(2n-2)! /[(n-1)! n! (n)_4 (n-1)_4]
 # compare to H*sum P_i C_{n+i-1}^2, divide by B_n and H=(n+2)!(n+1)!(2n+3).
 # Clear denominators of degrees 13+4+14: both sides degree <= max(degN+4+4,9+4+13+14).
 def rhsratio(n):
  rat=F(1);S=F(P(n)[0])
  for i in (1,2):
   j=n+i-1;rat*=F(2*(2*j-1),j+1)**2;S+=P(n)[i]*rat
  return S
 def fluxratio(n):
  return F((2*n-1)*(n+3)*(2*n)*(2*n-1), (n+2)*(n+1)**2*(2*n+3)*n*n*(n+1)*(n+2)*(n+3)*(n-1)*n*(n+1)*(n+2))
 for n in range(2,max(len(coef)-1+8,40)+3):
  x=eval_newton(coef,n);u=sum(v for j,v in zip(cols,x) if j<d and b[j][1]==0)
  assert F(u,den(n))*fluxratio(n)==rhsratio(n),(n,'lower boundary',F(u,den(n))*fluxratio(n),rhsratio(n))
 print('lower boundary exact checks passed',flush=True)
if __name__=='__main__':
 rows,cols,coef=build();verify(cols,coef)
