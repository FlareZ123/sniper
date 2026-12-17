#!/usr/bin/env python3
"""Exact residual factor search for rooted spiders: a long arm + b single leaves.
The root-to-branch spine has k vertices (including branch vertex), long arm r.
All polynomial coefficients are integers. No approximate factorization.
"""
from fractions import Fraction as F
from math import comb,prod,gcd
import argparse, sympy as sp
from factors import mul

def power(a,n):
 b=[1]
 for _ in range(n):b=mul(a,b)
 return b

def residual(k,r,b):
 assert k>=1 and r>=b>=1
 # numerator G_T+leaves(k,z) over (k+1)...(k+r+b).
 # shared factors k+b+z,...,k+r-1+z removed.
 a=[0]*(2*b+1)
 for j in range(b+1):
  scale=comb(b,j)*prod(range(k,k+j))*prod(range(k+r+j+1,k+r+b+1))
  term=power([1,-1],j)
  for i in list(range(j,b))+list(range(r,r+j)):
   term=mul(term,[k+i,1])
  for i,v in enumerate(term):a[b-j+i]+=v*scale
 assert a[-1]>0
 return tuple(a)

def primitive(a):
 g=gcd(*a);return tuple(v//g for v in a)

def y_parameters(a):
 if len(a)!=3 or a[1]<=0 or a[0]<=0:return None
 x=F(a[1],2*a[2]);s=F(2*a[0],a[1]);k=x*(s+1)/(x+1);r=s-k
 if k.denominator==r.denominator==1 and k>=1 and r>=1:
  return int(k),int(r)
 return None

def main():
 p=argparse.ArgumentParser();p.add_argument('--bound',type=int,default=80);p.add_argument('--leaves',type=int,default=2);p.add_argument('--from-k',type=int,default=1);args=p.parse_args()
 b=args.leaves;seen={};n=0;reducible=0;y=0
 for k in range(args.from_k,args.bound+1):
  for r in range(b,args.bound+1):
   a=residual(k,r,b);n+=1
   fs=sp.Poly.from_list(a[::-1],gens=sp.Symbol('z'),domain=sp.ZZ).factor_list()[1]
   if len(fs)>1 or fs[0][1]>1:
    reducible+=1
    pp=[(tuple(map(int,f.all_coeffs()[::-1])),m) for f,m in fs]
    ys=[(y_parameters(f),m) for f,m in pp if y_parameters(f)]
    if ys:
     y+=1;print('Y factor',k,r,b,pp,ys,flush=True)
    if all(y_parameters(f) is not None or len(f)==2 for f,m in pp):print('POTENTIAL forest relation',k,r,b,pp,flush=True)
   pp=primitive(a)
   if pp in seen:print('EQUAL residual',k,r,b,seen[pp],pp,flush=True)
   seen[pp]=k,r
  if k%10==0:print('k',k,'tested',n,'reducible',reducible,'with Y factor',y,flush=True)
 print('done',n,reducible,y)
if __name__=='__main__':main()
