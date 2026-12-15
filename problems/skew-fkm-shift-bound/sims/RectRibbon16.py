#!/usr/bin/env python3
"""All-order sharp height cap for two-row single-overlap skew shapes."""
from fractions import Fraction as F
from math import comb, factorial, prod
from RectCore16 import bern,constant_carry,verify_words,mul
from RectFinite16 import both_carry

def rising_poly(a,n):
 p=[1]
 for k in range(a,a+n):p=mul(p,[k,1])
 return p

def quotient(m,M):
 p=[comb(M+m,m)*a for a in rising_poly(0,m)]
 q=mul([-1,1],rising_poly(M,m-1))
 return [a-b for a,b in zip(p,q)]

def elementary(xs):
 p=[F(1)]
 for x in xs:p=mul(p,[1,x])
 return p

def budget(m,M):
 K=M-1+(M==m and m%2==1);p=quotient(m,M);v=bern(p,K);den=K**m
 A=factorial(m-1);C=comb(M+m,m);B=prod(range(M,M+m-1))
 R=F(C*A,B);alpha=[F(K-i,i) for i in range(1,m)];beta=[F(M+j-K,M+j) for j in range(m-1)]
 a=elementary(alpha);b=elementary(beta)
 assert R==F((M+m)*(M+m-1),M*m)
 assert R>=4-F(2,m)
 J=m-1 if M==m and m%2==0 else m
 for j in range(1,J+1):
  assert b[j-1]<=a[j-1]
  assert F(v[j])>=F(3,5)*C*K*A*a[j-1]
 assert v[0]==B
 if J==m-1:
  assert all(v[j]>=(m-1)*(K+1)*den for j in range(1,m))
  assert min(v[0],v[m])>=(K-1)**((m+1)//2+1)
  assert v[m]==M*A
  return 'both',p,K
 assert all(v[j]>=m*K*den for j in range(2,m+1))
 assert 4*K*p[1]-4*m*p[0]>=9*K**m
 return 'constant',p,K

def main():
 for m in (21,22):
  assert F(19,10)**(m+1)>=F(5*m*m,3)**2
  assert F(3,2)**(m+1)>=F(5*m*m,3*(m-1))**2
  assert 4*F(4,3)**(m+1)>=F(5*m*m,3*(m-1))**2
  assert 16*F(5,4)**(m+1)>=F(5*m*m,3*(m-1))**2
  assert 2**m>=F(5*m*m,3)**2
 n=coords=certs=words=0
 for m in range(21,101):
  for M in sorted({m,m+1,m+2,2*m-1,2*m,2*m+1,3*m-1,3*m,4*m-1,4*m,4*m+1,m*m//2,m*m,16*m*m+1}):
   mode,p,K=budget(m,M);n+=1;coords+=m
   if m in (21,22,25,30,40) and M in (m,m+1,2*m,4*m,m*m):
    W=(both_carry if mode=='both' else constant_carry)(p,K)
    assert W is not None
    verify_words(p,K,W);certs+=1;words+=len(W)
 print('parameter cases',n,'endpoint margins',coords,'exact word certificates',certs,'compressed words',words)
if __name__=='__main__':main()
