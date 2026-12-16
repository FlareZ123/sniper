#!/usr/bin/env python3
"""All-parameter affine-factor LC certificates in an integer polynomial ring.
No matroid parameter sampling is used for the proof.
"""
from sympy.polys.rings import ring
from sympy import ZZ
R,q0,X,Y,N,a,d,g=ring('q0,X,Y,N,a,d,g',ZZ);q=q0+2

def neg(P,var):
 i=R.gens.index(var);ans=R.zero
 for m,c in P.items():
  if c<0 and m[i]:
   assert m[i]==1,(var,m,c)
   mm=list(m);mm[i]=0;ans[tuple(mm)]=-c
 return ans

def cert(name,F,n,J):
 Qg=neg(F,g);S=2*F-(n*(n-3)-2*J*d-2*g)*Qg
 Qd=neg(S,d);S=S-(n+1-d)*Qd
 bad=[(m,c) for m,c in S.items() if c<0];print(name,'raw',len(F),'Qg',len(Qg),'Qd',len(Qd),'bad',len(bad),'S',len(S), 'first',bad[:4],flush=True)
 assert not bad,(name,bad[:10])

def early(x,y,n,A,B,J,e):
 p=q*x+1;pp=q*p+1;m=q*y+1;mm=q*m+1;mmm=q*mm+1;T=n+B-A
 M=y*m*mm + A*q*p*m*mm + T*q*q*x*p*mm + q*q*x*(x-1)*p
 L=m*mm*mmm + A*q*x*mm*mmm+(T-d)*q*x*(x-1)*mmm+x*(x-1)*(x-q-1)
 RR=y*(y-1)*m+(A+e)*y*q*q*pp*m+(T+d-e)*q**3*p*pp*m+q**4*x*p*pp
 return q*mmm*pp*M*M-p*mm*L*RR

def late(x,y,n,B):
 p=q*x+1;pp=q*p+1;ppp=q*pp+1;m=q*y+1;mm=q*m+1
 # M: W_-1 + B + n W_+1 + W_+2, denom q^3 p pp m
 M=q**4*x*p*pp+B*q**3*p*pp*m+n*y*q*q*pp*m+y*(y-1)*m
 # L: 1 + (B-d) W_+1 + n W_+2 + W_+3, denom q^6 p pp ppp
 L=q**6*p*pp*ppp+(B-d)*y*q**5*pp*ppp+n*y*(y-1)*q**3*ppp+y*(y-1)*(y-q-1)
 # R: W_-2 + (B+d) W_-1 + n + W_+1, denom q p m mm
 RR=q*q*x*(x-1)*p+(B+d)*q*q*x*p*mm+n*q*p*m*mm+y*m*mm
 # Lden*Rden/Mden^2 = q*p*pp*ppp * p*m*mm / (p^2*pp^2*m^2)=q*ppp*mm/(pp*m)
 return q*ppp*mm*M*M-pp*m*L*RR

if __name__=='__main__':
 n=N+a+3;A=n+a;B=n+4*d+g;x=q*q+q+1+X;y=q**3*x+q*q+q+1+Y
 for e in [0,1]: cert(f'early {e}',early(x,y,n,A,B,4,e),n,4)
 n=N+3;B=n+3*d+g;x=q+1+X;y=q**3*x+q*q+q+1+Y
 cert('late',late(x,y,n,B),n,3)

def early_small(j,x,y,n,A,B,e):
 p=q*x+1;pp=q*p+1;m=q*y+1;mm=q*m+1;mmm=q*mm+1;T=n+B-A;K=1+(q-1)*y
 M=y*m*mm + A*q*p*m*mm + T*q*q*x*p*mm + q*q*x*(x-1)*p
 L=m*mm*mmm + A*q*x*mm*mmm+(T-d)*q*x*(x-1)*mmm+x*(x-1)*(x-q-1)
 RR=y*(y-1)*m+(A+e)*y*q*q*pp*m+(T+d-e)*q**3*p*pp*m+q**4*x*p*pp
 M*=K;L*=K;RR*=K
 if j==1:
  M+=T*q*p*m*mm;L+=A*m*mm*mmm;RR+=q**3*p*pp*m
 elif j==2:
  M+=q*p*mm;L+=(T-d)*mm*mmm
 elif j==3:L+=(q+1)*mmm
 return q*mmm*pp*M*M-p*mm*L*RR

