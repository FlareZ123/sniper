#!/usr/bin/env python3
"""Exact bounded classification of triple clique unions through total order 72.

Analytic routes: power-of-two gcd and equal blocks. Residual QQ axis
irreducibility: SymPy 1.14.0 exact factor_list. Twelve exceptional reducible
axes: independent finite-field Rabin certificates from literal graph profiles.
"""
from math import gcd, comb
import sympy as sp

N=72
Y=sp.symbols('Y')
CERT={
 (3,15,18):(7,2,6),(3,15,36):(7,2,2),(3,15,54):(5,4,4),
 (3,18,33):(11,6,1),(3,18,51):(5,4,2),(3,33,36):(17,7,4),
 (5,25,30):(13,2,3),(6,30,36):(7,3,6),(15,18,21):(7,4,6),
 (15,18,39):(5,4,2),(15,21,36):(23,5,5),(18,21,33):(5,4,4)}
def certify(A,p,c2,c3):
 def trim(a):
  while a and a[-1]==0:a.pop()
  return a
 def mul(a,b):
  if not a or not b:return []
  z=[0]*(len(a)+len(b)-1)
  for i,x in enumerate(a):
   for j,y in enumerate(b):z[i+j]=(z[i+j]+x*y)%p
  return trim(z)
 def rem(a,b):
  a=a.copy();inv=pow(b[-1],-1,p)
  while len(a)>=len(b):
   d=len(a)-len(b);v=a[-1]*inv%p
   for i,x in enumerate(b):a[d+i]=(a[d+i]-v*x)%p
   trim(a)
  return a
 def sub(a,b):
  return trim([((a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0))%p
               for i in range(max(len(a),len(b)))])
 def pgcd(a,b):
  while b:a,b=b,rem(a,b)
  return [v*pow(a[-1],-1,p)%p for v in a] if a else []
 def powmod(a,n,f):
  z=[1]
  while n:
   if n&1:z=rem(mul(z,a),f)
   a=rem(mul(a,a),f);n//=2
  return z
 a,b,c=A;n=sum(A);f=[0]*(n+1)
 for i in range(a+1):
  for j in range(b+1):
   for k in range(c+1):
    v=comb(a,i)*comb(b,j)*comb(c,k)*pow(c2,i*j+i*k+j*k,p)*pow(c3,i*j*k,p)
    f[i+j+k]=(f[i+j+k]+v)%p
 assert len(f)==n+1 and f[-1]!=0 and f[0]==1
 ff=[v*pow(f[-1],-1,p)%p for v in f]
 div=[];h=n
 for r in range(2,n+1):
  if h%r==0:
   div.append(r)
   while h%r==0:h//=r
   if h==1:break
 need={n//r for r in div}
 x=[0,1];z=x
 for k in range(1,n+1):
  z=powmod(z,p,ff)
  if k in need:assert pgcd(ff,sub(z,x))==[1],(A,p,k)
 assert z==x,(A,p)
 return True
def main():
 assert sp.__version__=='1.14.0'
 counts={'all':0,'gcd2':0,'equal':0,'axis':0,'finite':0}
 exceptions=[]
 for a in range(1,N+1):
  for b in range(a,N+1):
   for c in range(b,N+1):
    if a+b+c>N:break
    counts['all']+=1
    d=gcd(a,gcd(b,c))
    if d&(d-1)==0:
     counts['gcd2']+=1;continue
    if a==b==c:
     counts['equal']+=1;continue
    fac=sp.factor_list(sp.Poly(Y**a+Y**b+Y**c-2,Y,domain=sp.ZZ))[1]
    if len(fac)==1 and fac[0][1]==1 and fac[0][0].degree()==c:
     counts['axis']+=1
    else:
     exceptions.append((a,b,c))
     assert (a,b,c) in CERT
     assert certify((a,b,c),*CERT[(a,b,c)])
     counts['finite']+=1
 assert exceptions==sorted(CERT)
 assert counts=={'all':10578,'gcd2':10046,'equal':19,'axis':501,'finite':12}
 print('PASS: all 10578 three-clique unions on <=72 vertices')
 print('Proof route counts:',counts)
 print('Exact finite-field certificates:',CERT)
if __name__=='__main__':main()
