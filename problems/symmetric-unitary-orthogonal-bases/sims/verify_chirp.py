"""Integer/rational contraction certificate for the odd-dimensional chirped system.
Floating-point linear algebra is used ONLY to propose the preconditioner.
"""
from fractions import Fraction as Q
from math import factorial
from pathlib import Path
import base64,zlib,struct,sys
import numpy as np
import scipy.linalg as sl

S=1<<64
ANGLE=1<<21
T=1<<25


def rnd(a,b):
 q,r=divmod(a,b)
 return q+int(2*r>=b)


def atan_partial(n,L):
 return sum((Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(L)),Q(0))


def pi_center():
 # Machin's identity, alternating-series remainder. Both tails positive for L even.
 L=80
 a=atan_partial(5,L);b=atan_partial(239,L)
 ea=Q(1,(2*L+1)*5**(2*L+1));eb=Q(1,(2*L+1)*239**(2*L+1))
 lo=16*a-4*(b+eb);hi=16*(a+ea)-4*b
 assert hi-lo<Q(1,1<<100) and 3<lo<hi<4
 m=(lo+hi)/2; v=Q(rnd(m.numerator*(1<<110),m.denominator),1<<110)
 assert max(abs(v-lo),abs(v-hi))<Q(1,1<<100)
 return v


def exp_scaled(x):
 # Polynomial degree 64; complex Taylor remainder <= 4^65/65! on |x|<=4.
 assert abs(x)<=4 and Q(4**65,factorial(65))<Q(1,4*S)
 re=Q(1);im=Q(0);t=Q(1)
 for j in range(1,65):
  t=t*x/j
  if j%4==0:re+=t
  elif j%4==1:im+=t
  elif j%4==2:re-=t
  else:im-=t
 def scaled(y):return rnd(y.numerator*S,y.denominator)
 return scaled(re),scaled(im)


def mulraw(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])


def mul(a,b):
 c,d=mulraw(a,b);return rnd(c,S),rnd(d,S)


def conj(a):return a[0],-a[1]


def dot(a,b,n):
 # Weighted Hermitian product, coordinates d=0,...,(n-1)/2.
 re=im=0
 for j,(u,v) in enumerate(zip(a,b)):
  c,d=mulraw(u,conj(v));w=1 if j==0 else 2
  re+=w*c;im+=w*d
 return rnd(re,S),rnd(im,S)


def centers(path,n):
 raw=zlib.decompress(base64.b64decode(Path(path).read_text().strip()))
 N=(n*n-1)//4
 assert len(raw)==3*N
 return [int.from_bytes(raw[i:i+3],'little',signed=True) for i in range(0,len(raw),3)]


def encode(n,path):
 x=np.load(f'chirp{n}.npy');a=[int(round(float(t)*ANGLE)) for t in x]
 assert len(a)==(n*n-1)//4 and max(abs(t) for t in a)<=4*ANGLE
 Path(path).write_text(base64.b64encode(zlib.compress(b''.join(t.to_bytes(3,'little',signed=True) for t in a),9)).decode()+'\n')


