"""Exact directed-rounding scalar quotient parameters (Agent59)."""
from fractions import Fraction as F
import numpy as np
SCALE=10**10
def lo(x):return int((x*SCALE).__floor__())
def hi(x):return int((x*SCALE).__ceil__())
def setup(d,eps=None):
 assert 82<=d<=998 and d%2==0
 m=d//2;bs=np.arange(4,d+1,2,dtype=np.int64);w0=F(2,d+1);beta=F(1,d-1);zeta=F(1,2)-beta;gamma=F(1,2)-w0;A0=F(3,2)-w0;a=F(2,d);alpha=(1-a)/2
 sigma=A0/(1+a)-alpha-F(1,2)/(1+a)**2-a*a/(2*(1+a));sigp=sigma-F(2,d);base=3-A0+alpha+sigma
 lam=F(d-1,d-2)
 def A(k):
  z=d+1-k
  return F(z*(z-1),d*k*(d+1))/(1+d*lam)+F(z,z+1)/(1+(k-1)*lam)+F(k*(k-2),d*(z+1)*(d+2))/(1+(d+1)*lam)
 c=(F(2,3)-F(1,d)+A(d-2))/(d+2);M0=[F(0)]+[max(A(2*r)-(d+1)*c,r*(A(2)-(d+1)*c)) for r in range(1,m)];L=M0[-1]/(m-1)
 assert all(M0[r]<=r*L for r in range(1,m)) and M0[-1]==c-F(2,3)+F(1,d)
 assert all(M0[r]/r<=M0[r+1]/(r+1) for r in range(1,m-1)) # implies old superadditivity
 # Monotonic average implies superadditivity; the new linear floor preserves it.
 def potential(eps):
  M=[F(0)]+[max(M0[r],r*L-eps) for r in range(1,m)];h={b:F(1,d)+c-M[(d-b)//2] for b in range(2,d+1,2)}
  req={b:3*(h[b]-M[b//2])-(3-A0) for b in range(2,d,2)}
  return M,h,req
 if eps is None:
  # largest correction on 1/1000 grid meeting exact root compensation
  # all feasible smaller epsilon by monotonicity of R_b
  l,r=0,100
  while l<r:
   v=(l+r+1)//2;M,h,req=potential(F(v,1000));
   if base-F(2,d)>max(req.values())+3-A0 and base-F(4,d)>req[2]+3-A0:l=v
   else:r=v-1
  eps=F(l,1000)
 M,h,req=potential(eps)
 assert h[2]==F(2,3) and -2*(1+F(1,d-2))/(3*(3+F(2,d-2)))<=M[1]<=c
 assert base-F(2,d)>max(req.values())+3-A0 and base-F(4,d)>req[2]+3-A0
 assert sigma<=alpha+a and 2*(alpha+a)>=sigma+F(1,2)/(1+a)**2
 # exact canonical bead, as inherited
 n=d+1;k=1/(F(n)*(n-2));sw2=F((n-2)*(n-3),2)*w0*w0+2*(n-2)*(w0+k)**2;grad=2*(n-2)*k*k+F(4,n)*(F(n-1,n)+2*k)
 bead0=3*n*h[d]-(3-A0)-F(3,2)*(sw2+grad)+w0+F(1,n-2)
 kap=F(2,d-1)*(F((d-3)*(3*d+5),2*(d-1)*(d+1))+F(2,d-1)/(4*(d-1)*(1+a)))
 assert bead0>alpha and kap/(1+a)<F(1,6)/(1+a)**2 and kap/(2*(1+a))<F(2,d)
 def e(K):
  if K>=d:return F(0)
  s=K//2;return F(d*(d-2),2*(d-1)*s*(d-s)-d)-w0
 f=lambda t:t*(d+1-t)
 rh=[];Cs=[];ks=range(4,2*d-2,2);jgrid=np.arange(d+1,dtype=np.int64);XL=np.zeros(d+1,dtype=np.int64);XU=XL.copy();
 # round each slope/cap separately; monotone min/max preserve direction.
 for K in ks:
  delta=e(K)-e(K+2);W=F(2,K)-F(2,K+2);aa=W-delta
  assert aa>=0 and delta>=0
  if K<=d-4:
   assert aa<=F(d-4,2)*delta and delta>0
   rho=aa/(d+1);C=aa+2*delta
   pairs=[(aa/(d-4),aa*d/(d-4))];add=None
  elif K==d-2:
   bb=F(d-4,2)*delta;v=aa-bb;rho=(aa+3*v)/(d+4);C=aa+2*delta+5*(v-rho)
   assert v>=rho>0 and d*rho>=bb and max(v-d*rho,aa-(d+1)*rho)+v-rho<=0
   assert f(2)>K and f(d)>K and min(f(2),f(d-1))>2*K
   ap=max(F(d+1-t,f(t)-K) for t in (2,d));bp=max(F(d-t,f(t)-2*K) for t in (2,d-1))
   pairs=[(rho*ap,rho*(d-1)),(rho*bp,rho*(d-2)),(v-rho,2*(v-rho))];add=(delta/2,delta*(d-4)/2)
  else:
   S=max(s for s in range(1,5) if f(s)<=2*K);P=d+1-S;r=F(2*(S+1),d+1+2*S);rho=W*r;C=W*(1+(1-r)*(3*S+2))
   assert f(5)>2*K and min(f(2),f(d-1))>K and min(f(S+1),f(P-1))>2*K and min(f(S+1),f(2*S))>2*K and (S+1)-r*(P+S)<=0
   ap=max(F(d-t,f(t)-K) for t in (2,d-1));bp=max(F(P-t,f(t)-2*K) for t in (S+1,P-1));gp=max(F(t,f(t)-2*K) for t in (S+1,2*S))
   pairs=[(W*r*ap,W*r*(d-2)),(W*r*bp,W*r*(P-S-1)),(W*(1-r)*gp,W*(1-r)*2*S)];add=None
  assert rho>0 and C>0 and 0<rho<1 and 0<C<1
  rh.append(rho);Cs.append(C)
  # At most d terms, each integer product/cap <= 10*SCALE*d; safe int64.
  assert all(0<=p<=10 and 0<=q<=10 for p,q in pairs)
  assert add is None or all(0<=v<=10 for v in add)
  for X,rounder in ((XL,lo),(XU,hi)):
   X+=np.maximum.reduce([np.minimum(jgrid*rounder(p),rounder(q)) for p,q in pairs]);
   if add:X+=np.minimum(jgrid*rounder(add[0]),rounder(add[1]))
 # Conservative leaf increment and X increments; no giant fraction sum
 def leaf(b,k):
  mu=max(F(1),F((b-k)*(b+d-2),d*b-1));return (F(2,b)-beta)*((b-mu)/(b-1))**(b-1)
 l0={int(b):leaf(int(b),0) for b in bs}
 incX=max(int(XU[j+1])-int(XL[j]) for j in range(d));incL=max(hi((F(2,int(b))-beta)*min(F(int(b)+d-2,d*int(b)-1),F((int(b)-1)**2,d*int(b)-1))) for b in bs)
 inc=F(incX+incL,SCALE);V=e(4)+2*inc;eta=min(gamma-e(4),F(1,2))-2*inc
 assert eta>0 and sigp>V
 C4=lambda b:F(3,2)+w0*(1-F(b,2))
 H0=np.array([lo(3*h[int(b)]-(C4(int(b))-zeta)-l0[int(b)])-XU[d-int(b)] for b in bs],dtype=np.int64)
 # exact upper bound for aggregate saturation loss; array generated on demand
 rhi=np.array([hi(x) for x in rh],dtype=np.int64);clo=np.array([lo(x) for x in Cs],dtype=np.int64)
 def loss(t):return int(np.maximum(rhi*t-clo,0).sum())
 vf=e(4)+2*(leaf(d,1)-l0[d]+F(int(XU[1]),SCALE))
 Rhi=sum(int(i) for i in rhi)
 assert 5*d*Rhi+sum(int(i) for i in clo)<2**62
 assert max(abs(int(i)) for i in H0)*5*d<2**62
 assert H0[-1]>Rhi and min(H0[:-1])>Rhi
 # H0[t] - Loss monotone; use stronger exact per-defect bonus
 tmax=next(t for t in range(2,5*d) if t*int(H0[-1])-loss(t)>=max(hi(max(req.values())+zeta),hi(alpha+V+zeta)))
 return locals()
