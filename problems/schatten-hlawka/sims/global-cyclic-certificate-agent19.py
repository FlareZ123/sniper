#!/usr/bin/env python3
"""Exact exterior certificate for the unrestricted sharp Schatten-4 Hlawka ratio.
Local cells (l) are covered by local-cyclic-certificate-agent19.py, not by the smaller rational C.
NumPy/SciPy propose rational supports; only exact integer/Fraction arithmetic accepts cells.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import ceil,isqrt
import sys
import numpy as np
from scipy.linalg import cho_solve

# Quadratic-product Gram coordinates: X^2,Y^2,Z^2,Jyz,Jxz,Jxy.
# BI stores 16 times the exact affine basis of Qcert= sum c vv^T -sum d ee^T - K^*(H).
# X=A+B,Y=A+C,Z=B+C. Four singles correspond to half signed sums.
SV=[[1,1,1,-2,-2,2],[1,1,1,-2,2,-2],[1,1,1,2,-2,-2],[1,1,1,2,2,2]]
BI=[[[v[i]*v[j] for j in range(6)] for i in range(6)] for v in SV]
for i in range(3):
 m=[[0]*6 for _ in range(6)];m[i][i]=-16;BI.append(m)
HI,HJ=np.triu_indices(3);HB=np.zeros((6,3,3))
for j,(i,k) in enumerate(zip(HI,HJ)):
 HB[j,i,k]=HB[j,k,i]=1
 m=[[0]*6 for _ in range(6)]
 if i==k:
  a,b=[(1,2),(0,2),(0,1)][i];m[a][b]=m[b][a]=-8;m[3+i][3+i]=16
 else:
  a,b={(0,1):(2,5),(0,2):(1,4),(1,2):(0,3)}[(i,k)]
  m[3+i][3+k]=m[3+k][3+i]=-16;m[a][b]=m[b][a]=16
 BI.append(m)
B=np.asarray(BI,dtype=float)/16

def init():
 c=np.full(4,40.);d=np.full(3,2.);h=(np.eye(3)*20)[HI,HJ];return np.r_[c,d,h]

def evals(x,obj,mu,deriv=1):
 if min(x[:7])<=0:return None
 Qc=np.einsum('i,ijk->jk',x,B);H=np.einsum('i,ijk->jk',x[7:],HB);d=x[4:7];g=3-np.sum(d**(-1/3))
 if g<=0:return None
 try:lc=np.linalg.cholesky(Qc);lh=np.linalg.cholesky(H)
 except np.linalg.LinAlgError:return None
 f=obj@x-mu*(2*np.log(np.diag(lc)).sum()+2*np.log(np.diag(lh)).sum()+np.log(x[:7]).sum()+np.log(g))
 if not deriv:return f
 IQ=cho_solve((lc,True),np.eye(6));IH=cho_solve((lh,True),np.eye(3));A=IQ@B;E=IH@HB
 grad=obj.copy();grad-=mu*np.trace(A,axis1=1,axis2=2);grad[7:]-=mu*np.trace(E,axis1=1,axis2=2);grad[:7]-=mu/x[:7];gp=(1/3)*d**(-4/3);grad[4:7]-=mu*gp/g
 hes=mu*np.einsum('aij,bji->ab',A,A);hes[7:,7:]+=mu*np.einsum('aij,bji->ab',E,E);hes[np.arange(7),np.arange(7)]+=mu/x[:7]**2;hes[4:7,4:7]+=mu*(np.outer(gp,gp)/g**2+np.diag((4/9)*d**(-7/3)/g))
 return f,grad,hes

def solve(l,x=None,mu_min=1e-8,debug=False):
 obj=np.r_[np.array(l)**4,np.zeros(9)]
 if x is None:x=init();mus=[.1,.02,.004,.0008,.00016,.000032,.0000064,.00000128,.000000256,.0000000512,1.024e-8,2.048e-9]
 else:mus=[.00016,.000032,.0000064,.00000128,.000000256,.0000000512,1.024e-8,2.048e-9]
 for mu in mus:
  if mu<mu_min/5:break
  for it in range(60):
   z=evals(x,obj,mu)
   if z is None:raise ValueError('infeasible start')
   f,gr,H=z
   try:p=-np.linalg.solve(H,gr)
   except np.linalg.LinAlgError:break
   gp=gr@p
   if gp>=-1e-12*max(1.,abs(f)):break
   step=1
   for j in range(60):
    nx=x+step*p;nf=evals(nx,obj,mu,deriv=0)
    if nf is not None and nf<=f+.01*step*gp:break
    step*=.5
   if step<1e-15:break
   x=nx
  if debug:print(mu,it,obj@x,27*obj@x,3*(obj@x)**.25,np.linalg.eigvalsh(np.einsum('i,ijk->jk',x,B))[0],np.linalg.eigvalsh(np.einsum('i,ijk->jk',x[7:],HB))[0],flush=True)
 return x


C=F(146710994,100000000)
# C is strictly below a concrete cyclic witness, certified by integer fourth roots.
def fourth_interval(x):
 R=10**14;y=isqrt(isqrt(x.numerator*R**4//x.denominator))
 return F(y,R),F(y+1,R)
t=F(748863,1000000);aa=fourth_interval(2+t**4);ss=fourth_interval(3*(2-t)**4);bb=fourth_interval(16+2*(1-t)**4)
assert 6*aa[0]-3*bb[1]>0
assert (3*aa[0]-ss[1])/(6*aa[1]-3*bb[0])>C

S0=F(62,100);K=3*S0-1;D=10**10
V=((F(0),F(0),F(0)),(K/2,F(0),F(0)),(F(0),K,F(0)),(F(0),F(0),K/3))
@lru_cache(None)
def lengths(p):
 u,v,w=p;c=(1-u-2*v)/3;b=c+v;a=b+u;s=a+w
 assert a>=b>=c and s>=a and s<=S0
 return a,b,c,s
@lru_cache(None)
def target(p):return 2-(1-lengths(p)[3])/C
@lru_cache(None)
def floatlen(p):return np.array([float(x) for x in lengths(p)])
@lru_cache(None)
def powers(p):return tuple(x**4 for x in lengths(p))

# Integer matrices representing Qcert scaled by 16D. B has denominator dividing 16.
HI,HJ=np.triu_indices(3)
def pd(A):
 # fraction-free Sylvester test (Bareiss leading principal minors)
 A=[list(map(int,r)) for r in A];n=len(A);prev=1
 for k in range(n):
  pivot=A[k][k]
  if pivot<=0:return False
  for i in range(k+1,n):
   for j in range(k+1,n):
    z=A[i][j]*pivot-A[i][k]*A[k][j];assert z%prev==0
    A[i][j]=z//prev
  prev=pivot
 return True

def rationalize(x):
 z=tuple(round(float(v)*D) for v in x);c=z[:4];d=z[4:7];h=z[7:]
 if min(c+d)<=0:return None
 Q=[[sum(z[k]*BI[k][i][j] for k in range(13)) for j in range(6)] for i in range(6)]
 H=[[0]*3 for _ in range(3)]
 for k,(i,j) in enumerate(zip(HI,HJ)):H[i][j]=H[j][i]=h[k]
 if not pd(H) or not pd(Q):return None
 q=tuple(ceil((D/di)**(1/3)*D)+1 for di in d)
 assert all(d[i]*q[i]**3>=D**4 for i in range(3))
 # c integer and L=sum q_i/D: Bsum^4 <= sum(q)^3/D^4 * sum c_i l_i^4
 return c,sum(q),z,q

def exact_support(T,cert):
 c,L,_,_=cert
 return all(F(L**3,D**4)*sum(c[i]*powers(p)[i] for i in range(4))<=target(p)**4 for p in T)

# simple certificates apply to valid norm vectors, including cells extending to c<0
# B <= 1+s+2c by triangle inequalities, affine bound.
def S4(k):return (1+2*k)**4/(27*((1-2*k)**4+2))
SL,SH=S4(F(3,25)),S4(F(13,100))
def simple(T):
 if all(p[0]+p[1]<=F(1,500) and SL<=lengths(p)[3]**4<=SH for p in T):return 'l' 
 if all(1+lengths(p)[3]+2*lengths(p)[2]<=target(p) for p in T):return 't'
 if all(8*(1+lengths(p)[3]**4)<=target(p)**4 for p in T):return 'w'
 return None

cache=[];fco=[];counts={'t':0,'w':0,'g':0,'l':0};nodes=0;depth=0;solves=0
# initial analytic bound covers s>=S0
assert 8*(1+S0**4)<=target(V[-1])**4

def certify(T):
 global solves
 c0=simple(T)
 if c0:return c0
 P=np.array([[float(z) for z in powers(p)] for p in T]);tar=np.array([float(target(p))**4 for p in T]);l=np.mean([floatlen(p) for p in T],axis=0)
 if len(fco):
  f=np.asarray(fco);marg=np.min(tar[None,:]-f@P.T,axis=1);j=int(np.argmax(marg))
  if marg[j]>=-1e-12 and exact_support(T,cache[j]):return 'g'
 # Reuse a feasible barrier seed when convenient. Its feasibility is independent of l.
 x=solve(l,mu_min=1e-7 if C>F(147,100) else 1e-8);solves+=1
 cert=rationalize(x)
 if cert is not None:
  cc,LL,zz,qq=cert
  cache.append(cert);fco.append(np.asarray(cc,dtype=float)*float(F(LL**3,D**4)))
  if exact_support(T,cert):return 'g'
 # For a cell too large to certify, subdivision reduces its vertex variation.
 return None

stack=[(V,0)]
while stack:
 T,d=stack.pop();nodes+=1;depth=max(depth,d)
 c=certify(T)
 if c:counts[c]+=1
 else:
  assert d<60,('depth exceeded',T,tuple(map(float,lengths(T[0]))),C)
  i,j=max(combinations(range(4),2),key=lambda ij:sum((lengths(T[ij[0]])[k]-lengths(T[ij[1]])[k])**2 for k in range(4)))
  M=tuple((T[i][k]+T[j][k])/2 for k in range(3));U=list(T);U[i]=M;Q=list(T);Q[j]=M
  stack.append((tuple(U),d+1));stack.append((tuple(Q),d+1))
 if nodes%500==0:print(nodes,counts,'depth',depth,'solves',solves,flush=True)
assert nodes==2*sum(counts.values())-1
print('PASS',C,nodes,counts,'depth',depth,'solves',solves,'cache',len(cache),flush=True)
