#!/usr/bin/env python3
"""Quantitative nonuniform-permuton gap. Floating CG proposes only;
integer/Fraction checks certify all inequalities, including residual and moments.
The triangular factors allow O(M^2) exact matrix operations.
"""
from fractions import Fraction as Q
from math import factorial
import numpy as np
from scipy.sparse.linalg import cg, LinearOperator

M=960; SUB=32; EPS_DEN=100000; SCALE=1<<72; PS=1<<56; AB=1<<48
RES=10**50; ETA=Q(1,250000); DELTA=Q(1,300)
PI_LO=Q(314159265358979323846,10**20)
PI_HI=Q(314159265358979323847,10**20)

def ceilq(x): return -(-x.numerator//x.denominator)
def cdiv(a,b): return -(-a//b)
def atb(x,n):
 p=sum(((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n)),Q(0)); q=p+(-1)**n*x**(2*n+1)/(2*n+1)
 return min(p,q),max(p,q)
def trig(x):
 # Only x in (0,1/2] is used; sin increasing, cos decreasing.
 t=PI_LO*x; v=PI_HI*x
 sl=sum(((-1)**j*t**(2*j+1)/factorial(2*j+1) for j in range(8)),Q(0))
 cl=sum(((-1)**j*v**(2*j)/factorial(2*j) for j in range(10)),Q(0))
 cu=sum(((-1)**j*t**(2*j)/factorial(2*j) for j in range(11)),Q(0))
 assert sl>0
 return sl,cl,cu

def left(v,axis=-1):
 return np.cumsum(v,axis=axis)-v

def right(v,axis=-1):
 return np.flip(left(np.flip(v,axis),axis),axis)

def rows_cols(a,b):
 r=a*np.stack([left(b),right(b)],axis=1)
 c=b*(right(a[:,0])+left(a[:,1]));return r,c

def mat(p,a,b):
 # F_{s,h;y}=a_{s,h} b_y on y<s (h=0) or y>s (h=1).
 # This computes F^T p^T F^T without materializing dense F.
 t=right(p[:,:,0]*a[None,:,0],axis=1)+left(p[:,:,1]*a[None,:,1],axis=1)
 t=t.T*b[None,:]
 return b[:,None,None]*a[None,:,:]*np.stack([left(t,1),right(t,1)],axis=2)

def dot(x,y):
 return int(sum((int(a)*int(b) for a,b in zip(x.flat,y.flat))))

def factors():
 l5,u5=atb(Q(1,5),18); l239,u239=atb(Q(1,239),6)
 assert PI_LO<16*l5-4*u239<16*u5-4*l239<PI_HI
 m=M;E=EPS_DEN*m*m
 e=[m*m+2*(EPS_DEN-2)*i*i if i<=m//2 else E-(m*m+2*(EPS_DEN-2)*(m-i)**2) for i in range(m+1)]
 w=[e[i+1]-e[i] for i in range(m)]
 mid=[e[i+1]+e[i] for i in range(m)]
 # u_i=(midpoint-1/2) min(1,100 min(midpoint,1-midpoint)).
 un=[(x-E)*min(2*E,100*min(x,2*E-x)) for x in mid]
 un[0]=un[-1]=0; ud=4*E*E
 z=[w[i]*un[i] for i in range(m)];zd=E*ud;assert sum(z)==0
 A=Q(sum(w[i]*un[i]**2 for i in range(m)),E*ud**2)**2
 a=[];b=[];a4=[];b4=[];amax=[];bmin=[]
 for i in range(m//2):
  vals=[trig(Q(e[i]*SUB+w[i]*j,E*SUB)) for j in range(SUB+1)]
  s0=[1-vals[j][1] for j in range(1,SUB+1)]
  s1=[1+vals[j][2] for j in range(SUB)]
  invb=[2/(PI_LO*vals[j][0]) for j in range(SUB)]
  # Upward bounds on averaged reciprocal-density factors for powers 2,4.
  lam=Q(E,w[i]); aa=[ceilq(sum(v,Q(0))*lam*AB/SUB) for v in [s0,s1]]
  bb=ceilq(sum(invb,Q(0))*lam*AB/SUB)
  ai=[SCALE*AB//v for v in aa];bi=SCALE*AB//bb
  av=[ceilq(sum((x**3 for x in v),Q(0))*lam**3*AB/SUB) for v in [s0,s1]]
  bv=ceilq(sum((x**3 for x in invb),Q(0))*lam**3*AB/SUB)
  a.append(ai);b.append(bi)
  a4.append([cdiv(ai[j]**4*av[j],SCALE**3*AB) for j in range(2)])
  b4.append(cdiv(bi**4*bv,SCALE**3*AB))
  amax.append([ceilq(s0[-1]*AB),ceilq(s1[0]*AB)])
  bmin.append(int(PI_LO*vals[0][0]*AB/2))
 a+= [x[::-1] for x in a[::-1]]; b+=b[::-1]
 a4+=[x[::-1] for x in a4[::-1]];b4+=b4[::-1]
 amax+=[x[::-1] for x in amax[::-1]];bmin+=bmin[::-1]
 a[0][0]=a[-1][1]=a4[0][0]=a4[-1][1]=0
 assert min(b)>0 and min(bmin)>0
 a=np.array(a,dtype=object);b=np.array(b,dtype=object)
 a4=np.array(a4,dtype=object);b4=np.array(b4,dtype=object)
 # Upper pointwise factors R_{s,h;y} <= ra[s,h] rb[y], rational.
 ra=np.array([[Q(int(a[i,h])*amax[i][h]*E,SCALE*AB*w[i]) for h in range(2)] for i in range(m)],dtype=object)
 rb=np.array([Q(int(b[i])*AB*E,SCALE*w[i]*bmin[i]) for i in range(m)],dtype=object)
 # Round upward pointwise factors to fixed rational grid (2^32).
 RS=1<<32
 ra=np.array([[ceilq(v*RS) for v in r] for r in ra],dtype=object)
 rb=np.array([ceilq(v*RS) for v in rb],dtype=object)
 return a,b,a4,b4,z,zd,A,ra,rb,RS

def candidate(a,b,z,zd):
 af=np.asarray(a,dtype=float)/SCALE;bf=np.asarray(b,dtype=float)/SCALE
 rf,cf=rows_cols(af,bf);D=cf[:,None,None]*rf[None,:,:];valid=D>0
 inv=np.zeros_like(D);inv[valid]=1/np.sqrt(D[valid]);z=np.asarray(z,dtype=float)/zd
 B=np.repeat((np.outer(z,z)/2)[:,:,None],2,axis=2);B[~valid]=0
 def mv(v):
  p=np.zeros_like(D);p[valid]=v;p*=inv
  return v+(mat(p,af,bf)*inv)[valid]
 op=LinearOperator((int(valid.sum()),int(valid.sum())),matvec=mv,dtype=float)
 p,info=cg(op,(B*inv)[valid],rtol=1e-13,maxiter=3000);assert info==0
 p0=np.zeros_like(D);p0[valid]=p;p0*=inv
 p0=(p0-p0[::-1,:,:]-p0[:,::-1,::-1]+p0[::-1,::-1,::-1])/4
 q=np.rint(p0*PS).astype(np.int64).astype(object)
 assert np.array_equal(q,-q[::-1,:,:]) and np.array_equal(q,-q[:,::-1,::-1])
 return q

def certify():
 a,b,a4,b4,z,zd,A,ra,rb,RS=factors();print('exact factors PASS',flush=True)
 m=M;r,c=rows_cols(a,b)
 # Uniform minorization across a central band J. K(y,j)>=sum_p F[p,y]/c_y * min_{j in J} F[p,j]/r_p.
 lo=m//2-80;hi=m//2+80
 bm=int(min(b[lo:hi]));anchor=np.zeros((m,2),dtype=object)
 # Round individual min-ratio terms down on the same fixed grid.
 for s in range(m):
  for h in range(2):
   if (h==0 and s>=hi) or (h==1 and s<lo):
    anchor[s,h]=int(a[s,h])*bm*SCALE//int(r[s,h])
 ar=anchor*a
 numer=b*(right(ar[:,0])+left(ar[:,1]))
 assert all(Q(int(n)*(hi-lo),int(cc)*SCALE)>=ETA for n,cc in zip(numer,c))
 print('anchor PASS',flush=True)
 q=candidate(a,b,z,zd);print('trial PASS',flush=True)
 D=c[:,None,None]*r[None,:,:];valid=D>0
 Bn=np.repeat(np.outer(np.array(z,dtype=object),np.array(z,dtype=object))[:,:,None],2,axis=2);Bn[~valid]=0;Bd=2*zd**2
 Rn=Bn*(SCALE**4*PS)-(D*q+mat(q,a,b))*Bd
 Rd=Bd*SCALE**4*PS
 assert all(int(x)==0 for x in Rn[~valid])
 pb=Q(dot(q,Bn),PS*Bd);pr=Q(dot(q,Rn),PS*Rd)
 T=Q(sum(cdiv(int(rr)**2*SCALE**4*RES,Rd**2*int(dd)) for rr,dd in zip(Rn[valid],D[valid])),RES)
 dmin=Q(int(min(D[valid])),SCALE**4)
 # Same normalized swap-SVD bound as in strict-gap certificate.
 Bup=2*pb+2*pr+4*T/ETA
 assert Bup<Q(1871,1000)*A
 assert 4*T<DELTA**2*ETA**2*dmin
 print('energy and correction PASS',float(Bup/(2*A)),float(2/ETA*(float(T/dmin)**.5)),flush=True)
 # Bound |h| using independent compatible maxima in each cross pair.
 def maxleft(v):return np.array([0]+list(np.maximum.accumulate(v)[:-1]),dtype=object)
 def maxright(v):return maxleft(v[::-1])[::-1]
 rport=ra*np.stack([maxleft(rb),maxright(rb)],axis=1)
 rtarget=rb*np.maximum(maxright(ra[:,0]),maxleft(ra[:,1]))
 Z=rtarget[:,None,None]*rport[None,:,:]
 # Each summand in h is bounded by (|q_i|/PS+DELTA) Z_i / RS^4.
 assert max((Q(abs(int(v)),PS)+DELTA)*int(zz) for v,zz in zip(q.flat,Z.flat))*2 < RS**4
 print('pointwise |h|<1 PASS',flush=True)
 del D,valid,Bn,Rn,Z
 r4,c4=rows_cols(a4,b4);D4=c4[:,None,None]*r4[None,:,:]
 q2=q*q;q3=q2*q;q4=q2*q2
 H4=Q(2*dot(D4,q4)+8*dot(q3,mat(q,a4,b4))+6*dot(q2,mat(q2,a4,b4)),SCALE**4*PS**4)
 mass=Q(int(sum(c4))*int(sum(r4.flat)),SCALE**4)
 # Minkowski: true fourth-root <= fourth-root trial + 2 DELTA fourth-root mass.
 assert H4<Q(153,1000)**4 and mass<1
 fourth=(Q(153,1000)+2*DELTA)**4
 assert fourth<Q(66,100000)
 print('fourth moment PASS',float(H4),float(fourth),flush=True)
 # Reflection-symmetric perturbations: J-J0 <= (B/2-A)+(.2)E4 at tau=1.
 # (log 2-1/2)<1/5, and even Taylor coefficients are positive.
 assert A>Q(64,10000)
 assert 2*((1-Q(1871,2000))*Q(64,10000)-Q(1,5)*fourth)>Q(1,1800)
 print('certified improvement > 1/1800',flush=True)

if __name__=='__main__':certify()
