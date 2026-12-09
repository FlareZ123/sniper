"""Exact rational certificate for a reduced stribola linearization."""
from fractions import Fraction as F
from math import comb,lcm
from bisect import bisect_right
from time import time
import numpy as np

def mul(a,b):
 c=[F(0)]*(len(a)+len(b)-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b): c[i+j]+=u*v
 return c

def reverse(a):
 return [(-1)**i*sum((a[j]*comb(j,i) for j in range(i,len(a))),F(0)) for i in range(len(a))]

def nextpol(x,y):
 yd=[-i*y[i] for i in range(1,len(y))]
 p=mul(x,yd); c=[F(0)]+[v/(i+1) for i,v in enumerate(p)]
 k=sum(c)
 return reverse(y), reverse([v/k for v in c]), k

def integer_eval_setup(a,M):
 D=lcm(*(x.denominator for x in a)); A=[int(x*D)*M**(len(a)-1-i) for i,x in enumerate(a)]
 den=D*M**(len(a)-1)
 def val(t):
  v=0
  for z in reversed(A): v=v*t+z
  return v
 return val,den

# h1=1-x. Exact polynomial parametrization of h11 and area bounds.
x=[F(0),F(1)]; y=[F(1),F(-1)]; K={0:F(1)}
for m in range(1,14):
 x,y,K[m]=nextpol(x,y)
 if m==10: x11,y11=x,y
# Prop.4.12 lower bound; no external decimal input.
klo=F(278873,1000000)
assert K[13]-1+K[13]/K[12]>klo
assert K[11]-klo<F(1,100000)
assert K[10]/klo-1<F(75,1000000)
assert K[10]>F(1,4) and K[9]>K[10]
print('areas certified',*[float(K[i]) for i in (10,11,12,13)],flush=True)
N=4096; M=2**28; D=10**6
X,DX=integer_eval_setup(x11,M); Y,DY=integer_eval_setup(y11,M)
assert X(0)==0 and X(M)==DX and Y(0)==DY and Y(M)==0

def h_bracket(i,den):
 if i==0:return DY,DY
 if i==den:return 0,0
 lo=0;hi=M;target=i*DX
 while hi-lo>1:
  m=(lo+hi)//2
  if den*X(m)<=target:lo=m
  else:hi=m
 a,b=Y(hi),Y(lo)
 assert 0<=a<=b<=DY
 return a,b

def r_bracket(i,den):
 if i==0:return DX,DX
 if i==den:return 0,0
 lo=0;hi=M;target=i*DY
 while hi-lo>1:
  m=(lo+hi)//2
  if den*Y(m)>=target:lo=m
  else:hi=m
 a,b=X(lo),X(hi)
 assert 0<=a<=b<=DX
 return a,b

t0=time(); brackets=[h_bracket(i,N) for i in range(N+1)]
S=[]; H=[]; V=[]
for i in range(N):
 a=brackets[i+1][0]; b=brackets[i][1]
 s=(N*(a+b)+DY)//(2*DY)
 assert 0<=s<=N
 S.append(s)
 # Approximate h11(midpoint), and midpoint*r11(midpoint), to 1e-6.
 j=2*i+1; den=2*N
 a,b=h_bracket(j,den)
 z=(D*(a+b)+DY)//(2*DY)
 assert max(abs(z*DY-D*a),abs(z*DY-D*b))<=DY
 H.append(z)
 a,b=r_bracket(j,den)
 z=(D*j*(a+b)+den*DX)//(2*den*DX)
 assert max(abs(z*den*DX-D*j*a),abs(z*den*DX-D*j*b))<=den*DX
 V.append(z)
assert all(S[i]>=S[i+1] for i in range(N-1))
assert all(0<=h<=D and 0<=v<=D for h,v in zip(H,V))
error=[max(abs(s*DY-N*brackets[i][1]),abs(s*DY-N*brackets[i+1][0])) for i,s in enumerate(S)]
delta11=F(sum(error),N*N*DY)
maxerr11=F(max(error),N*DY)
assert delta11<F(185,1000000),float(delta11)
assert maxerr11<F(56,100000),float(maxerr11)
print('step errors',float(delta11),float(maxerr11),'grid seconds',time()-t0,flush=True)
A=sum(S); cq=F(A,N*N); assert cq>F(2785,10000)
neg=[-s for s in S]; R=[bisect_right(neg,-i-1) for i in range(N)]
num1=sum(r*(N-s)**2+(N-r)*s*s for r,s in zip(R,S))
bL=F(1415,1000); assert F(num1,A*A)<bL*bL
# Approximate invariant-subspace Gram matrix. Basis map R^2 -> L2 has min singular value > .064.
g11=sum(z*z for z in H);g12=sum(z*w for z,w in zip(H,V));g22=sum(w*w for w in V)
det=g11*g22-g12*g12; assert det>0
smin=F(64,1000); G0=N*D*D*smin*smin
assert g11>G0 and (g11-G0)*(g22-G0)>g12*g12
# Exact rounding error of approximate orthogonal projection application <= 1 unit per entry.
Q=2**34; Z=2**28; assert D<Z//2
S0=np.array(S,dtype=np.int64); R0=np.array(R,dtype=np.int64)
H0=np.array(H,dtype=np.int64); V0=np.array(V,dtype=np.int64)
LIM=2**63

