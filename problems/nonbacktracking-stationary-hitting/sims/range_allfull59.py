"""Exact all-full one-virtual near-clique and finite-cut certificate."""
from range_q59 import *
from functools import lru_cache

def allfull(d,t,P):
 c,h,alpha,A0,w0,a,zeta,beta=P['c'],P['h'],P['alpha'],P['A0'],P['w0'],P['a'],P['zeta'],P['beta'];k=t-d
 # Near clique exact all-full one-virtual inequality from A82
 ell=d-k;mu=F(d*t,t-1);Hmax=F(t-2,d+1)+F(2,d)
 if ell>0:
  var=F(d*t)*(1-F(d,t-1))+4*(mu-d)+F(5,2)
  U=F(t-1)/mu**2+4/mu**3+var*(2*ell+mu)/(mu**3*ell**2)
  Wv=min(F(1),F(2,ell)/(2+a));zz=w0-(F(3,2)/(2+a)-F(1,2))*F(2,ell);virt=min(zz,(1-Wv)*zz)
  S=3*t*h[d]-(3-A0)-3*(Hmax+U)+virt-alpha
  if S>=0:return S,'near'
 # finite cut reserve. use inherited large_q formula.
 f=lambda u:u*(d+1-u)
 @lru_cache(None)
 def small(T):
  l=0;r=d//2
  while l<r:
   m=(l+r+1)//2
   if f(m)<=T:l=m
   else:r=m-1
  return l
 def large_q(K,u):
  S1=small(K+u);P1=d+1-S1
  if S1==d//2:return t-1
  S2=small(2*K+u);P2=d+1-S2;ans=0
  for L in range(2,t//P1+1):
   for U in range(min(L-2,t-L*P1)+1):
    mass=t-L*P1-U
    if S2<d//2 and 2*S2<P2:
     for A in range(mass//P2+1):
      sm=min(mass-A*P2,(L+U+A-1)*S2)
      ans=max(ans,L+U+A+sm-1)
    else:
     if S2<d//2 and mass<P2:mass=min(mass,(L+U-1)*S2)
     ans=max(ans,L+U+mass-1)
  return ans
 def upper(K,u):
  S1=small(K+u)
  if S1==d//2:return t-1
  sm=0
  for m in range(2,min(S1,t//2)+1):
   z=f(m)-K;sm+=min(t//m,u//z) if z>0 else t//m
  return min(t-1,sm+large_q(K,u))
 # use exact directed upper rounding of each summand to avoid huge rational denominators.
 cost=0
 for K in range(4,2*d-2,2):
  W=F(2,K)-F(2,K+2);delta=P['e'](K)-P['e'](K+2);ak=W-delta;Q=upper(K,2)
  if Q:cost+=hi(max(F(0),ak*Q-delta))
 H=3*h[d]-(P['C4'](d)-zeta)-P['l0'][d]
 S=t*H-zeta-F(cost,SCALE)-2*(P['leaf'](d,1)-P['l0'][d])-alpha
 return S,'cut'
