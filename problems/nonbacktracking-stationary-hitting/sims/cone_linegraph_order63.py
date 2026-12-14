"""Exact standard-library certificate for Agent 63's b=1 line-graph bound.

Internal polynomial variables are (r, T, v), with X=r(T+2), u=rT+1.
The final substitution is T=2v/3+z, r=3+q, v=2+p.

No numerical solver, graph census, external package, or floating-point
correctness premise is used. Runtime timing is informational only.
The paired manuscript states every graph and matrix premise separately.
"""
from collections import defaultdict
from math import comb
from fractions import Fraction as Q
import time

def const(c): return {(0,0,0):c} if c else {}
def var(i): return {tuple(int(j==i) for j in range(3)):1}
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
  nxt=defaultdict(int)
  for a,ca in out.items():
   for b,cb in p.items():nxt[tuple(a[i]+b[i] for i in range(3))]+=ca*cb
  out={m:c for m,c in nxt.items() if c}
 return out
def power(p,n):
 out=const(1)
 for _ in range(n):out=mul(out,p)
 return out
def at(p,vals):return sum(c*vals[0]**m[0]*vals[1]**m[1]*vals[2]**m[2] for m,c in p.items())

def build():
 r,T,v=map(var,range(3));one=const(1);two=const(2);four=const(4)
 X=mul(r,add(T,two));u=add(mul(r,T),one)
 vp2=add(v,two);uv=mul(u,v);Xuv=mul(X,uv)
 B=mul(u,vp2);C=sub(mul(u,add(v,one)),two)
 Z=mul(Xuv,vp2)
 alpha=sub(sub(Z,scale(vp2,2)),scale(mul(X,v),2))
 beta=sub(mul(Xuv,add(v,one)),scale(vp2,2))
 R=sub(mul(u,add(power(v,2),scale(v,4),two)),scale(vp2,2))
 W=add(mul(Xuv,C),mul(add(u,scale(C,2)),beta))
 S=sub(add(X,u),one);Bm4=sub(B,four);Xuvm2=sub(Xuv,two)
 Hd=scale(mul(alpha,S,Bm4,W),2)
 Hn=add(scale(mul(Z,S,Bm4,W),2),scale(mul(power(u,2),X,vp2,alpha,W),4),
        mul(u,vp2,sub(uv,two),add(Xuv,scale(beta,2)),alpha,S,Bm4))
 Phid=mul(S,X,power(u,2),power(v,2),power(vp2,2),R,Xuvm2)
 P1=scale(mul(alpha,add(mul(X,v),vp2),R,Xuvm2),2)
 P2=scale(mul(alpha,u,v,vp2,Xuvm2),-4)
 P3=scale(mul(u,sub(Xuv,four),power(vp2,3),C,Xuvm2),-2)
 P4=scale(mul(u,power(sub(mul(X,v),vp2),2),R,Xuvm2),-4)
 P5=scale(mul(alpha,sub(u,one),add(mul(vp2,Xuvm2),mul(X,v,sub(uv,two))),R),2)
 Phin=add(P1,P2,P3,P4,P5)
 den=mul(Hd,Phid);num=sub(den,mul(Hn,Phin))
 return num,den,(Hn,Hd,Phin,Phid)

def transform(p):
 M=max(m[1] for m in p)
 stage=defaultdict(int)
 for (ir,iT,iv),c in p.items():
  for iz in range(iT+1):
   jv=iT-iz
   stage[(ir,iv+jv,iz)]+=c*comb(iT,iz)*2**jv*3**(M-jv)
 out=defaultdict(int)
 for (ir,iv,iz),c in stage.items():
  if not c:continue
  for jq in range(ir+1):
   cc=c*comb(ir,jq)*3**(ir-jq)
   for kp in range(iv+1):out[(kp,jq,iz)]+=cc*comb(iv,kp)*2**(iv-kp)
 return M,{m:c for m,c in out.items() if c}

def direct(X,u,v):
 a=u*v/2-1;Y=X*a;s=X+Y;d=u*(v+2)/2;e=v+2
 t=1/s;w=1/d;vo=1/e;h=X/s;M=h*d+(1-h)*e
 ci=1/(1-2*w);co=1/(1-2*vo);c=1/(1-w-vo)
 Gi=1/(1-t-w);Go=1/(1-t-vo)
 D=(1-t-w)*(w+t-2*t/(M+1))
 U=(1-2*t)*t/(1+1/M)+(w-t)**2
 QQ=(1-t-w)*(h+(1-h)*w/(1-t))
 delta=D-U;AA=QQ-X*U;zeta=delta-AA
 kap=c*c*a/(Go+c+2*v*co)
 ratio=(u-1)/(X+u-1)
 H=Gi+2*u*X*ci/(X+u-1)+a*c-kap
 phi=delta-ratio*zeta
 return H,phi

def lattice_specialize(p):
 out=defaultdict(int)
 for (ir,iT,iv),c in p.items():
  for j in range(iT+1):
   out[(ir+j,iv)]+=c*comb(iT,j)*(-2)**(iT-j)
 return {m:c for m,c in out.items() if c}

