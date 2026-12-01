#!/usr/bin/env python3
from fractions import Fraction as F
from collections import defaultdict
from math import comb
import sys
M=10**6
U=defaultdict(int)
for line in open(sys.argv[1] if len(sys.argv)>1 else '/tmp/curvature_cost.txt'):
 n,h,d,c=map(int,line.split());U[n,h]=max(U[n,h],c)
def C(n,h):return F(U[n,h],M)
A=[9985922,9940397,9213479,7778887,6688648,5199753,3832210,3369940,2914143,2543866,2194499,2021541]
R=[2267582,1931823,1658574,1380413,1255499]
def E(m):
 assert 5<=m<=25
 if m<=8:return F(4)
 if m<=11:return F(m)
 if m<=13:return F(11)
 return max(F(4),F(A[m-14],M),3+16*C(m,8),(F(R[m-17],M) if m>=17 else F(3))+22*C(m,8) if m<=21 else F(0))
def cross(n,m,h):
 rem=45;s=F(0)
 for j in range(5):
  z=min(rem,comb(4,j)*2**j);s+=z*C(n,max(h,n-m+j));rem-=z
 assert rem==0
 return s
def bound(n,b):
 h=b+1
 for j in range(2,n):assert C(n,j)>=C(n,j+1)>0
 low=3+67*C(n,h)
 miss=max(E(m)+cross(n,m,h) for m in range(5,n))
 cover=max(min(E(n),3+(d-3)*C(n,(n+3)//4))+(70-d)*C(n,h) for d in range(4,41))
 return low,miss,cover
for n,b in [(21,8),(20,9),(19,9),(18,9),(17,9)]:
 z=bound(n,b);print(n,b,[str(x*M) for x in z]);assert max(z)<n
assert bound(21,8)==tuple(F(x,M) for x in (16495944,19004837,19951319))
