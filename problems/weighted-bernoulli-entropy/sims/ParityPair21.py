import numpy as np
import math,random
# exact analytic floating formulas for pair losses and normalized noise curvature
# use p<=.5 and p,q derivatives

def calc(m,d,rs,p):
 s=1-2*p;y=1-s*s;t=p*(1-p)
 # support masses x,z and logs derivatives
 a=(m+d)//2;b=m-a
 x=p**a*(1-p)**b;z=p**b*(1-p)**a
 lx=a/p-b/(1-p);lz=b/p-a/(1-p)
 llx=-a/p**2-b/(1-p)**2;llz=-b/p**2-a/(1-p)**2
 # product parity mass A,B over each sign configuration
 A=np.ones(1);B=A.copy();LA=np.zeros(1);LB=LA.copy();LLA=LA.copy();LLB=LA.copy();N=0
 for r in rs:
  v=s**r;vp=-2*r*s**(r-1);vpp=4*r*(r-1)*s**(r-2) if r>1 else 0
  hi=(1+v)/2;lo=(1-v)/2
  if lo==0:return None
  N+=t*(vp*vp/(1-v*v)+vpp*math.atanh(v))
  ah=vp/(1+v);al=-vp/(1-v);bh=vpp/(1+v)-ah*ah;bl=-vpp/(1-v)-al*al
  A=np.r_[A*hi,A*lo];B=np.r_[B*lo,B*hi]
  LA=np.r_[LA+ah,LA+al];LB=np.r_[LB+al,LB+ah]
  LLA=np.r_[LLA+bh,LLA+bl];LLB=np.r_[LLB+bl,LLB+bh]
 X=x*A;Z=z*B;LX=LA+lx;LZ=LB+lz
 Xpp=X*(LX**2+LLA+llx);Zpp=Z*(LZ**2+LLB+llz)
 lossc=t*np.sum(-Xpp*np.log1p(Z/X)-Zpp*np.log1p(X/Z)+(X*Z/(X+Z))*(LX-LZ)**2)
 coeff=2**(1-m);L=math.log(2)
 budget=coeff*(m*L+(1-L)*d*d+N)
 return lossc,budget,(lossc-budget)/coeff
if __name__=='__main__':
 rng=random.Random(42);worst=(-1e100,None)
 for i in range(60000):
  m=rng.randint(2,30);d=rng.randrange(m%2,m+1,2);rs=[rng.randint(1,rng.choice([2,10,100,1000])) for j in range(rng.randint(1,8))];p=10**rng.uniform(-4,math.log10(.5)) if i%2 else rng.uniform(.0001,.5)
  v=calc(m,d,rs,p)
  if v and v[2]>worst[0]:worst=v[2],(m,d,rs,p,v)
  if v and v[2]>1e-8:
   print('FAIL',worst,flush=True);break
 else:print('PASS',worst)
