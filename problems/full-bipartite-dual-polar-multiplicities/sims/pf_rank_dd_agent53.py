#!/usr/bin/env python3
"""Nonsingular second-rank divided-difference checker.
Uses exactly the dyadic intervals, inverse residual, monotone threshold tubes
and tail model from pf_rank_interval53.py. DD jets use total r derivative.
"""
from pf_rank_interval53 import *
import time
JZ2=(Z,Z,Z); JO2=(O,Z,Z)
def jadd(a,b):return add(a[0],b[0]),add(a[1],b[1]),add(a[2],b[2])
def jneg(a):return neg(a[0]),neg(a[1]),neg(a[2])
def jsub(a,b):return sub(a[0],b[0]),sub(a[1],b[1]),sub(a[2],b[2])
def jmul(a,b):
 if a==JO2:return b
 if b==JO2:return a
 if a==JZ2 or b==JZ2:return JZ2
 return mul(a[0],b[0]),add(mul(a[0],b[1]),mul(a[1],b[0])),add(mul(a[0],b[2]),mul(a[2],b[0]))
def jdiv(a,b):
 v=div(a[0],b[0]);return v,div(sub(a[1],mul(v,b[1])),b[0]),div(sub(a[2],mul(v,b[2])),b[0])

def coeff_dd(r,u,Q,n,lam=None,order=1):
 # values at Q,rQ,r^2Q, first dd at Q,rQ and rQ,r^2Q, second dd
 # order 1 uses only (value0,value1,dd01). dd=[f(x1)-f(x0)]/(x1-x0)
 if lam is not None:
  A,B,C,D,N,one,zero=jadd,jsub,jmul,jdiv,jneg,JO2,JZ2
  r=(r,O,Z);u=(u,Z,O);Q=(Q,lam,Z)
 else:A,B,C,D,N,one,zero=add,sub,mul,div,neg,O,Z
 def power(a,m):
  p=[one]
  for _ in range(m):p.append(C(p[-1],a))
  return p
 rr=power(r,max(n,n*(n-2)//8));uu=C(u,u);vv=A(u,uu)
 f=[one,one];L=[one]
 for j in range(2,n+1):f.append(A(f[-1],C(C(vv,B(one,rr[j-1])),f[-2])))
 for j in range(1,n+1):L.append(C(L[-1],B(one,rr[j])))
 F=[D(f[j],L[j]) for j in range(n+1)]
 q1=C(r,Q)
 if order==1:
  identity=(one,one,zero)
  def prod(a,b):return C(a[0],b[0]),C(a[1],b[1]),A(C(a[0],b[2]),C(a[2],b[1]))
  def lin(c,d):return A(c,C(d,Q)),A(c,C(d,q1)),d
 else:
  q2=C(r,q1);identity=(one,one,one,zero,zero,zero)
  def prod(a,b):
   return (C(a[0],b[0]),C(a[1],b[1]),C(a[2],b[2]),A(C(a[0],b[3]),C(a[3],b[1])),A(C(a[1],b[4]),C(a[4],b[2])),A(A(C(a[0],b[5]),C(a[3],b[4])),C(a[5],b[2])))
  def lin(c,d):return A(c,C(d,Q)),A(c,C(d,q1)),A(c,C(d,q2)),d,d,zero
 p=[identity]
 for j in range(1,n+1):p.append(prod(p[-1],lin(rr[j-1],N(r))))
 W=[identity];w=lin(zero,uu)
 for h in range(1,n//2+1):W.append(prod(W[-1],w))
 W=[tuple(C(x,D(rr[h*(h-1)//2],L[h])) for x in W[h]) for h in range(len(W))]
 result=[identity]
 for j in range(1,n+1):
  val=(zero,)*len(identity)
  for h in range(j//2+1):
   part=prod(W[h],p[j-h]);val=tuple(A(x,C(y,F[j-2*h])) for x,y in zip(val,part))
  if j%2:val=tuple(N(x) for x in val)
  result.append(val)
 return list(zip(*result))

def dd_eval(r,u,Q,n,lam=None,order=1):
 if lam is None:
  gs=coeff_dd(r,u,Q,n,order=order)
  if order==1:
   g0,g1,g01=gs;h0=inv_series(g0);h1=inv_series(g1)
   K=dot(conv(h0,h1,n),g01,n)
   return K,h0[n],h1[n]
  g0,g1,g2,g01,g12,g012=gs;h0=inv_series(g0);h1=inv_series(g1);h2=inv_series(g2)
  L=dot(conv(h0,h2,n),[sub(a,b) for a,b in zip(conv(conv(g01,g12,n),h1,n),g012)],n)
  return L,h2
 assert order==1
 g0,g1,g01=coeff_dd(r,u,Q,n,lam=lam)
 def hinv(g):
  a=[v[0] for v in g];h=inv_series(a);hh=conv(h,h,n)
  return list(zip(h,*[[neg(v) for v in conv([x[i] for x in g],hh,n)] for i in (1,2)]))
 def cv(a,b):
  av=[x[0] for x in a];bv=[x[0] for x in b];v=conv(av,bv,n)
  return list(zip(v,*[[add(x,y) for x,y in zip(conv([x[i] for x in a],bv,n),conv(av,[x[i] for x in b],n))] for i in (1,2)]))
 h0=hinv(g0);h1=hinv(g1);K=JZ2
 for a,b in zip(cv(h0,h1),reversed(g01)):K=jadd(K,jmul(a,b))
 return K,h0[n],h1[n]

class DDChecker(Checker):
 def endpoints(self,d):
  for rp,sgn in [(S//2,-1),(S//4,1)]:
   a,b=self.pair(rp,d)
   if d and (a[1]<b[0] if sgn>0 else b[1]<a[0]):continue
   y=b[:2] if sgn>0 else a[:2];assert y[1]<S
   x=point(rp);q,_=self.qbox(x,d);k,*_=dd_eval(x,y,q,self.n)
   assert k[0]>0 if sgn>0 else k[1]<0,('endpoint',self.n,d,sgn,fmt(k),fmt(y))
 def run(self,d):
  self.endpoints(d);l=S//16;h=S//2;stack=[(l,h,self.pair(l,d),self.pair(h,d),0)];c=[0]*5;depthmax=0;start=time.monotonic()
  while stack:
   l,h,al,ah,depth=stack.pop();c[0]+=1;depthmax=max(depthmax,depth)
   if ah[0][2] or ah[1][2]:c[1]+=1;continue
   y=max(ah[0][0],ah[1][0]),min(al[0][1],al[1][1])
   if y[0]>y[1]:c[2]+=1;continue
   x=l,h;q,lam=self.qbox(x,d)
   try:
    k,p,p1=dd_eval(x,y,q,self.n)
    if nz(k) or nz(p) or nz(p1):c[3]+=1;continue
    kj,pj,_=dd_eval(x,y,q,self.n,lam=lam)
    J=sub(mul(kj[1],pj[2]),mul(kj[2],pj[1]))
    if pos(J):
     L,h2=dd_eval(x,y,q,self.n,order=2)
     if pos(L) and all(pos(a) for a in h2[:-1]):c[4]+=1;continue
   except WideBox:pass
   m=(l+h)//2
   if depth>=35 or m==l or c[0]>500000:raise RuntimeError(('failed box',self.n,d,depth,fmt(x),fmt(y),fmt(q)))
   am=self.pair(m,d);stack.append((m,h,am,ah,depth+1));stack.append((l,m,al,am,depth+1))
   if c[0]%1000==0:print('progress',self.n,d,c,'sec',round(time.monotonic()-start,1),flush=True)
  assert sum(c[1:])==(c[0]+1)//2 and c[4]>0
  print('PASS',self.n,d or f'tail>={self.M}',*c,'depth',depthmax,'seconds',round(time.monotonic()-start,2),flush=True)

if __name__=='__main__':
 n=int(sys.argv[1]) if len(sys.argv)>1 else 21;M=int(sys.argv[2]) if len(sys.argv)>2 else 17
 c=DDChecker(n,M)
 for d in list(map(int,os.environ.get('PF_D','').split(','))) if os.environ.get('PF_D') else list(range(4,M))+[0]:c.run(d)
