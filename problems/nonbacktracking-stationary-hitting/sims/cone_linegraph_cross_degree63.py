"""Exact all-cross-degree certificate for Agent 63's regular line-graph bound.

This standard-library program proves polynomial positivity, with no numerical
solver or finite graph census. Paired manuscript supplies the matrix argument.
Internal monomials use (r,T,v,b), X=r(T+2), u=rT+1. The contradiction region is
T=2b-2+2v/3+z, r=3+q, v=1+p, b=2+h, all p,q,h,z nonnegative.
"""
from collections import defaultdict
from fractions import Fraction as Q
from math import comb
import time

# Six bits per exponent. Every multiplication checks the actual degree bounds,
# so integer key addition cannot carry into an adjacent exponent field.
WIDTH=6
BASE=1<<WIDTH
PLACES=tuple(BASE**i for i in range(4))
def deg(k,i):return (k//PLACES[i])%BASE
def const(c):return {0:c} if c else {}
def var(i):return {PLACES[i]:1}
def add(*ps):
 out=defaultdict(int)
 for p in ps:
  for m,c in p.items():out[m]+=c
 return {m:c for m,c in out.items() if c}
def scale(p,c):return {m:a*c for m,a in p.items() if a*c}
def sub(p,q):return add(p,scale(q,-1))
def mul(*ps):
 out=const(1)
 for p in ps:
  if not p:return {}
  for i in range(4):
   assert max(deg(k,i) for k in out)+max(deg(k,i) for k in p)<BASE
  nxt=defaultdict(int)
  for ka,ca in out.items():
   for kb,cb in p.items():nxt[ka+kb]+=ca*cb
  out={k:c for k,c in nxt.items() if c}
 return out
def power(p,n):
 out=const(1)
 for _ in range(n):out=mul(out,p)
 return out
def at(p,vals):
 return sum(c*vals[0]**deg(k,0)*vals[1]**deg(k,1)*vals[2]**deg(k,2)*vals[3]**deg(k,3) for k,c in p.items())

def build():
 r,T,v,b=map(var,range(4));one=const(1);two=const(2)
 X=mul(r,add(T,two));u=add(mul(r,T),one)
 q=add(b,one);T0=sub(add(mul(u,v),power(b,2)),one);e=add(v,q);ue=mul(u,e)
 C=sub(mul(u,add(v,b)),q);R=add(mul(e,C),T0)
 XT=mul(X,T0);Z=mul(XT,ue);S=sub(add(X,u),one)
 alpha=sub(sub(Z,mul(b,q,ue)),mul(q,XT))
 beta=sub(mul(XT,sub(e,one)),mul(b,q,e))
 em2=sub(e,two);um2q=sub(ue,scale(q,2))
 W=add(mul(XT,C,em2),mul(b,u,beta,em2),scale(mul(v,beta,C),2))
 Hd=mul(q,alpha,S,um2q,C,W)
 Hn=add(mul(q,Z,S,um2q,C,W),scale(mul(q,power(u,2),X,e,alpha,C,W),2),mul(u,e,sub(mul(u,v),q),alpha,um2q,add(mul(S,C,add(mul(XT,em2),scale(mul(v,beta),2))),scale(mul(sub(b,one),u,X,beta,em2),2))))
 XTmbq=sub(XT,mul(b,q));QT=add(mul(b,ue,XTmbq),mul(XT,sub(T0,mul(b,q))))
 Phid=mul(S,power(Z,2),R,XTmbq)
 Phin=add(mul(q,X,alpha,sub(mul(add(XT,mul(b,ue)),R),scale(mul(b,T0,ue),2)),XTmbq),mul(q,sub(u,one),alpha,X,QT,R),scale(mul(X,u,add(mul(b,q,power(u,2),power(e,3),C,sub(XT,scale(mul(b,q),2))),mul(power(q,2),power(sub(XT,mul(b,ue)),2),R)),XTmbq),-1))
 den=mul(Hd,Phid);num=sub(den,mul(Hn,Phin))
 return num,den,(Hn,Hd,Phin,Phid)

def transform(p):
 M=max(deg(k,1) for k in p);byT=[{} for _ in range(M+1)]
 for k,c in p.items():
  j=deg(k,1);byT[j][k-j*PLACES[1]]=c
 # 3^M p(r,(3z+2v+6b-6)/3,v,b), evaluated by Horner's rule.
 linear=add(scale(var(1),3),scale(var(2),2),scale(var(3),6),const(-6))
 out={}
 for j in range(M,-1,-1):out=add(mul(out,linear),scale(byT[j],3**(M-j)))
 for ix,shift in [(0,3),(2,1),(3,2)]:
  nxt=defaultdict(int);degree=max(deg(k,ix) for k in out)
  table=[[(j,comb(d,j)*shift**(d-j)) for j in range(d+1)] for d in range(degree+1)]
  for k,c in out.items():
   d=deg(k,ix);base=k-d*PLACES[ix]
   for j,a in table[d]:nxt[base+j*PLACES[ix]]+=c*a
  out={k:c for k,c in nxt.items() if c}
 return M,out

def direct(X,u,v,b):
 a=u*v/(b+1)-1;Y=X*a/b;s=X+Y;d=u*(v+b+1)/(b+1);e=v+b+1
 t=1/s;w=1/d;vo=1/e;h=X/s;M=h*d+(1-h)*e
 ci=1/(1-2*w);co=1/(1-2*vo);c=1/(1-w-vo)
 Gi=1/(1-t-w);Go=1/(1-t-vo)
 D=(1-t-w)*(w+t-2*t/(M+1));U=(1-2*t)*t/(1+1/M)+(w-t)**2
 QQ=(1-t-w)*(h+(1-h)*w/(1-t));delta=D-U;AA=QQ-X*U;zeta=delta-AA
 ratio=(u-1)/(X+u-1);rho=((2-b)*X+b*(u-1))/(X+u-1)
 H=Gi+2*u*X*ci/(X+u-1)+a*c-c*c*a*rho/(Go+b*c+2*v*co)
 phi=delta-ratio*zeta
 return H,phi

def quantization_checks():
 # Independent integer degree vectors, not a premise replacing the proof.
 from itertools import product
 count=0
 for N in range(3,8):
  for ds in product(range(3),repeat=N):
   total=sum(ds);ell,t=divmod(total,N)
   left=N*sum(x*x for x in ds)-total*total
   assert left>=t*(N-t)
   if all(x in (ell,ell+1) for x in ds):assert left==t*(N-t)
   count+=1
 return count

if __name__=='__main__':
 start=time.time();num,den,parts=build()
 print('raw polynomial terms',len(num),len(den),'seconds',round(time.time()-start,3),flush=True)
 assert (len(num),len(den))==(21598,21967)
 Hn,Hd,Phin,Phid=parts
 probes=[(3,3,2,2),(4,5,3,3),(7,Q(11,2),8,7),(31,Q(23,3),Q(7,2),100)]
 for r0,T0,v0,b0 in probes:
  vals=tuple(map(Q,(r0,T0,v0,b0)));X=vals[0]*(vals[1]+2);u=vals[0]*vals[1]+1
  H,phi=direct(X,u,vals[2],vals[3])
  assert H==at(Hn,vals)/at(Hd,vals)
  assert phi==at(Phin,vals)/at(Phid,vals)
  assert 1-H*phi==at(num,vals)/at(den,vals)
 print('independent exact scalar reconstructions PASS',flush=True)
 for name,p in [('num',num),('den',den)]:
  M,cc=transform(p)
  print(name,'scale3',M,'terms',len(cc),'minimum',min(cc.values()),'constant',cc.get(0),'seconds',round(time.time()-start,3),flush=True)
  assert min(cc.values())>0 and cc.get(0,0)>0
 print('integer degree variance diagnostics',quantization_checks(),'vectors PASS',flush=True)
 print('PASS all-cross-degree line-graph obstruction',round(time.time()-start,3),'seconds',flush=True)
