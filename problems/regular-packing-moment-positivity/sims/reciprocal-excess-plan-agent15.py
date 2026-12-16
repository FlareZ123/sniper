#!/usr/bin/env python3
"""Generate the exact integer polynomial certificate plan; requires sympy."""
import sys,itertools,math
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
m=int(sys.argv[1]);K=int(sys.argv[2])
R,*vs=ring('a '+ ' '.join(f'd{i}' for i in range(1,m+1)),ZZ)
a,*ds=vs
c=[R.one]
for d in ds:c.append(c[-1]+d)
Q={};P={}
for i in range(m+1):
 for j in range(m+1):
  if i==j:continue
  x,y=c[j],c[i];N=y+a*x;L=1+a;B=1+3*a+3*a*a;A=1+3*a
  q=y*y+A*y*x+B*x*x
  q1=2*y+A*(x+y)+2*B*x;q2=1+A+B
  z=[N,q1*N-L*q]
  for k in range(2,K+1):z.append(q1*z[-1]-q2*q*z[-2])
  Q[i,j]=q;P[i,j]=z
def comp(k,n):
 if n==1:yield (k,);return
 for i in range(k+1):
  for a in comp(k-i,n-1):yield (i,)+a
def deg(f):return tuple(max(t[i] for t in f) for i in range(m+1))
def l1(f):return sum(abs(int(v)) for v in f.values())
D=[0]*(m+1);L=0
for j in range(m+1):
 inds=[i for i in range(m+1) if i!=j]
 fixed=[(Q[i,jj],K+1) for i,jj in Q if jj!=j]+[(c[jj]-c[i],1) for jj in inds for i in inds if i<jj]
 for ks in comp(K,m):
  fs=fixed+[(P[i,j][k],1) for i,k in zip(inds,ks)]+[(Q[i,j],K-k) for i,k in zip(inds,ks)]
  ds=[0]*(m+1);l=1
  for f,k in fs:
   for idx,d in enumerate(deg(f)):ds[idx]+=d*k
   l*=l1(f)**k
  D=[max(d,e) for d,e in zip(D,ds)];L+=l
bits=((L.bit_length()+2+63)//64)*64
assert 2*L<1<<bits
print('D',D,'bits',bits,'L bit length',L.bit_length(),'slots',math.prod(d+1 for d in D),file=sys.stderr)
F=[];idx={}
def get(f):
 key=tuple(sorted(f.items()))
 if key not in idx:idx[key]=len(F);F.append(f)
 return idx[key]
G=[]
for j in range(m+1):
 inds=[i for i in range(m+1) if i!=j]
 fixed=[(get(Q[i,jj]),K+1) for i,jj in Q if jj!=j]+[(get(c[jj]-c[i]),1) for jj in inds for i in inds if i<jj]
 dynamic=[]
 for ks in comp(K,m):
  dynamic.append([(get(P[i,j][k]),1) for i,k in zip(inds,ks)]+[(get(Q[i,j]),K-k) for i,k in zip(inds,ks) if k<K])
 G.append((fixed,dynamic))
print(m+1,bits,*[d+1 for d in D]);print(len(F))
for p in F:
 print(len(p))
 for d,v in p.items():print(*d,v)
print(len(G))
for fixed,dynamic in G:
 print(len(fixed))
 for i,k in fixed:print(i,k)
 print(len(dynamic))
 for d in dynamic:
  print(len(d))
  for i,k in d:print(i,k)
