#!/usr/bin/env python3
"""Finite residual for the overlapping generic support (gcd(g1,g2)=3, both >3)."""
from math import gcd,lcm
from collections import defaultdict
import sys

def main():
    groups=defaultdict(list);maxr=maxj=maxM=maxn=0
    for j in range(4,256):
      for i in range(1,j-2):
        d=j-i;p=i+j
        # Both periods are >3, odd multiples of 3; their lcm is >=45.
        if d<45 or d%3 or (i-1)%3:continue
        H=(p+1)*(1+3*(16*(j-2)-1).bit_length());K=H//p
        if 3*K<=d-27:continue
        for h in range(1,H+1):
          if h%3 or gcd(d,i+h)!=1:continue
          g1=gcd(d,gcd(i-1,h+3));g2=gcd(d,gcd(2*i+1,2*h-3))
          if g1<=3 or g2<=3 or gcd(g1,g2)!=3:continue
          r=g1+g2-3;ell=d-r+1
          k,s=divmod(h,p)
          if h<=p-r+2:continue
          if k>=1 and k<=ell and s<=p-r+2:continue
          if s and k+1+p-s<=ell:continue
          if i>=r+max(k-1,r-3):continue
          g=lcm(g1,g2)
          groups[i,d,g].append(h)
          maxr=max(maxr,r);maxj=max(maxj,j);maxM=max(maxM,j+h);maxn=max(maxn,i+g-2)
    for (i,d,g),hs in sorted(groups.items()):print(i,d,g,len(hs),*hs)
    print(f'{len(groups)} triples, {sum(map(len,groups.values()))} cases, max r,j,M,n={maxr,maxj,maxM,maxn}',file=sys.stderr)
if __name__=='__main__':main()
