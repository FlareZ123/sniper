#!/usr/bin/env python3
"""Independent discrete check of joint erosion, tail mass, and D feedback."""
from fractions import Fraction as F
from math import gcd, ceil
import argparse

def gaps(A,m):
    if not A:return [m]
    z=sorted(A);return [((y-x-1)%m) for x,y in zip(z,z[1:]+z[:1])]

def distances(p,N,m):
    A={i*p%m for i in range(N+1)}
    return [min((ell-x)%m for x in A) for ell in range(m)]

def run(limit):
    checks=0
    for q in range(2,limit+1):
      for m in range(q+2,2*q+2):
       for p in range(1,m):
        if gcd(p,m)!=1:continue
        v=pow(p,-1,m);ds=[distances(p,n,m) for n in range(2*q)]
        for z in range(m):
         for j0 in range(1,min(6,m)+1):
          for j1 in range(1,min(3,m)+1):
           A={v*i%m for i in range(j0)}|{(v*(z+i)+k)%m for i in range(j1) for k in range(q+1)}
           L=gaps(A,m);Lmax=max(L,default=0);Lsum=sum(L)
           assert Lsum<=m-q-1
           actual=[sum(ds[n][ell]>=j0 and ds[n+q][(ell-z)%m]>=j1 for ell in range(m)) for n in range(q)]
           assert actual==[sum(max(0,l-n) for l in L) for n in range(q)]
           assert sum(actual)==sum(l*(l+1)//2 for l in L)
           assert 2*sum(actual)<=Lsum*(Lmax+1)
           if Lmax:assert actual[Lmax-1]>0
           G=gaps({v*i%m for i in range(j1)},m)
           S=sum(max(0,l-q) for l in G)
           T=sum(max(0,l-q)*(max(0,l-q)+1)//2 for l in G)
           assert Lsum<=S and sum(actual)<=T
           checks+=1
    print('PASS independent erosion and feedback checks',checks)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--limit',type=int,default=8);run(p.parse_args().limit)
