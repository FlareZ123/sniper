#!/usr/bin/env python3
"""Independent exact reconstruction by numeric rational interpolation of base
orbit system; polynomial trace/kernel verification and independent control net."""
from fractions import Fraction as F
from itertools import product, permutations, combinations_with_replacement
from math import comb, lcm
from pathlib import Path
import hashlib,json,pickle,time
import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.matrices import DomainMatrix
from sympy import QQ
import numpy as np
R,t=ring('t',QQ); Z=R.zero; ONE=R.one
N=27; W=list(product(range(3),repeat=3)); wi={w:i for i,w in enumerate(W)}
IJ=list(combinations_with_replacement(range(N),2)); K=len(IJ); assert K==378
# Compute a trace class by minimum integer code of all dihedral images.
def canon(w):
 return min(v[k:]+v[:k] for v in (w,w[::-1]) for k in range(6))
CL=sorted(set(canon(w) for w in product(range(3),repeat=6)));assert len(CL)==92
ci={w:i for i,w in enumerate(CL)}; cls=[ci[canon(W[i][::-1]+W[j])] for i,j in IJ]
mult=[1+(i!=j) for i,j in IJ]; cp=[cls.index(c) for c in range(92)]
# Independent orbit construction on sorted unordered pairs.
def orb(i,j):
 return min(tuple(sorted((wi[tuple(p[k] for k in a)],wi[tuple(p[k] for k in b)]))) for p in permutations(range(3)) for a,b in ((W[i],W[j]),(W[i][::-1],W[j][::-1])))
keys=sorted(set(orb(i,j) for i,j in IJ));assert len(keys)==44
keyidx={k:i for i,k in enumerate(keys)}
OID=[keyidx[orb(i,j)] for i,j in IJ];ijidx={p:k for k,p in enumerate(IJ)}
OM=[[OID[ijidx[tuple(sorted((i,j)))]] for j in range(N)] for i in range(N)]
# Trace coefficient table via letter support, not a sampled trace polynomial.
L=[[0]*44 for _ in CL];rhsmap=[[0]*7 for _ in CL]
for k in range(K):L[cls[k]][OID[k]]+=mult[k]
for w in product(range(3),repeat=6):
 mask=sum(1<<j for j in set(w));c=ci[canon(w)]
 for i,m in enumerate((1,2,4,7,3,5,6)):
  if mask&m==mask:rhsmap[c][i]+=1 if i<4 else -1

def poly(x):return R(x)
def rhs(a):return [sum((v*x for v,x in zip(row,a)),Z) for row in rhsmap]
def trace(g):
 out=[Z]*92
 for k,x in enumerate(g):out[cls[k]]+=mult[k]*x
 return out

def full(g):
 a=[[Z]*N for _ in range(N)]
 for (i,j),q in zip(IJ,g):a[i][j]=a[j][i]=q
 return a
E=[[(-t)**w.count(j) for j in range(3)] for w in W]

def GE(g):
 a=full(g)
 return [[sum((a[i][k]*E[k][j] for k in range(N)),Z) for j in range(3)] for i in range(N)]
def ker(g):
 a=GE(g);return [[sum((E[k][i]*a[k][j] for k in range(N)),Z) for j in range(3)] for i in range(3)]

def base():
 # Only the specified free variables are imported. Independent exact row selection.
 piv=[4,15,19,30,31,3,33,8,28,24,14,12,37,1,42,26,13,25,23,35,43,18,29,27,16,36,41,11,0,22]
 free=sorted(set(range(44))-set(piv));fv=[QQ(x,10000) for x in [766,5678,13363,-28183,14416,120726,20292,12203,-20999,65034,34230,15890,9385,60781]]
 LL=[[poly(x) for x in row] for row in L]
 for i in range(N):
  row=[Z]*44
  for j in range(N):row[OM[i][j]]+=E[j][0]
  LL.append(row)
 D0=8*t*(t-2)**6*(t+1)*(t*t-t+1)*(t**4-t**3+t*t-t+1)
 AN=32-(1-t)**5;AD=1+t**5
 aN=(D0*AN).exquo(AD);vN=(aN*t**5+2*D0*(1-t)**5).exquo((2-t)**5)
 rr=rhs([aN,aN,aN,vN,D0,D0,D0])+[Z]*N
 r=[v-sum((row[i]*q*D0 for i,q in zip(free,fv)),Z) for v,row in zip(rr,LL)]
 def ev(p,x):return p.evaluate(t,x)
 def matrix_at(x):return [[ev(row[i],x) for i in piv] for row in LL]
 A=sp.Matrix(matrix_at(3));_,rows=A.T.rref();assert len(rows)==30
 print('independently selected rows',rows,flush=True)
 n=22;start=3;ys=[]
 for x in range(start,start+n):
  a=matrix_at(x);mat=sp.Matrix([a[i] for i in rows]);v=sp.Matrix([ev(r[i],x) for i in rows])
  dm=DomainMatrix.from_Matrix(mat).convert_to(QQ); sol=dm.inv().matmul(DomainMatrix.from_Matrix(v).convert_to(QQ)).to_Matrix()
  q=[QQ.convert(x) for x in sol];assert all(sum(a[i][j]*q[j] for j in range(30))==ev(r[i],x) for i in range(len(LL)))
  ys.append(q)
 p=[Z]*30;basis=ONE;diff=ys
 for k in range(n):
  for i,q in enumerate(diff[0]):p[i]+=basis*q
  if len(diff)==1:break
  diff=[[b-a for a,b in zip(u,v)] for u,v in zip(diff,diff[1:])];basis=basis*(t-start-k)*QQ(1,k+1)
 g=[Z]*44
 for i,j in enumerate(piv):g[j]=p[i]
 for i,j in enumerate(free):g[j]=D0*fv[i]
 assert all(sum((u*v for u,v in zip(row,g)),Z)==q for row,q in zip(LL,rr))
 g=[g[j] for j in OID];assert trace(g)==rr[:92];assert all(x==Z for row in GE(g) for x in row)
 print('base exact by interpolation: max degree',max(x.degree() for x in g if x),flush=True)
 return D0,g