def lattice_high_transform(p):
 # v=4+p0, k=(2v-1)/3+z=(7+2p0+3z)/3.
 M=max(m[0] for m in p);out=defaultdict(int)
 for (ik,iv),c in p.items():
  for iz in range(ik+1):
   for ip in range(ik-iz+1):
    cc=c*comb(ik,iz)*comb(ik-iz,ip)*7**(ik-iz-ip)*2**ip*3**(M-ik+iz)
    for j in range(iv+1):out[(ip+j,iz)]+=cc*comb(iv,j)*4**(iv-j)
 return M,{m:c for m,c in out.items() if c}

def lattice_low_transform(p,v0):
 out=defaultdict(int)
 for (ik,iv),c in p.items():
  for j in range(ik+1):out[j]+=c*v0**iv*comb(ik,j)*3**(ik-j)
 return {m:c for m,c in out.items() if c}

def frame_checks():
 """Check the exact frame identities with genuinely signed, nonuniform Z."""
 examples=[]
 for n in [4,5]:
  examples.append((n,n-1,[(i,j) for i in range(n) for j in range(i+1,n)]))
 for k in [3,4]:
  examples.append((2*k,k,[(i,k+j) for i in range(k) for j in range(k)]))
 for n,r,edges in examples:
  X=len(edges); f=2*(r-1)
  A=[[int(i!=j and bool(set(edges[i])&set(edges[j]))) for j in range(X)] for i in range(X)]
  assert all(sum(row)==f for row in A)
  Z=[row[:] for row in A]
  cycle=None
  for i in range(X):
   for j in range(X):
    if not A[i][j]:continue
    for k in range(X):
     if k in (i,j) or not A[j][k]:continue
     for ell in range(X):
      if ell not in (i,j,k) and A[k][ell] and A[ell][i]:
       cycle=(i,j,k,ell);break
     if cycle:break
    if cycle:break
   if cycle:break
  assert cycle
  for t in range(4):
   i,j=cycle[t],cycle[(t+1)%4];change=5 if t%2==0 else -5
   Z[i][j]+=change;Z[j][i]+=change
  assert min(min(row) for row in Z)<0
  assert all(sum(row)==f for row in Z)
  y=[[Q(int(z in edge))-Q(r,X) for edge in edges] for z in range(n)]
  E=[[sum(row[i]*row[j] for row in y) for j in range(X)] for i in range(X)]
  expected=[[Q(2*int(i==j)+A[i][j])-Q(2*r,X) for j in range(X)] for i in range(X)]
  assert E==expected
  assert sum(E[i][i] for i in range(X))==2*(X-r)
  assert sum(E[i][j]*Z[j][i] for i in range(X) for j in range(X))==f*(X-2*r)
  assert sum(E[i][j]*A[j][i] for i in range(X) for j in range(X))==f*(X-2*r)
 return len(examples)

if __name__=='__main__':
 t=time.time();num,den,parts=build()
 print('signed nonuniform frame identities PASS:',frame_checks(),'graphs',flush=True)
 print('built raw',len(num),len(den),'seconds',round(time.time()-t,3),flush=True)
 Hn,Hd,Phin,Phid=parts
 for r0,T0,v0 in [(3,3,2),(4,5,3),(7,Q(11,2),8),(31,Q(23,3),Q(7,2))]:
  vals=tuple(map(Q,(r0,T0,v0)));X=vals[0]*(vals[1]+2);u=vals[0]*vals[1]+1
  H,phi=direct(X,u,vals[2])
  assert H==at(Hn,vals)/at(Hd,vals)
  assert phi==at(Phin,vals)/at(Phid,vals)
  assert 1-H*phi==at(num,vals)/at(den,vals)
 print('scalar exact independent reconstructions PASS',flush=True)
 for name,p in [('num',num),('den',den)]:
  M,cc=transform(p);neg=[(m,c) for m,c in cc.items() if c<0]
  print(name,'scale3',M,'raw',len(p),'positive_terms',len(cc),'minimum',min(cc.values()),'negative',len(neg),flush=True)
  assert not neg and cc.get((0,0,0),0)>0
 print('PASS general line-graph obstruction',round(time.time()-t,3),'seconds',flush=True)
 for name,p in [('num',num),('den',den)]:
  ll=lattice_specialize(p);M,cc=lattice_high_transform(ll)
  print('lattice high',name,'scale3',M,'terms',len(cc),'minimum',min(cc.values()),flush=True)
  assert min(cc.values())>0 and cc.get((0,0),0)>0
  for v0 in [2,3]:
   low=lattice_low_transform(ll,v0)
   print('lattice low',name,'v',v0,'terms',len(low),'minimum',min(low.values()),flush=True)
   assert min(low.values())>0 and low.get(0,0)>0
 print('PASS sharpened lattice obstruction',round(time.time()-t,3),'seconds',flush=True)
