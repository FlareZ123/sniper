#!/usr/bin/env python3
"""Finite residual for full-period generic branches, ternary amplitudes.
Feed output into reflected_quotient_residual_agent32.cpp's executable.
"""
from math import gcd
import sys

def main():
    ncases=ntriples=0;maxj=maxg=maxM=maxn=0
    for branch in (1,2):
      counts=[0,0]
      for g in range(33,512,2):
        for d in (g,2*g):
          for i in range(1 if branch==1 else (g-1)//2,4096-d,g):
            j=i+d;p=i+j;ell=d-g+1
            H=(p+1)*(1+3*(16*(j-2)-1).bit_length());K=H//p
            if K<=d-2*g+3 or i>=g+max(K-1,g-3):continue
            hs=[]; h0=(-3 if branch==1 else (g+3)//2)
            for h in range(h0+max(0,(p-g+3-h0+g-1)//g)*g,H+1,g):
              if h<=p-g+2:continue
              if gcd(d,i+h)!=1:continue
              k0,s0=divmod(h,p)
              if k0>=1 and k0<=ell and s0<=p-g+2:continue
              if s0 and k0+1+p-s0<=ell:continue
              if i>=g+max(k0-1,g-3):continue
              if branch==1 and d==g and i in (1,g+1):
                  k,v=divmod((h+3)//g,(p-2)//g)
                  if g>6*k+17:continue
              if branch==2 and d==g and i in ((g-1)//2,(3*g-1)//2):
                  k,v=divmod((h-(g+3)//2)//g,(p+1)//g)
                  if g>4*k+15:continue
              hs.append(h)
            if hs:
              ncases+=len(hs);ntriples+=1;counts[0]+=1;counts[1]+=len(hs)
              maxj=max(maxj,j);maxg=max(maxg,g);maxM=max(maxM,j+hs[-1]);maxn=max(maxn,i+g-2)
              print(i,d,g,len(hs),*hs)
      print(f'branch {branch}: {counts[0]} triples, {counts[1]} cases',file=sys.stderr)
    print(f'{ntriples} triples, {ncases} cases, max j,g,M,n = {maxj,maxg,maxM,maxn}',file=sys.stderr)
if __name__=='__main__':main()
