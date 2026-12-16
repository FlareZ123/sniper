# Exploratory floating-point scan, not a proof or global-minimum certificate.
# Dependencies: numpy, scipy.
import numpy as np
from scipy.optimize import brentq
from math import hypot, sqrt
import warnings
warnings.filterwarnings('ignore')

def K(u,v):
 V=v*v; E=lambda k:k*k*(1+V)*(2*k+1-k*k*V)/(1+k*k*V)**2
 if E(1)>=u*u:return None
 M=brentq(lambda k:V*k**3+3*V*k*k-3*k-1,1,1e4)
 if E(M)<u*u:return None
 k=brentq(lambda k:E(k)-u*u,1,M)
 x=u*(1+k*k*V)/(k*k*(1+V)); y=k*v
 L= y*x*x/(1+x*x)*(1+u*u)/u
 return k,x,y,L

def geom(u,v):
 w=(1-u*v)/(u+v)
 if w<=0:return None
 kv=K(u,v);kw=K(u,w)
 if kv is None or kw is None:return None
 b=kv[-1];a=kw[-1]; U=1-u*v; V=1-u*w; X=v*w
 if a>=U or b>=V:return None
 c=u*w*(1-u*v)/(1-X);d=u*v*(1-u*w)/(1-X)
 e=np.array([1.,0.]);j=np.array([(1-u*u)/(1+u*u),2*u/(1+u*u)])
 A=a*e;B=b*j;W=c*e+d*j
 if np.cross(W-A,B-W)<=0:return None
 return dict(u=u,v=v,w=w,k_v=kv[0],k_w=kw[0],a=a,b=b,A=A,B=B,W=W,e=e,j=j,y=u*w,z=u*v)

def poly(g,R,S):return np.array([R*g['y']*g['e'],g['A'],g['W'],g['B'],S*g['z']*g['j']])

def farrootfast(g,i=1):
 A=g['A'] if i==1 else g['B']; W=g['W']; B=g['B'] if i==1 else g['A']; T=W-A;ell=np.linalg.norm(T);T=T/ell;N=np.array([-T[1],T[0]])*(1 if i==1 else -1)
 X,H=(-A)@T,(-A)@N;Y,J=(B-A)@T,(B-A)@N
 c=H/(hypot(X,H)+X);d=1-Y;C=X/H
 roots=[]
 P=[4*C*J**2+J**3-4*J,2*J**2*d+8*d,8*C*J**2+J**3-12*J,4*J**2*d,4*C*J**2-J**3,2*J**2*d,-J**3]
 for r in np.roots(P):
  if abs(r.imag)>1e-7 or r.real<=0:continue
  yy=r.real;xx=J*(1+1/yy**2)/2;p=2*yy*xx*xx/(1+xx*xx);R=1-p/H
  if 0<R<1 and xx<c and xx*yy<1 and (1+xx*xx)*(1+yy*yy)<4:
   roots.append((R,xx,yy))
 return roots

def Hcrit(g,R,S):
 P=poly(g,R*g['a']/g['y'],S*g['b']/g['z']);A=P[4];B=P[0];T=B-A;T=T/np.linalg.norm(T);X=(P-A)@T;Y=(P-A)@np.array([-T[1],T[0]])
 p=Y[3];q=Y[1];Delta=X[1]-X[3];x=hypot(Delta,q-p);w=q-p
 lo=x**(2/3);hi=1
 polyB=lambda B:B**3-(x*x+2*Delta)*B+2*x*x
 if lo>=hi or polyB(lo)>0:return None
 B=brentq(polyB,lo,hi);E=(1-B)*(1-Delta/B)**2+w*w*(2-B)**2/(4*B*B)
 return (p+q)/2-sqrt(E),p,q,x,Delta,B

def support(g,R,S,x,y,i):
 P=poly(g,R*g['a']/g['y'],S*g['b']/g['z']);A=P[i];B=P[(i+1)%5];T=B-A;T=T/np.linalg.norm(T);X=(P-A)@T;Y=(P-A)@np.array([-T[1],T[0]])
 if i==2:x,y=y,x
 F=-2*X+Y*(1/x-x);G=2*X+Y*(1/y-y)
 return F.argmax(),G.argmax()

if __name__=='__main__':
 best=(10,None);c=0;n=0;bad=[];none=0
 for u in np.linspace(1.64,2.81,200):
  for v in np.linspace(.0005,1/u-.0005,200):
   g=geom(u,v)
   if not g:continue
   L=farrootfast(g,1);M=farrootfast(g,2)
   for R,x,y in L:
    for S,a,b in M:
     if R*g['a']>g['y'] or S*g['b']>g['z']:continue
     c+=1
     p=support(g,R,S,x,y,1);q=support(g,R,S,a,b,2)
     if p!=(0,3) or q!=(1,4):continue
     n+=1
     z=Hcrit(g,R,S)
     if z is None:none+=1;continue
     if z[0]<best[0]:best=(z[0],{k:g[k] for k in ['u','v','w','a','b','y','z','k_v','k_w']},R,S,z);print('new best',best,flush=True)
     if z[0]<0:bad.append((g,R,S,z));print('BAD',u,v,R,S,z,flush=True)
  if int(u*100)%10==0:print('u',u,'candidates',c,'strict',n,'bad',len(bad),'no stable C',none,flush=True)
 print('best',best,'bad',len(bad),'total',c,n,'no stable C',none)