PAIRS=[(0,1),(0,2),(1,2)]
D=[]
for j in (29,329,133):
 i=cp[cls[j]];assert i!=j;v=[Z]*K;v[j]=poly(mult[i]);v[i]=poly(-mult[j]);assert trace(v)==[Z]*92;D.append(v)
DK=[ker(v) for v in D];O=[[DK[j][a][b] for j in range(3)] for a,b in PAIRS]
def det3(a):return sum((a[0][j]*(a[1][(j+1)%3]*a[2][(j+2)%3]-a[1][(j+2)%3]*a[2][(j+1)%3]) for j in range(3)),Z)
det=det3(O);assert det==8*(t+1)**6*(t**3-2*t*t+t+1)*(3*t**3-4*t*t+t-1)
DO=-det
# Cramer's rule, each correction multiplied by -det O.
def correct(template,target_trace,den,target_kernel):
 g=[x*den for x in template];old=trace(g)
 for i,k in enumerate(cp):g[k]+=(target_trace[i]-old[i])*QQ(1,mult[k])
 kk=ker(g);rhs0=[target_kernel[a][b]*den-kk[a][b] for a,b in PAIRS]
 corr=[]
 for j in range(3):corr.append(-det3([[rhs0[i] if l==j else O[i][l] for l in range(3)] for i in range(3)]))
 h=[g[k]*DO+sum((corr[j]*D[j][k] for j in range(3)),Z) for k in range(K)]
 assert trace(h)==[x*DO for x in target_trace]
 assert ker(h)==[[x*den*DO for x in row] for row in target_kernel]
 return h

def coeffs(samples):return [samples[0],[-3*x+4*y-z for x,y,z in zip(*samples)],[2*x-4*y+2*z for x,y,z in zip(*samples)]]
def build(path):
 b=Path(path).read_bytes();assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()=='9e8c23dd10d635ac67f7b3002fe0497d279882e5';data=json.loads(b);scale=data['scale'];assert scale==10**8
 D0,G0=base();h=(1-t)**6;B=64-h;C=64+2*h;lam=t**6-1
 g1=[[poly(QQ(x,scale)) for x in row] for row in data['G1']];g1=[g1[0],[b-a for a,b in zip(*g1)]]
 g2=coeffs([[poly(QQ(x,scale)) for x in row] for row in data['G2']]);ms=coeffs([[poly(QQ(x,scale)) for row in a for x in row] for a in data['M']]);ms=[[a[i*3:i*3+3] for i in range(3)] for a in ms]
 z0=[poly(QQ(1,3)),poly(QQ(1,3)),poly(QQ(-2,3))];z1=[poly(QQ(1,3)),poly(QQ(-2,3)),poly(QQ(1,3))]
 zeros=[[Z]*3 for _ in range(3)]
 G1=[];G2=[]
 for g,z in zip(g1,(z0,z1)):
  r=rhs([-B*x for x in z]+[Z]+[-lam*x for x in z[::-1]])
  G1.append(correct(g,r,B,zeros))
 for g,m in zip(g2,ms):
  tr=sum((m[i][i] for i in range(3)),Z);dn=[-C*m[i][i]+h*tr for i in range(3)]
  G2.append(correct(g,rhs([Z]*4+dn[::-1]),B*C,m))
 print('all first/second coefficient trace and kernel identities exact',flush=True)
 G0=[x*B*C*DO for x in G0];G1=[[x*D0*C for x in g] for g in G1]+[[Z]*K];G2=[[x*D0 for x in g] for g in G2];den=D0*B*C*DO
 bad=[wi[(0,1,1)],wi[(1,2,2)],wi[(2,0,0)]];keep=[i for i in range(N) if i not in bad];assert det3([E[i] for i in bad])==(t+1)**2*(t*t-t+1)**2
 H=[[[Z]*K for _ in range(3)] for _ in range(3)]
 for k,(a,b) in enumerate(IJ):
  for i in range(3):
   if b<3:H[i][0][k]=ms[i][a][b]*den
   elif a<3:
    j=keep[b-3]
    for q,g in enumerate((G1[i],G2[i])):H[i][q][k]=sum((E[l][a]*g[ijidx[tuple(sorted((l,j)))]] for l in range(N)),Z)
   else:
    j=ijidx[tuple(sorted((keep[a-3],keep[b-3])))];H[i][0][k]=G0[j] if i==0 else Z;H[i][1][k]=G1[i][j];H[i][2][k]=G2[i][j]
   factor=(20 if a<3 else 1)*(20 if b<3 else 1)
   for q in range(3):H[i][q][k]*=factor
 degree=max(x.degree() for a in H for b in a for x in b if x)
 assert degree<=45
 print('scaled congruence exact t-degree',degree,flush=True)
 D=lcm(*(int(v.denominator) for a in H for b in a for x in b for v in x.values()))
 arr=np.zeros((degree+1,3,3,K),dtype=object)
 for i,a in enumerate(H):
  for j,b in enumerate(a):
   for k,x in enumerate(b):
    for (p,),v in x.items():arr[p,i,j,k]=int(v*D)
 return arr,D
if __name__=='__main__':
 import sys
 arr,D=build(sys.argv[1])
 print('PASS exact independent reconstruction',arr.shape,'denominator',D,flush=True)
