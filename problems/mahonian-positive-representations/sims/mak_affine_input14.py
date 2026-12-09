"""Exact generator for mak_affine_gate14.cpp. Run without -O or -DNDEBUG.
Usage: python mak_affine_input14.py 2040 1944 [max permutation order] | ./mak_affine_gate14
Both endpoints inclusive; shells are multiples of 24. Uses the pinned A7/A14
moment and feature routines.
"""
import itertools as it
import sympy as sp
import numpy as np
from mak_macro_bound_agent7 import build,PIV,features
N,As,bs,G,b=build()
Q=[*As[:4],As[4]-As[3],G];B=[*bs[:4],bs[4]-bs[3],b]
D=10**6;ell=[90778,-34165,318192,-236333,311022,859627]
P=sum((l*q for l,q in zip(ell,Q)),sp.zeros(32))-D*G
c=sum((l*b for l,b in zip(ell,B)),sp.zeros(32,1))
L,T=P.LDLdecomposition(hermitian=False)
assert P==L*T*L.T and all(T[i,i]>0 for i in range(32))
Z=P.inv();h=Z*c;C=(c.T*h)[0]/D
forms=[set(),set()]
for order in it.permutations(range(4)):
 for cut in range(5):
  for k in (0,1):
   def word(m):
    e=[i if i<cut else i+m for i in order]
    mid=list(range(cut,cut+m))[::1 if k==0 else -1]
    return e[:2]+mid+e[2:]
   f=features(word(4))-features(word(3));r=sp.Matrix(1,34,list(map(int,f[PIV])))*N;s=int(f[50])
   if k:r=-r;s=7-s
   forms[k].add(tuple([s,*r]))
assert list(map(len,forms))==[54,54]
slopes=[tuple(map(int,row)) for f in forms for row in sorted(f)]
R=sp.Matrix([x[1:] for x in slopes]);s=sp.Matrix([x[0] for x in slopes])
qr=-2*b.T;S=qr.col_join(R);KK=D*S*Z*S.T;vv=sp.Matrix([0,*s])-S*h
kk=KK[0,0];assert kk>0
K2=KK[1:,1:]-KK[1:,0]*KK[0,1:]/kk
pairs=[]
for i in range(54):
 for j in range(54,108):
  a,d0,bb=K2[i,i],K2[j,j],K2[i,j];det=a*d0-bb*bb
  assert a>0 and d0>0 and det>0
  pairs.append((i,j,a,d0,bb,det))
def keep_pairs(q):
 w0=q-vv[0];rr=C-q-w0*w0/kk
 w=vv[1:,:]+KK[1:,0]*w0/kk
 keep=[]
 for i,j,a,d0,bb,det in pairs:
  u,v0=w[i],w[j];cost=(d0*u*u-2*bb*u*v0+a*v0*v0)/det
  if cost<=rr:keep.append((cost,i,j))
 return keep
from math import lcm
import sys
start,stop=map(int,sys.argv[1:3]);nmax=int(sys.argv[3]) if len(sys.argv)>3 else 6
assert 4<=nmax<=7 and 0<stop<=start<=2040 and start%24==stop%24==0
INF=10**9;F=[];groups=[]
for n in range(4,nmax+1):
 first=len(F);m=n*(n-1)//2
 for w in it.permutations(range(n)):
  f=features(w);r=list(map(int,sp.Matrix(1,34,list(map(int,f[PIV])))*N));F.append((int(f[50]),0,m,r))
 p=np.array([1])
 for k in range(1,n+1):p=np.convolve(p,np.ones(k,dtype=int))
 groups.append([first,len(F),m,*p.tolist()])
slope0=len(F)
for r in slopes:F.append((r[0],0,INF,r[1:]))
for k in range(32):F.append((0,-INF,INF,[int(j==k) for j in range(32)]))
# All six equations and first differences of successive A_n.
q0=[*Q,*[Q[i+1]-Q[i] for i in range(3)]];b0=[*B,*[B[i+1]-B[i] for i in range(3)]]
flags=[1]*4+[0,1]+[0]*3
# Exact independent check that G is positive semidefinite by a Gram reduction.
rg,piv=G.rref();J=list(piv);K=G.extract(J,J);L0,T0=K.LDLdecomposition(hermitian=False)
assert K==L0*T0*L0.T and all(T0[i,i]>0 for i in range(len(J)))
assert G==G[:,J]*K.inv()*G[J,:]
for a in q0:assert a==a.T and all(t.q==1 for t in a)
# No artificial INF clipping or long overflow: bound every affine row
# on the entire q>=0 ellipsoid; even aggregate coefficients fit int64.
V=D*Z
for off,_,__,r in F:
 row=sp.Matrix(1,32,list(r));m=abs(off-(row*h)[0]);v0=(row*V*row.T)[0]
 assert m<INF and v0>=0 and (INF-m)**2>C*v0
maxaggregate=max(sum(abs(f[3][j]) for f in F) for j in range(32))
assert maxaggregate<10**8 and maxaggregate**2<2**63
assert sum(abs(f[0]) for f in F)<10**8
assert max(abs(int(t)) for a in [*q0,*b0] for t in a)<10**8

def outrow(f):
 s,l,h,r=f;p=[(i,a) for i,a in enumerate(r) if a];print(s,l,h,len(p),*(v for t in p for v in t))
print(len(F),len(groups),len(q0))
for f in F:outrow(f)
for g in groups:print(*g)
for flag,a,b1 in zip(flags,q0,b0):print(flag,*a,*b1)
outrow((0,-INF,INF,list(qr)))
V=D*Z;center=-h
for q in range(start,stop-1,-24):
 keep=keep_pairs(q);rem=C-q;dd=lcm(*(int(x.q) for x in [*V,*center,rem]));print(q,len(keep));print(*(int(t*dd) for t in [*V,*center,rem]),dd)
 for _,i,j in sorted(keep,reverse=True):print(slope0+i,slope0+j)
print(0,0)
