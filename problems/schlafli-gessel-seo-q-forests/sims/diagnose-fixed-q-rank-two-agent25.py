"""High-precision finite-degree diagnostics only, not a proof certificate."""
import argparse
import mpmath as mp
import numpy as np
parser=argparse.ArgumentParser();parser.add_argument('--q',default='2');parser.add_argument('--B',type=int,default=100);parser.add_argument('--extra',type=int,default=16);args=parser.parse_args()
mp.mp.dps=max(100,int(args.B*float(mp.log10(mp.mpf(args.q)))*3)+100)
q=mp.mpf(args.q);p=1/q;B=args.B;rho=q**B
qp=mp.qp(p,p)
def amp(L):
 t=q**(-L)
 return q*(q-1)*mp.sqrt((1-p)*qp*t*mp.qp(-p*p/t,p))/rho
def ortho(t,N):
 S=[mp.mpf(1)];P=[mp.mpf(1)];A=[];C=mp.matrix(N)
 for n in range(1,2*N+1):
  S.append(S[-1]*(1+t*q**n));P.append(P[-1]*(1-p**n))
 for i in range(N):
  A.append(mp.sqrt(S[i])*t**(-mp.mpf(i)/2)*q**(-mp.mpf(i*i+3*i)/4)/mp.sqrt(P[i]))
  for j in range(i+1):C[i,j]=(-1)**(i-j)*A[i]*p**(mp.mpf(j*(j-1))/2)*P[i]/(P[j]*P[i-j]*S[j])
 return S,A,C
def eig(a):
 v=np.array(a.tolist(),dtype=float)
 return np.linalg.eigvalsh((v+v.T)/2)
L0=mp.findroot(lambda L:mp.log(amp(L)),(2*mp.sqrt(B)+2,2*mp.sqrt(B)+3))
print('q,B,L*,offset,amp:',q,B,float(L0),float(L0-2*mp.sqrt(B)),float(amp(L0)),flush=True)
for mult in [mp.mpf('.8'),mp.mpf('1'),mp.mpf('1.2')]:
 L=mp.findroot(lambda L:mp.log(amp(L)/mult),(L0-.05,L0+.05));t=q**(-L);delta=t/rho
 N=int(mp.ceil(L))+args.extra
 S,A,C=ortho(t,N)
 actual=[mp.fprod(1+t*q**i+delta*q**(n+1) for i in range(1,n+1)) for n in range(2*N+1)]
 H=mp.matrix(N)
 for i in range(N):
  for j in range(N):H[i,j]=actual[i+j]-S[i+j]
 es=eig(C*H*C.T)
 print('L',float(L),'amp',float(mult),'N',N,'extremal',es[:3],es[-3:],flush=True)
 if mult==1:
  a=mp.matrix([0,0]+[(-1)**k*A[k] for k in range(2,N)]);a/=mp.norm(a)
  b=mp.matrix(N,1);b[1]=1;f=C.T*(b-a)/mp.sqrt(2)
  ds=[-mp.log(q)*actual[n]*mp.fsum((t*q**i+delta*q**(n+1))/(1+t*q**i+delta*q**(n+1)) for i in range(1,n+1)) for n in range(2*N-1)]
  derivative=mp.fsum(f[i]*f[j]*ds[i+j] for i in range(N) for j in range(N))/mp.log(q)
  print('candidate raw derivative / log(q):',float(derivative),flush=True)
  K=1+rho;z=rho/t;kappa=K/z
  Sg,Ag,Cg=ortho(q*t,N-1);C0=mp.matrix(N);C0[0,0]=1
  factor=mp.sqrt(kappa*S[1])
  for i in range(1,N):
   for j in range(1,i+1):C0[i,j]=Cg[i-1,j-1]/factor
  H0=mp.matrix(N)
  for i in range(N):
   for j in range(N):
    n=i+j;H0[i,j]=0 if n==0 else kappa*(actual[n-1]-S[n-1])
  es0=eig(C0*H0*C0.T)
  print('unshifted perturbation extreme eigenvalues:',es0[0],es0[-1],flush=True)
