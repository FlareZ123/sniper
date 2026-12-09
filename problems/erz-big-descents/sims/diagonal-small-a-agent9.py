#!/usr/bin/env python3
"""All slack d>=32 at a=3,4,5; all integers 1<=k<=4a^2.
The normalized determinant clears to a polynomial in z=d-32.
Every coefficient is checked exactly, constant strictly positive.
"""
from math import comb

def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 return c

def scale(a,s):return [s*x for x in a]

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def fall(base,m):
 p=[1]
 for i in range(m):p=mul(p,[base-i,1])
 return p

def num(a,k,d,m,o,p,s,c):
 # choose(a+j+o,2j+p) (d+s)_j / (k+d+c)_j
 N=[0]
 for j in range(m+1):
  z=mul(fall(d+s,j),fall(k+d+c-j,m-j))
  N=add(N,scale(z,comb(a+j+o,2*j+p)))
 return N

def cert(a,k,D=32):
 F=num(a,k,D,a-1,0,1,-1,-1)
 L=num(a,k,D,a-1,-1,0,1,0)
 R=num(a,k,D,a,0,0,-2,-1)
 p=scale(mul(mul([D,1],[D+1,1]),mul([k+D-a,1],mul(F,F))),k+1)
 q=scale(mul(mul([D-1,1],[k+D-a+1,1]),mul(L,R)),k)
 C=add(p,scale(q,-1))
 assert C[0]>0 and min(C)>=0,(a,k,C)
 return len(C)
if __name__=='__main__':
 cnt=0
 for a in range(3,6):
  for k in range(1,4*a*a+1):cnt+=cert(a,k)
 print('passed 200 fixed-a,k polynomials,',cnt,'coefficient checks')