def exact_system(n,theta):
 assert n>=3 and n%2==1
 h=(n-1)//2;m=h+1;N=m*h
 assert len(theta)==N and max(abs(t) for t in theta)<=4*ANGLE
 pi=pi_center()
 W=[exp_scaled(2*pi*(k if k<=h else k-n)/n) for k in range(n)]
 # All W and mu approximations have complex absolute error <= 2/S.
 MU=[[(S,0)]+[exp_scaled(Q(theta[i*h+l],ANGLE)) for l in range(h)] for i in range(m)]
 C=[[W[(i*d*d*m)%n] for d in range(m)] for i in range(m)]
 R=[];D=[]
 for i in range(m):
  row=[]
  for d in range(m):
   a=S*S;b=0
   for l in range(1,m):
    z=MU[i][l];c=W[(l*d)%n][0]
    a+=2*z[0]*c;b+=2*z[1]*c
   K=(rnd(a,n*S),rnd(b,n*S));row.append(mul(C[i][d],K))
  R.append(row)
  der=[]
  for l in range(1,m):
   row=[]
   for d in range(m):
    z=MU[i][l];c=W[(l*d)%n][0]
    a,b=mulraw((z[0]*c,z[1]*c),C[i][d])
    row.append((rnd(-2*b,n*S*S),rnd(2*a,n*S*S)))
   der.append(row)
  D.append(der)
 # R complex error <= 10/S, D <= 15/S; weighted dot bounds in the proof.
 E=[];J=[];L=m*(m-1)//2
 for i in range(m):
  for j in range(i+1,m):
   E.append(dot(R[i],R[j],n));r=[0]*N;s=[0]*N
   for l in range(h):
    a,b=dot(D[i][l],R[j],n);r[i*h+l]=a;s[i*h+l]=b
    a,b=dot(R[i],D[j][l],n);r[j*h+l]=a;s[j*h+l]=b
   J.append((r,s))
 f=[a for a,b in E]+[b for a,b in E]
 jj=[r for r,s in J]+[s for r,s in J]
 assert len(f)==len(jj)==N==2*L
 return f,jj


def verify(n,path,shift=0):
 theta=centers(path,n);theta[0]+=shift
 f,J=exact_system(n,theta);h=(n-1)//2;N=len(f)
 # Exact J approximation at scale T, and arbitrary proposed inverse B/T.
 JJ=np.array([[rnd(a*T,S) for a in row] for row in J],dtype=np.int64)
 Bfloat=sl.inv(np.array(J,dtype=np.float64)/S,check_finite=True)
 B=np.rint(Bfloat*T).astype(np.int64)
 # Reject nonfinite or overflowed preconditioner before using it.
 assert np.all(np.isfinite(Bfloat)) and np.max(np.abs(Bfloat))*T<2**62
 bmax=max(abs(int(t)) for t in B.flat);jmax=max(abs(int(t)) for t in JJ.flat)
 nz=int(np.max(np.count_nonzero(JJ,axis=0)))
 # The largest possible absolute partial sum in int64 multiplication is bounded.
 assert nz*bmax*jmax+T*T<2**63
 P=B@JJ
 for i in range(N):P[i,i]-=T*T
 beta=Q(max(sum(abs(int(t)) for t in row) for row in B),T)
 defect=Q(max(sum(abs(int(t)) for t in row) for row in P),T*T)
 # All subsequent comparisons use exact Fraction arithmetic.
 Fbound=Q(max(abs(t) for t in f)+22*n,S)
 Jerr=2*h*(Q(32*n,S)+Q(1,2*T))
 k0=defect+beta*Jerr
 radius=Q(5,10**7)
 # sqrt(2/n) <= 1/5 for n>=50.
 L=Q(4*h,5) if n>=50 else Q(4*h)
 # Lipschitz bound for the Jacobian in max norm: 4h radius.
 k=k0+beta*L*radius
 residual=Q(max(abs(sum(int(a)*b for a,b in zip(row,f))) for row in B),T*S)+beta*Q(22*n,S)
 print('n',n,'N',N,'max_center_f_scaled',max(abs(t) for t in f),'beta',float(beta),
       'defect',float(defect),'k0',float(k0),'k',float(k),'residual',float(residual),flush=True)
 print('exact', 'beta=',beta,'defect=',defect,'Fbound=',Fbound,'k=',k,'residual=',residual,flush=True)
 assert k<1 and residual<(1-k)*radius
 print('CERTIFIED by rational contraction',n,flush=True)
 return beta,defect,Fbound,k,residual

if __name__=='__main__':
 n=int(sys.argv[1]);path=sys.argv[2] if len(sys.argv)>2 else f'chirp{n}.b64'
 if '--encode' in sys.argv:encode(n,path)
 verify(n,path)
