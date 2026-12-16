#!/usr/bin/env python3
from math import gcd
from padded_staircase_agent50 import macro, primal, physical
from random import Random

def rows(r,s,h):
 d=s-r
 return [(1,-(2*h-2)*r,(5-2*h)*r+1),(1,d-(2*h-2)*r,(1-2*h)*r+1),(-r,-(2*h-1)*r-1,(3-2*h)*r-1),(-r,d-(2*h-1)*r-1,(-1-2*h)*r-1)]

def word(r,h,q,U):
 return [U,U-r]*(q+1)+[U-i*r for i in range(2,h)]

def main():
 R=Random(1271);M=P=H=0
 for _ in range(10000):
  r=R.randrange(1,40,2);s=R.randrange(3*r,250,2);D=r+s;d=s-r
  h=R.randrange(2,min(D//r-2,12)+1);q=R.randrange(0,10)
  U,M0,a=R.choice(rows(r,s,h));m=(M0-2*q*r)%D;Ts=word(r,h,q,U)
  expected=gcd(d,a)//2
  assert macro(r,s,m,Ts)==expected,(r,s,h,q,U,m,a,macro(r,s,m,Ts),expected)
  M+=1
  if R.randrange(8)==0 and gcd(r,s)==1:
   need=physical(r,s,Ts)[-1]+D-1;m+=max(0,(need-m+D-1)//D)*D
   assert primal(r,s,m,Ts)==expected
   P+=1;H+=expected==1
 print(f'{M} reverse macro identities; {P} direct primal checks ({H} Hamilton): PASS')
if __name__=='__main__':main()