if __name__=='__main__':
 for j,x in [(1,R.zero),(2,R.one),(3,q+1)]:
  y=q**3*x+q*q+q+1+Y;n=N+a+3;A=n+a;B=n+j*d+g
  for e in [0,1]: cert(f'early small {j} {e}',early_small(j,x,y,n,A,B,e),n,j)

def late_small(l,x,y,n,B):
 p=q*x+1;pp=q*p+1;ppp=q*pp+1;m=q*y+1;mm=q*m+1;K=1+(q-1)*y
 M=q**4*x*p*pp+B*q**3*p*pp*m+n*y*q*q*pp*m+y*(y-1)*m
 L=q**6*p*pp*ppp+(B-d)*y*q**5*pp*ppp+n*y*(y-1)*q**3*ppp+y*(y-1)*(y-q-1)
 RR=q*q*x*(x-1)*p+(B+d)*q*q*x*p*mm+n*q*p*m*mm+y*m*mm
 M*=K;L*=K;RR*=K
 if l==1:
  M+=q**3*p*pp*m;RR+=(B+d)*q*p*m*mm
 elif l==2:RR+=q*p*mm
 return q*ppp*mm*M*M-pp*m*L*RR

if __name__=='__main__':
 n=N+3;B=n+3*d+g
 for l,x in [(1,R.zero),(2,R.one)]:
  y=q**3*x+q*q+q+1+Y
  cert(f'late small {l}',late_small(l,x,y,n,B),n,3)
 y=q*q+q+1+Y;K=1+(q-1)*y;B=n+4*d+g
 M=q*B+q*n*K+K*y
 L=q**3*(q+1)*(1+(B-d)*K)+n*K*y*q*q*(q+1)+K*y*(y-1)
 RR=n+K
 cert('late endpoint',q*(q+1)*M*M-L*RR,n,4)

def middle(eps,aa,x,n,A,B,J,offset):
 y=q*x+1 if eps==0 else q*q*x+q+1
 m=q*y+1;mm=q*m+1;mmm=q*mm+1;K=1+(q-1)*y
 E=m*mm*mmm;u=q*x*mm*mmm;v=q*x*(x-1)*mmm;w=x*(x-1)*(x-q-1)
 if aa<=3:
  E*=K;u*=K;v*=K;w*=K
  if aa==1:u=m*mm*mmm
  if aa==2:v=mm*mmm
  if aa==3:w=(q+1)*mmm
 T=n+B-A
 if eps==0 and offset==0:M=A*E+(T+1)*u+v;L=E+A*u+(T-d)*v+w;RR=n*E+(B+d+1)*u+v
 elif eps==0 and offset==1:M=n*E+(B+1)*u+v;L=A*E+(T-d+1)*u+v;RR=E+n*u+(B+d)*v+w
 elif eps==1 and offset==0:M=(1+A)*E+T*u+v;L=E+A*u+(T-d)*v+w;RR=(n+B+d)*E+2*u
 elif eps==1 and offset==1:M=(n+B)*E+2*u;L=(1+A)*E+(T-d)*u+v;RR=(n+1)*E+(B+d)*u+v
 elif eps==1 and offset==2:M=(n+1)*E+B*u+v;L=(n+B-d)*E+2*u;RR=E+n*u+(B+d)*v+w
 else:assert False
 return M*M-L*RR

if __name__=='__main__':
 for eps in [0,1]:
  for offset in range(2+eps):
   for aa,x in [(1,R.zero),(2,R.one),(3,q+1),(4,q*q+q+1+X)]:
    n=N+a+3;A=n+a;J=min(aa+offset,4);B=n+J*d+g
    cert(f'middle {eps} {offset} {aa}',middle(eps,aa,x,n,A,B,J,offset),n,J)

if __name__=='__main__':print('PASS all 32 universal inequalities')
