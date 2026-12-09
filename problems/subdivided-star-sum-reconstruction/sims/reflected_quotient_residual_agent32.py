#!/usr/bin/env python3
"""Exact finite residual generator for the reflected-quotient theorem.
Run: python3 reflected_quotient_residual_agent32.py | ./reflected_quotient_residual_agent32
All cutoffs and filters are integer arithmetic. B=1 throughout.
"""
from math import gcd,lcm
from functools import lru_cache
import sys

@lru_cache(None)
def upper_h(i,d):
    p=2*i+d
    C=16*(i+d-2)
    a,b=13247,10000
    assert a**3-a*b*b-b**3<0 and a**3>2*b**3
    target=C**(p+1)
    lo,hi=0,3*(p+1)*((C-1).bit_length())+1
    while hi-lo>1:
        m=(lo+hi)//2
        if a**m<=target*b**m: lo=m
        else: hi=m
    return p+1+lo

def main():
    triples=cases=0
    counts={}
    maxes=[0,0,0]
    for j in range(4,256):
      for i in range(1,j-2):
        d=j-i;p=i+j
        gs=[g for g in range(3,d+1,2) if d%g==0 and (d>=3*g or g<=31)]
        if not gs:continue
        K0=(p+1)*(1+3*(16*(j-2)-1).bit_length())//p
        gs=[g for g in gs if K0>d-2*g+3 and i<g+max(K0-1,g-3) and not(d%2==0 and g<=7)]
        if not gs:continue
        H=upper_h(i,d);K=H//p
        for g in gs:
            if K<=d-2*g+3 or i>=g+max(K-1,g-3):continue
            ell=d-g+1
            hs=[]
            for h in range(p-g+3,H+1):
                k,s=divmod(h,p)
                if gcd(d,i+h)!=1:continue
                if k>=1 and k<=ell and s<=p-g+2:continue
                if s and k+1+p-s<=ell:continue
                if i>=g+max(k-1,g-3):continue
                g1=gcd(d,gcd(i-1,h+3));g2=gcd(d,gcd(2*i+1,2*h-3))
                if lcm(g1,g2,3)%g:continue
                hs.append(h)
            if hs:
                triples+=1;cases+=len(hs)
                maxes=[max(maxes[0],j),max(maxes[1],g),max(maxes[2],j+max(hs))]
                counts[g]=counts.get(g,0)+len(hs)
                print(i,d,g,len(hs),*hs)
    print(f'Generated {triples} triples, {cases} cases; max(j,g,M)={maxes}; by period {sorted(counts.items())}',file=sys.stderr)
if __name__=='__main__':main()
