#!/usr/bin/env python3
"""Exact scalar, kernel and local-structure checks for the D=16 residual proof."""
from fractions import Fraction as Q
from itertools import combinations
import cone_defect_certificate8 as dc
from cone_augmented_gate8 import mod

def decode(c,n):
 A=[[0]*n for _ in range(n)]
 for b,(i,j)in enumerate(combinations(range(n),2)):
  if c>>b&1:A[i][j]=A[j][i]=1
 return A

def kernel(A,p):
 A=[list(row)for row in A];n=len(A[0]);r=0;piv=[]
 for j in range(n):
  i=next((i for i in range(r,len(A))if A[i][j]%p),None)
  if i is None:continue
  A[i],A[r]=A[r],A[i];v=pow(A[r][j]%p,-1,p);A[r]=[x*v%p for x in A[r]]
  for i in range(len(A)):
   if i!=r and A[i][j]%p:
    v=A[i][j];A[i]=[(x-v*y)%p for x,y in zip(A[i],A[r])]
  piv.append(j);r+=1
 out=[]
 for j in range(n):
  if j in piv:continue
  x=[0]*n;x[j]=1
  for i,k in enumerate(piv):x[k]=-A[i][j]%p
  out.append(x)
 return out

s=34;S=(17,19);N=(18,16);P=[(9,8),(9,10)];K=Q(305,17);p=313
R=dc.quotient(s,S,K,N,P)
m,Z,C0,C1,Lam,C,F=dc.data(s,S,K,N,P,R,0)
t=Q(1,s);q=Q(1,S[0]+1);h=2*t/(K+2);dj=(1-2*q)*(q-h/2);E=[C1[i]-C[i][0]*dj for i in range(2)]
assert m==[8,8] and F==[[8,8],[9,5]]
assert [dc.val(x,p) for x in Lam]==[0,-1]
assert [dc.val(x,p) for x in C1]==[0,-1]
assert all(dc.val(x,p)==0 for x in Z+sum(C,[])+[E[0]])
assert mod(Lam[0]/C[0][0],p)==204
assert mod(Z[1]-m[1]*C1[1]/Lam[1],p)==19
print('PASS: p=313 scalar pole forcing and all leading-row data')

def check_graphs(path):
 codes={int(line.split()[0]):list(map(int,line.split()[1:])) for line in open(path)}
 assert codes=={265234148:[17,7],220065344:[14,7],177370456:[13,7]}
 for code in codes:
    A=decode(code,8);deg=[sum(row)for row in A]
    U=kernel([[204 if i==j else A[i][j]for j in range(8)]for i in range(8)]+[[1]*8],p)
    assert len(U)==1 and all(U[0]);u=U[0]
    assert sum(u)%p==0 and all((204*u[i]+sum(A[i][j]*u[j] for j in range(8)))%p==0 for i in range(8))
    if code==220065344:
       assert deg[:2]==[1,3]
       for mask in range(256):
          if sum(u[i]for i in range(8)if mask>>i&1)%p==0:assert (mask&1)==((mask>>1)&1)
    elif code==265234148:
       assert deg==[3,3,4,4,5,5,5,5]
       K4=[v for v in combinations(range(8),4)if all(A[i][j]for i,j in combinations(v,2))]
       assert K4==[(4,5,6,7)]
       assert all(sum(A[i][j]for j in K4[0])==2 for i in range(4))
    else:
       assert deg==[3]*6+[4,4]
       assert A[6][7] and all(not(A[6][i] and A[7][i])for i in range(6))
       assert sorted(u[:6])==[141]*3+[172]*3 and u[6:]==[312,1]
       assert all((a+141*b)%p!=0 for a in [-1,1]for b in range(-3,4))
    print('PASS: local structural facts',code,deg,u)

if __name__=='__main__':
 import sys
 check_graphs(sys.argv[1])
