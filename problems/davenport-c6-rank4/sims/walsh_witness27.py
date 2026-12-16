#!/usr/bin/env python3
# Generate exact F5 linear-combination certificates for the literal Walsh equations.
import itertools as it
import numpy as np
from rank2_basis27 import solve
chi=lambda a,b: 1 if (a&b).bit_count()%2==0 else -1
ell=lambda d,i:int(i not in (0,d))
idx=lambda d,s:0 if s==0 else next(i for i in range(1,4) if i!=d)
P=list(it.combinations_with_replacement(range(4),2)); C=list(it.product(range(4),repeat=3))
W=[];V=[]
for i,j in it.product(range(4),repeat=2):W.append([chi(i,a)*chi(j,b)*chi(i^j,c) for a,b,c in C]+[1])
for j,k in it.product(range(4),repeat=2):W.append([sum(chi(h,a)*chi(j^h,b)*chi(k^h,c) for h in range(4)) for a,b,c in C]+[2])
for j,k in it.product(range(4),repeat=2):V.append([int((a,b,c)==(k^j,j,k)) for a,b,c in C]+[3 if j==k==0 else 0])
for j,k in it.product(range(4),repeat=2):V.append([sum((a,b,c)==(h,j^h,k^h) for h in range(4)) for a,b,c in C]+[int(j==k==0)])
D=list(it.product(range(2),range(4),P));G=[];R=[]
def pair(i,j,u,v):return chi(i,u)*chi(j,v)+(chi(i,v)*chi(j,u) if u!=v else 0)
for d,s,k in it.product(range(1,4),range(2),range(4)):
 i=idx(d,s);j=idx(d,1^s^ell(d,k));G.append([chi(k,h)*pair(i,i^d,u,v) if a==0 else chi(k^d,h)*pair(j,j^d,u,v) for a,h,(u,v) in D]+[1])
for j,k in it.product(range(1,4),range(4)):
 R.append([int(h==k and u==v)*(int(u==(k^j))-int(u==k) if a==0 else int(u==j)-int(u==0)) for a,h,(u,v) in D]+[4 if k==0 else 0])
for e,k in it.product(range(1,4),range(4)):
 d=next(i for i in range(1,4) if chi(e,i)==1);l,m=[i for i in range(1,4) if i!=e]
 R.append([(int((u,v)==(0,e))-int((u,v)==(l,m)))*(int(h==k) if a==0 else -chi(k,d)*int(h==(k^e))) for a,h,(u,v) in D]+[0])
def cert(A,B):
 A=np.array(A,dtype=np.int16)%5;B=np.array(B,dtype=np.int16)%5;out=[]
 for b in B:
  s=solve(A.T,b,len(A));assert s is not None
  x=s[0];assert np.array_equal(x@A%5,b);out.append(sum(int(v)*5**i for i,v in enumerate(x)))
 return out
print('W',cert(W,V));print('QR',cert(G,R))
