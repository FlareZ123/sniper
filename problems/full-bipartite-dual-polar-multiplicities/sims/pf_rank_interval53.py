#!/usr/bin/env python3
"""Exact directed dyadic rank-step series interval certificate."""
from time import monotonic
import sys,os
BITS=int(os.environ.get('PF_BITS','112')); S=1<<BITS
Z=(0,0); O=(S,S)
def const(n,d=1):return n*S//d,-((-n*S)//d)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return a[0]-b[1],a[1]-b[0]
def mul(a,b):
 if a==Z or b==Z:return Z
 if a==O:return b
 if b==O:return a
 if a[0]>=0:
  if b[0]>=0:return (a[0]*b[0])>>BITS,-((-a[1]*b[1])>>BITS)
  if b[1]<=0:return (a[1]*b[0])>>BITS,-((-a[0]*b[1])>>BITS)
  return (a[1]*b[0])>>BITS,-((-a[1]*b[1])>>BITS)
 if a[1]<=0:
  if b[0]>=0:return (a[0]*b[1])>>BITS,-((-a[1]*b[0])>>BITS)
  if b[1]<=0:return (a[1]*b[1])>>BITS,-((-a[0]*b[0])>>BITS)
  return (a[0]*b[1])>>BITS,-((-a[0]*b[0])>>BITS)
 if b[0]>=0:return (a[0]*b[1])>>BITS,-((-a[1]*b[1])>>BITS)
 if b[1]<=0:return (a[1]*b[0])>>BITS,-((-a[0]*b[0])>>BITS)
 return min(a[0]*b[1],a[1]*b[0])>>BITS,-((-max(a[0]*b[0],a[1]*b[1]))>>BITS)
