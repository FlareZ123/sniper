#!/usr/bin/env python3
"""Exact reciprocal-distance certificates for two mixed-harmonic p=16 classes."""
from fractions import Fraction as F
from math import comb
m=8;n=m+1;d=[F(comb(m,i),2**m) for i in range(n)];c=sum(x*x for x in d)
pairs=[(i,j) for i in range(n) for j in range(i+1,n) if (i,j)<=(m-j,m-i)]
CASES={
 (2,3,6,7,8):[1612,1963,1214,1956,1115,1971,910,980,273,100,267,172,267,513,136,7,135,7,133,17],
 (2,5,6,7,8):[1580,2784,1195,2783,1096,2784,910,980,551,92,551,160,551,470,429,8,429,8,429,18],
}

def check(H,nums):
 assert len(nums)==len(pairs)
 X=[[F(0)]*n for _ in range(n)]
 for (i,j),v in zip(pairs,nums):
  X[i][j]=X[j][i]=X[m-j][m-i]=X[m-i][m-j]=F(v,1000)
 S=[[(d[i]+d[j])/(2*c) for j in range(n)] for i in range(n)]
 T=[[1/(S[i][j]+X[i][j]) for j in range(n)] for i in range(n)]
 for h in H:
  W=sum(d[i]*d[i+h] for i in range(n-h))
  a=1-sum(d[i]*d[i+h]*T[i][i+h] for i in range(n-h))/W
  for i in range(n-h):T[i][i+h]+=a;T[i+h][i]=T[i][i+h]
  assert sum(d[i]*d[i+h]*T[i][i+h] for i in range(n-h))==W
 assert all(T[i][j]>0 for i in range(n) for j in range(n))
 assert all(T[i][i]==c/d[i] for i in range(n))
 X=[[1/T[i][j]-S[i][j] for j in range(n)] for i in range(n)]
 assert all(X[i][i]==0 for i in range(n))
 assert all(X[i][j]==X[j][i] and X[i][j]>0 for i in range(n) for j in range(i+1,n))
 G=[[(X[0][i]+X[0][j]-X[i][j])/2 for j in range(1,n)] for i in range(1,n)]
 assert all(G[i][i]+G[j][j]-2*G[i][j]==X[i+1][j+1] for i in range(m) for j in range(m))
 assert all(G[i][i]==X[0][i+1] for i in range(m))
 piv=[]
 for i in range(m):
  p=G[i][i];assert p>F(4,1000);piv.append(p)
  for j in range(i+1,m):
   for k in range(i+1,m):G[j][k]-=G[j][i]*G[i][k]/p
 print('PASS H=',H,': exact lag identities;',len(piv),'LDL pivots > 1/250')
 return T

if __name__=='__main__':
 for H,nums in CASES.items():check(H,nums)
