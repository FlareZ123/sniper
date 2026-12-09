#!/usr/bin/env python3
"""Finite residual for pure even exceptional periods 24 and 42, ternary q."""
from math import gcd
import sys

def main():
    ncases=ntriples=0;maxj=maxM=maxn=0
    for g,i0,h0 in ((24,21,8),(42,23,30)):
        count=0
        for d in range(g,256,g):
          for i in range(i0,256-d,g):
            j=i+d;p=i+j;ell=d-g+1
            H=(p+1)*(1+3*(16*(j-2)-1).bit_length());K=H//p
            if K<=d-2*g+3 or i>=g+max(K-1,g-3):continue
            hs=[]
            for h in range(h0+max(0,(p-g+3-h0+g-1)//g)*g,H+1,g):
              if gcd(d,i+h)!=1:continue
              k,s=divmod(h,p)
              if k>=1 and k<=ell and s<=p-g+2:continue
              if s and k+1+p-s<=ell:continue
              if i>=g+max(k-1,g-3):continue
              hs.append(h)
            if hs:
              ncases+=len(hs);ntriples+=1;count+=len(hs)
              maxj=max(maxj,j);maxM=max(maxM,j+hs[-1]);maxn=max(maxn,i+g-2)
              print(i,d,g,len(hs),*hs)
        print(f'period {g}: {count} cases',file=sys.stderr)
    print(f'{ntriples} triples, {ncases} cases, max j,M,n = {maxj,maxM,maxn}',file=sys.stderr)
if __name__=='__main__':main()