def maxabs(a):
 return max(abs(int(a.min())),abs(int(a.max())))

def rnd(a,d):return (a+d//2)//d

def proj(W,initial_cols=None):
 if initial_cols is None:
  assert N*D*maxabs(W)<LIM
  m1=H0@W;m2=V0@W
 else:
  assert D*Q<LIM
  m1=H0[initial_cols]*Q;m2=V0[initial_cols]*Q
 c1=[];c2=[]
 for u,v in zip(m1,m2):
  u=int(u);v=int(v)
  c1.append(rnd(Z*(g22*u-g12*v),det))
  c2.append(rnd(Z*(g11*v-g12*u),det))
 assert D*(max(map(abs,c1))+max(map(abs,c2)))+Z<LIM
 c1=np.array(c1,dtype=np.int64);c2=np.array(c2,dtype=np.int64)
 corr=rnd(H0[:,None]*c1[None,:]+V0[:,None]*c2[None,:],Z)
 assert maxabs(W)+maxabs(corr)<LIM
 return W-corr

def Bmul(W):
 assert 2*N*N*maxabs(W)+A<LIM
 P=np.vstack((np.zeros((1,W.shape[1]),dtype=np.int64),np.cumsum(W,axis=0,dtype=np.int64)))
 num=N*P[R0,:]-S0[:,None]*P[-1,:]
 return rnd(num,A)

# Compute approximate D^p=(PBP)^p=(PB)^p P in 64-column blocks, with exact integer rounding.
nmax=8; sums=[0]*(nmax+1); t=time()
for j0 in range(0,N,64):
 cols=np.arange(j0,min(N,j0+64)); W=np.zeros((N,len(cols)),dtype=np.int64)
 W[cols,np.arange(len(cols))]=Q
 W=proj(W,cols)
 for p in range(1,nmax+1):
  W=proj(Bmul(W))
  assert N*maxabs(W)**2<LIM
  sums[p]+=sum(map(int,np.sum(W*W,axis=0,dtype=np.int64)))
 if (j0+len(cols))%1024==0:print('columns',j0+len(cols),'elapsed',round(time()-t,2),flush=True)
# Frobenius error d0 <= N/Q; d_(p+1) <= ||B|| d_p + 3N/(2Q).
d=F(N,Q)
b=[F(1),F(715,1000),F(193,1000),F(67,1000),F(24,1000),F(9,1000),F(34,10000),F(13,10000),F(5,10000)]
for p in range(1,nmax+1):
 d=bL*d+F(3*N,2*Q)
 assert b[p]>d and F(sums[p],Q*Q)<(b[p]-d)**2,(p,float(F(sums[p],Q*Q))**.5,float(d),float(b[p]))
 print('compressed p',p,'HS',float(F(sums[p],Q*Q))**.5,'rounding bound',float(d),'certified',float(b[p]),flush=True)
# Analytic perturbation bounds.
# Stride comparison: 0<=h11-h<=4*.000075=.0003, inverse gap<=.000075.
# h11 step vs continuous: sup<=.00056, inverse gap<=sqrt(2*.00056)<.034.
assert F(34,1000)**2>2*F(56,100000)
assert F(44,10000)**2>F(56,100000)*F(34,1000)
# Schur bound on indicator kernel differences: sqrt(col bound * row bound).
# h->h11 gives <=.00015, h11->step <=.0044.
# rank-one difference <= sqrt(.000195*.00086)<.000410.
assert F(41,100000)**2>F(195,1000000)*F(86,100000)
DL=(F(15,100000)+F(44,10000)+F(41,100000)+F(195,1000000)*bL)/klo
assert DL<F(19,1000),float(DL)
# Basis errors: midpoint L2 bound for h11: 2/(sqrt(8)N)<.000173; plus sqrt(.00001*.0003)<.000055, rounding .000001.
assert F(173,1000000)**2>F(1,2*N*N)
assert F(55,1000000)**2>F(1,100000)*F(3,10000)
assert F(173+55+1,1000000)<F(24,100000)
# v11=x*r11(x) is 1-Lipschitz. Midpoint L2 bound 1/(sqrt(12)N)<.000071;
# stride inverse gap <.000075 and rounding <.000001.
assert F(71,1000000)**2>F(1,12*N*N)
assert F(71+75+1,1000000)<F(16,100000)
eta=F(29,100000); assert eta**2>F(24,100000)**2+F(16,100000)**2
DP=eta/(smin-eta); assert DP<F(46,10000)
E=DL+2*bL*DP
assert E<F(32,1000),float(E)
# Reduced operator norm: ||C-D|| <= E. Weighted power sum for D.
r=F(43,100)
assert b[8]<r**8
W=sum(b[j]/r**(j+1) for j in range(8))/(1-b[8]/r**8)
assert E*W<1,(float(E),float(W),float(E*W))
print('L error',float(DL),'projection error',float(DP),'reduced perturbation',float(E))
print('weighted power sum bound',float(W),'product',float(E*W),'exact product',E*W)
print('PASS: full linearization weighted power summability at r=43/100, by nilpotent quotient.')