def div(a,b):
 assert b[0]>0,(a,b)
 return (a[0]*S//(b[1] if a[0]>=0 else b[0]),-((-a[1]*S)//(b[0] if a[1]>=0 else b[1])))
def pos(a):return a[0]>0
def nz(a):return a[0]>0 or a[1]<0
def point(a):return a,a
def mid(a):return (a[0]+a[1])//2
def scale(a,k):return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def fmt(a):return tuple(float(x/S) for x in a)
def ps(a,n):
 p=[O]
 for _ in range(n):p.append(mul(p[-1],a))
 return p

# A jet is a value followed by three first partial derivatives.
def jc(a):return (a,Z,Z,Z)
def jv(a,i):return (a,)+tuple(O if j==i else Z for j in range(3))
def ja(a,b):return tuple(add(x,y) for x,y in zip(a,b))
def jn(a):return tuple(neg(x) for x in a)
def js(a,b):return tuple(sub(x,y) for x,y in zip(a,b))
def jm(a,b):
 if a==JO:return b
 if b==JO:return a
 if a==JZ or b==JZ:return JZ
 return (mul(a[0],b[0]),)+tuple(add(mul(a[0],b[i]),mul(a[i],b[0])) for i in range(1,4))
def jd(a,b):
 v=div(a[0],b[0]);return (v,)+tuple(div(sub(a[i],mul(v,b[i])),b[0]) for i in range(1,4))
def jp(a,n):
 p=[JO]
 for _ in range(n):p.append(jm(p[-1],a))
 return p
JO=jc(O);JZ=jc(Z)

def coeff(r,u,Q,n,jet=False,needS=False):
 if jet:A,B,C,D,P,one,zero=ja,js,jm,jd,jp,JO,JZ
 else:A,B,C,D,P,one,zero=add,sub,mul,div,ps,O,Z
 rr=P(r,max(n,n*(n-2)//8)); uu=C(u,u);vv=A(u,uu)
 f=[one,one]
 for j in range(2,n+1):f.append(A(f[-1],C(C(vv,B(one,rr[j-1])),f[-2])))
 L=[one];p=[one];rq=C(r,Q)
 for j in range(1,n+1):L.append(C(L[-1],B(one,rr[j])));p.append(C(p[-1],B(rr[j-1],rq)))
 F=[D(f[j],L[j]) for j in range(n+1)]
 W=P(C(uu,Q),n//2)
 for h in range(1,len(W)):W[h]=D(C(W[h],rr[h*(h-1)//2]),L[h])
 G=[one];V=[one]
 for j in range(1,n+1):
  g=s=zero
  for h in range(j//2+1):
   t=C(C(F[j-2*h],W[h]),p[j-h]);g=A(g,t)
   if needS:s=A(s,C(t,rr[j-h]))
  G.append(g);V.append(s)
 return G,V if needS else None

def conv(a,b,n):
 c=[]
 for j in range(n+1):c.append(dot(a,b,j))
 return c
def dot(a,b,n):
 x=Z
 for i in range(max(0,n-len(b)+1),min(len(a)-1,n)+1):x=add(x,mul(a[i],b[n-i]))
 return x

def inv_series(a):
 # Dyadic approximation P, treated as exact. Residual R=aP-1 and Neumann
 # majorant give all inverse coefficients without alternating interval wrap.
 n=len(a)-1;assert a[0]==O
 p=[S];am=[mid(x) for x in a]
 for j in range(1,n+1):p.append(-sum(am[i]*p[j-i] for i in range(1,j+1))//S)
 err=[0]
 for j in range(1,n+1):
  lo=hi=0
  for i in range(1,j+1):
   v=p[j-i];x,y=a[i]
   if v>=0:lo+=x*v;hi+=y*v
   else:lo+=y*v;hi+=x*v
  lo=(lo>>BITS)+p[j];hi=-((-hi)>>BITS)+p[j]
  err.append(max(-lo,hi))
 w=[S];out=[O]
 for j in range(1,n+1):
  w.append(-((-sum(err[i]*w[j-i] for i in range(1,j+1)))>>BITS))
  e=-((-sum(abs(p[j-i])*w[i] for i in range(1,j+1)))>>BITS)
  out.append((p[j]-e,p[j]+e))
  if max(abs(x) for x in out[-1]).bit_length()>BITS+100:raise WideBox
 return out
class WideBox(Exception):pass

def signed(g):return [x if i%2==0 else neg(x) for i,x in enumerate(g)]
def jsigned(g):return [x if i%2==0 else jn(x) for i,x in enumerate(g)]
def hs(r,u,Q,n):return inv_series(signed(coeff(r,u,Q,n)[0]))

def rank_coeff(r,u,d,n):
 rs=ps(r,max(2*n,2*d));uu=mul(u,u);vv=add(u,uu)
 a=[O]+[Z]*n;b=[O,O,uu]+[Z]*max(0,n-2);b=b[:n+1]
 for i in range(2,d+1):
  qq=rs[i-1];t=mul(sub(O,qq),add(mul(vv,r),mul(uu,qq)));z=mul(uu,rs[2*(i-1)])
  c=[]
  for j in range(n+1):
   v=mul(b[j],rs[j]);
   if j:v=add(v,mul(b[j-1],rs[j-1]))
   if j>=2:v=add(v,add(mul(z,mul(b[j-2],rs[j-2])),mul(t,mul(a[j-2],rs[2*(j-2)]))))
   c.append(v)
  a,b=b,c
 return b

def h_rank(r,u,d,n):return inv_series(signed(rank_coeff(r,u,d,n))) if d else hs(r,u,Z,n)

def kval(r,u,Q,n,jet=False):
 # K = (h_R(rQ)-h_R(Q))/(Q(1-r)); exact series rank step, including Q=0.
 if jet:
  x,y,z=jv(r,0),jv(u,1),jv(Q,2);rq=jm(x,z);gg,_=coeff(x,y,z,n,True);gg1,_=coeff(x,y,rq,n,True)
  g=jsigned(gg);g1=jsigned(gg1)
  a=[v[0] for v in g];a1=[v[0] for v in g1];h=inv_series(a);h1=inv_series(a1)
  h2=conv(h,h,n);h12=conv(h1,h1,n)
  hh=list(zip(h,*[[neg(v) for v in conv([v[i] for v in g],h2,n)] for i in range(1,4)]))
  hh1=list(zip(h1,*[[neg(v) for v in conv([v[i] for v in g1],h12,n)] for i in range(1,4)]))
  A,B,C,D,P,one,zero=ja,js,jm,jd,jp,JO,JZ
 else:
  x,y,z=r,u,Q;rq=mul(x,z);gg,_=coeff(x,y,z,n);gg1,_=coeff(x,y,rq,n)
  g=signed(gg);g1=signed(gg1);hh=inv_series(g);hh1=inv_series(g1)
  A,B,C,D,P,one,zero=add,sub,mul,div,ps,O,Z
 rr=P(x,n);yy=C(y,y);v=A(y,yy)
 aa=A(B(v,D(yy,x)),C(rq,yy));bb=C(z,yy);cc=C(C(rq,rq),C(z,C(yy,yy)))
 # B=G_Q(-rz)H_QH_rQ. Use the finite three-term recurrence to
 # eliminate the shifted rank-Q/r term from the divided difference.
 def cv(a,b,n):
  if not jet:return conv(a,b,n)
  val=conv([x[0] for x in a],[x[0] for x in b],n)
  return list(zip(val,*[[add(x,y) for x,y in zip(conv([x[i] for x in a],[x[0] for x in b],n),conv([x[0] for x in a],[x[i] for x in b],n))] for i in range(1,4)]))
 def dt(a,b,n):
  if not jet:return dot(a,b,n)
  z=zero
  for i in range(n+1):z=A(z,C(a[i],b[n-i]))
  return z
 f=cv(hh,hh1,n-2);p=[C(rr[j],g[j]) for j in range(n-1)]
 k=C(D(x,B(one,x)),A(B(B(B(A(hh1[n-1],C(C(rq,v),hh1[n-2])),C(bb,hh[n-2])),C(aa,dt(p,f,n-2))),C(bb,dt(p,f,n-3))),C(cc,dt(p,f,n-4))))
 return k,hh[n],hh1[n]

def classify(h):
 if any(x[1]<0 for x in h):return -1
 if all(pos(x) for x in h):return 1
 return 0

def approximate_threshold(r,d,n):
 # Floating arithmetic proposes a bracket only. Exact signs below accept it.
 import numpy as np
 r=float(r/S);rp=np.array([r**i for i in range(n+1)]);rp2=rp*rp
 L=[1.]
 for j in range(1,n+1):L.append(L[-1]*(1-r**j))
 p=[1.]
 for j in range(1,n+1):p.append(p[-1]*r**(j-1))
 def pred(u):
  v=u+u*u;w=u*u
  if d:
   a=np.zeros(n+1);b=a.copy();a[0]=1;b[:3]=1,1,w
   for i in range(2,d+1):
    z=r**(i-1);c=b*rp;c[1:]+=b[:-1]*rp[:-1];c[2:]+=w*z*z*b[:-2]*rp[:-2]+(1-z)*(v*r+w*z)*a[:-2]*rp2[:-2];a,b=b,c
  else:
   f=[1.,1.]
   for j in range(2,n+1):f.append(f[-1]+v*(1-r**(j-1))*f[-2])
   b=np.array([f[j]*p[j]/L[j] for j in range(n+1)])
  b[::2]*=-1;h=np.empty(n+1);h[0]=1
  for j in range(1,n+1):
   h[j]=np.dot(b[1:j+1],h[j-1::-1])
   if h[j]<=0:return False
  return True
 a,b=1/16,1.
 for _ in range(42):
  m=(a+b)/2
  if pred(m):a=m
  else:b=m
 return int((a+b)/2*S)

class Checker:
 def __init__(self,n,M=10):self.n=n;self.M=M;self.cache={}
 def qbox(self,x,d):
  p=ps(x,d-1 if d else self.M-1)
  return (p[-1],scale(p[-2],d-1)) if d else ((0,p[-1][1]),(0,scale(p[-2],self.M-1)[1]))
 def status(self,rp,up,d):
  try:return classify(h_rank(point(rp),point(up),d,self.n))
  except WideBox:return 0
 def bracket1(self,rp,d):
  key=rp,d
  if key in self.cache:return self.cache[key]
  if self.status(rp,S,d)==1:v=S,S,True
  else:
   a=S//16;b=S;assert self.status(rp,a,d)==1,('lower',self.n,rp,d)
   try:
    m=approximate_threshold(rp,d,self.n);step=S//(1<<34)
    for _ in range(12):
     lo=max(a,m-step);hi=min(b,m+step)
     if self.status(rp,lo,d)==1 and (hi==S or self.status(rp,hi,d)==-1):a,b=lo,hi;break
     step*=2
   except (ImportError,ArithmeticError,ValueError):pass
   while b-a>S//(1<<32):
    m=(a+b)//2;s=self.status(rp,m,d)
    if s==0:
     m=(2*a+b)//3;s=self.status(rp,m,d)
     if s==0:m=(a+2*b)//3;s=self.status(rp,m,d)
     assert s!=0,('ambiguous',self.n,rp,d,a,b)
    if s>0:a=m
    else:b=m
   v=a,b,False
  self.cache[key]=v;return v
 def tailstatus(self,rp,up):
  try:
   from qmodel import hm
   return classify(hm(point(rp),point(up),point(self.qbox(point(rp),0)[0][1]),self.n))
  except WideBox:return 0
 def bracket(self,rp,d):
  if d:return self.bracket1(rp,d)
  key=rp,-1
  if key in self.cache:return self.cache[key]
  if self.tailstatus(rp,S)==1:v=S,S,True
  else:
   a,b,_=self.bracket1(rp,0);step=S//(1<<28);lo=a;hi=b
   while self.tailstatus(rp,lo)!=1:
    lo=max(S//16,a-step);step*=2
    if lo==S//16 and self.tailstatus(rp,lo)!=1:raise RuntimeError('tail lower')
   step=S//(1<<28)
   while hi<S and self.tailstatus(rp,hi)!=-1:hi=min(S,b+step);step*=2
   v=lo,hi,False
  self.cache[key]=v;return v
 def pair(self,rp,d):return self.bracket(rp,d),self.bracket(rp,d+1 if d else 0)
 def endpoints(self,d):
  for rp,sgn in [(S//2,-1),(S//4,1)]:
   a,b=self.pair(rp,d)
   if d and (a[1]<b[0] if sgn>0 else b[1]<a[0]):continue
   # Negative K at the rank-D boundary (positive K at rank D+1's)
   # proves the other rank fails at least one edge. No lower-edge test needed.
   y=b[:2] if sgn>0 else a[:2];assert y[1]<S
   x=point(rp);q,_=self.qbox(x,d);k,*_=kval(x,y,q,self.n)
   assert k[0]>0 if sgn>0 else k[1]<0,('endpoint',self.n,d,sgn,fmt(k),fmt(y))
 def run(self,d):
  self.endpoints(d);l=S//16;h=S//2;stack=[(l,h,self.pair(l,d),self.pair(h,d),0)];c=[0]*5;depthmax=0;start=monotonic()
  while stack:
   l,h,al,ah,depth=stack.pop();c[0]+=1;depthmax=max(depthmax,depth)
   if ah[0][2] or ah[1][2]:c[1]+=1;continue
   y=max(ah[0][0],ah[1][0]),min(al[0][1],al[1][1])
   if y[0]>y[1]:c[2]+=1;continue
   x=l,h;q,lam=self.qbox(x,d)
   try:
    k,p,p1=kval(x,y,q,self.n)
    if nz(k) or nz(p) or nz(p1):c[3]+=1;continue
    kj,pj,_=kval(x,y,q,self.n,True)
    kt=add(kj[1],mul(lam,kj[3]));pt=add(pj[1],mul(lam,pj[3]));J=sub(mul(kt,pj[2]),mul(kj[2],pt))
    if pos(J):
     qg=mul(x,q)[0],q[1]
     order=pos(kval(x,y,mul(x,q),self.n)[0]) if d else False
     if not order:order=kval(x,y,qg,self.n,True)[0][3][1]<0
     if order and all(pos(a) for a in hs(x,y,mul(mul(x,x),q),self.n-1)):
      c[4]+=1;continue
   except WideBox:pass
   m=(l+h)//2
   if depth>=35 or m==l or c[0]>500000:raise RuntimeError(('failed box',self.n,d,depth,fmt(x),fmt(y),fmt(q)))
   am=self.pair(m,d);stack.append((m,h,am,ah,depth+1));stack.append((l,m,al,am,depth+1))
   if c[0]%1000==0:print('progress',self.n,d,c,'sec',round(monotonic()-start,1),flush=True)
  assert sum(c[1:])==(c[0]+1)//2 and c[4]>0
  print('PASS',self.n,d or f'tail>={self.M}',*c,'depth',depthmax,'seconds',round(monotonic()-start,2),flush=True)

if __name__=='__main__':
 n=int(sys.argv[1]) if len(sys.argv)>1 else 16;M=int(sys.argv[2]) if len(sys.argv)>2 else 10
 c=Checker(n,M)
 for d in list(map(int,os.environ.get('PF_D','').split(','))) if os.environ.get('PF_D') else list(range(4,M))+[0]:c.run(d)
