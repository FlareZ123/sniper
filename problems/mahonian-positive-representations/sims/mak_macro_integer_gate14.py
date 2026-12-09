"""Exact high-shell exclusion for the full narrow MAK correction class.
Floating-point arithmetic is used ONLY to choose which exact test to try.
Run without Python -O (assertions are part of the certificate).
"""
import itertools as it
from functools import reduce
from math import gcd,isqrt,lcm
import numpy as np
import sympy as sp
from mak_macro_bound_agent7 import build,PIV,features

N,As,bs,G,b=build()
Q=[*As[:4],As[4]-As[3],G];B=[*bs[:4],bs[4]-bs[3],b]
D=10**6;ell=[90778,-34165,318192,-236333,311022,859627]
P=sum((l*q for l,q in zip(ell,Q)),sp.zeros(32))-D*G
c=sum((l*b for l,b in zip(ell,B)),sp.zeros(32,1))
L,T=P.LDLdecomposition(hermitian=False)
assert P==L*T*L.T and all(T[i,i]>0 for i in range(32))
Z=P.inv();h=Z*c;C=(c.T*h)[0]/D
# literal integral score and homogeneous slope forms: offset then 32 coefficients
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
K=D*R*Z*R.T;v=s-R*h
qmin=2064
pairs=[];maxval=0
for i in range(54):
 for j in range(54,108):
  a,d,b=K[i,i],K[j,j],K[i,j];u,w=v[i],v[j];det=a*d-b*b;assert det>0
  bd=C-(d*u*u-2*b*u*w+a*w*w)/det
  maxval=max(maxval,bd)
  if bd>=qmin:pairs.append((bd,i,j))
assert maxval<2136 and len(pairs)==74
# represent an ellipsoid slice by (covariance numerator A, center b,
# squared radius c, common positive denominator d).
V=D*Z;center=-h;rem=C-qmin
d=lcm(*(int(x.q) for x in [*V,*center,rem]))
A=np.array([[int(t*d) for t in V.row(i)] for i in range(32)],dtype=object)
bb=np.array([int(t*d) for t in center],dtype=object)
root=(A,bb,int(rem*d),d)
F=[]
for n in (4,5):
 for w in it.permutations(range(n)):
  f=features(w);F.append([int(f[50]),*map(int,sp.Matrix(1,34,list(map(int,f[PIV])))*N)])
F=np.array([*F,*slopes,*np.column_stack([np.zeros(32,dtype=int),np.eye(32,dtype=int)]).tolist()],dtype=object)
rows=F[:,1:];ss=F[:,0];Af=rows.astype(float);sf=ss.astype(float)
mn=np.r_[np.zeros(252),np.full(32,-np.inf)];mx=np.r_[np.full(24,6),np.full(120,10),np.full(140,np.inf)]
hist=[]
for n in (4,5):
 p=np.array([1])
 for k in range(1,n+1):p=np.convolve(p,np.ones(k,dtype=int))
 hist.append(np.repeat(np.arange(len(p)),p))

def condition(st,row,value,off):
 A,b,c,d=st;a=A@row;v=int(row@a);w=(int(value)-int(off))*d-int(row@b)
 if v==0:return st if w==0 else None
 assert v>0
 C1=c*v-w*w
 if C1<0:return None
 A1=A*v-np.outer(a,a);b1=b*v+a*w;D1=d*v
 g=reduce(gcd,A1.ravel(),reduce(gcd,b1,gcd(D1,C1)))
 return A1//g,b1//g,C1//g,D1//g

def bounds(st,k):
 A,b,c,d=st;row=rows[k];v=int(row@(A@row));assert v>=0
 w=int(ss[k])*d+int(row@b);z=isqrt(c*v);lo=-((z-w)//d);hi=(w+z)//d
 if k<252:lo=max(lo,0)
 if k<24:hi=min(hi,6)
 elif k<144:hi=min(hi,10)
 return lo,hi,v

nodes=checks=hprune=fprune=leaves=depthmax=0
Q0=[np.array(x,dtype=object) for x in Q];B0=[np.array(x,dtype=object).ravel() for x in B];G0=np.array(G,dtype=object)

def recur(st,depth):
 global nodes,checks,hprune,fprune,leaves,depthmax
 if st is None:return True
 nodes+=1;depthmax=max(depthmax,depth)
 A,b,c,d=st;assert c>=0 and d>0
 # Approximate intervals only suggest exact witnesses and branching rows.
 VA=np.array([int(t)/d for t in A.ravel()]).reshape((32,32));xb=np.array([int(t)/d for t in b])
 m=sf+Af@xb;var=np.einsum('ij,ij->i',Af@VA,Af)
 rad=np.sqrt(np.maximum(0,(c/d)*var));lo=np.maximum(np.ceil(m-rad-1e-6),mn);hi=np.minimum(np.floor(m+rad+1e-6),mx)
 cache={}
 def get(k):
  global checks
  if k not in cache:cache[k]=bounds(st,k);checks+=1
  return cache[k]
 for k in np.flatnonzero(lo>hi):
  l,u,_=get(int(k))
  if l>u:fprune+=1;return True
 for (a0,b0),target in zip([(0,24),(24,144)],hist):
  for sign,approx in [(1,lo),(-1,hi)]:
   bad=np.flatnonzero(sign*(np.sort(approx[a0:b0])-target)>0)
   if len(bad):
    j=int(bad[0]);w=int(target[j]);inds=np.flatnonzero(sign*(approx[a0:b0]-w)>0)+a0
    need=b0-a0-j if sign==1 else j+1;count=0
    for k in inds:
     l,u,_=get(int(k));count+=l>w if sign==1 else u<w
     if count>=need:hprune+=1;return True
 # Every actual split is on a positive-variance integral form, and every
 # exact integer in its interval is visited. Coordinates ensure spanning.
 num=hi-lo+1;num[var<1e-12]=np.inf
 k=None
 for i in np.lexsort((var,num)):
  l,u,v=get(int(i))
  if l>u:return True
  if v>0:k=int(i);break
 if k is None:
  leaves+=1
  if any(int(bi)%d for bi in b):return True
  x=np.array([int(bi)//d for bi in b],dtype=object);q=int(x@G0@x)
  if q<qmin or q%24:return True
  if any(int(x@qm@x+2*bm@x) for qm,bm in zip(Q0,B0)):return True
  for (a0,b0),target in zip([(0,24),(24,144)],hist):
   if sorted([int(t) for t in ss[a0:b0]+rows[a0:b0]@x])!=list(target):return True
  print('surviving exact x',x.tolist(),'q',q);return False
 l,u,v=get(k)
 for value in range(l,u+1):
  if not recur(condition(st,rows[k],value,ss[k]),depth+1):return False
 return True

for _,i,j in sorted(pairs,reverse=True):
 st=condition(root,rows[144+i],0,ss[144+i]);assert st is not None
 st=condition(st,rows[144+j],0,ss[144+j]);assert st is not None
 assert recur(st,0)
print('PASS: all',len(pairs),'pairs excluded at q >=',qmin,
      'nodes',nodes,'exact checks',checks,'histogram prunes',hprune,
      'empty intervals',fprune,'leaves',leaves,'max depth',depthmax)
