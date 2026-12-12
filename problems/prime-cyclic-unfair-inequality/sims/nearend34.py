#!/usr/bin/env python3
"""Exact local root-sum gate for near-end one-gap degree d."""
import itertools as it,math,sys
from rational_sparse_gate34 import det_bareiss,factor,order,roots_split,crt
import sympy as sp
from degree4_gate34 import irreducible,T

def norms(q,d):
 seen=set();ns=set();out={};orbits=0
 for tail in it.combinations(range(2,q),d-2):
  I=(0,1)+tail
  if I in seen:continue
  for a,b in it.permutations(I,2):
   z=pow((b-a)%q,-1,q);seen.add(tuple(sorted((x-a)*z%q for x in I)))
  orbits+=1
  S=set(I);N=abs(det_bareiss([[int((i-j)%q in S) for j in range(q)] for i in range(q)]));assert N and N%d==0;N//=d
  if N in ns:continue
  ns.add(N)
  for p,e in factor(N).items():
   assert p!=q
   f=order(p,q);assert e%f==0
   if f<=d and (d%f==0 or (d-1)%f==0):out[p]=max(out.get(p,0),e//f)
 return out,len(ns),orbits

def lift(q,p,e,G,H,d):
 F=sp.Poly(T**q-1,T,domain=sp.ZZ);gp=G;hp=H;inv=sp.invert(hp,gp)
 G=sp.Poly(G.as_expr(),T,domain=sp.ZZ);H=sp.Poly(H.as_expr(),T,domain=sp.ZZ);m=p
 for k in range(1,e):
  E=F-G*H;assert all(int(a)%m==0 for a in E.all_coeffs())
  Ep=sp.Poly.from_dict({(i,):int(a)//m for (i,),a in E.terms()},T,modulus=p)
  U=(Ep*inv).rem(gp);V=(Ep-U*hp).exquo(gp)
  assert U.degree()<gp.degree() and V.degree()<hp.degree()
  G+=sp.Poly(U.as_expr(),T,domain=sp.ZZ)*m;H+=sp.Poly(V.as_expr(),T,domain=sp.ZZ)*m;m*=p
  assert all(int(a)%m==0 for a in (F-G*H).all_coeffs())
 assert G.degree()==d and G.LC()==1
 return tuple(int(G.nth(i))%m for i in range(d+1))

def poly(rs,m):
 v=[1]
 for r in rs:
  w=[0]*(len(v)+1)
  for i,a in enumerate(v):w[i]=(w[i]-a*r)%m;w[i+1]=(w[i+1]+a)%m
  v=w
 return tuple(v)

def ratios(q,d,p,e):
 m=p**e
 if (p-1)%q==0:
  rs=roots_split(p,e,q)
  a=d//2;b=d-a;groups={}
  for I in it.combinations(range(q),b):groups.setdefault(sum(rs[i] for i in I)%m,[]).append(I)
  out=set()
  for I in it.combinations(range(q),a):
   for J in groups.get(-sum(rs[i] for i in I)%m,[]):
    if I[-1]>=J[0]:continue
    v=poly([rs[i] for i in I+J],m);assert v[d-1]==0;out.add(v)
  return sorted(out)
 F=sp.Poly(T**q-1,T,modulus=p);fs=sp.factor_list(F)[1]
 assert all(k==1 and g.LC()==1 and irreducible(g,p) for g,k in fs)
 assert math.prod((g for g,k in fs),start=sp.Poly(1,T,modulus=p))==F
 fs=[g for g,k in fs if g.degree()<=d];out=set()
 for k in range(1,min(d,len(fs))+1):
  for gs in it.combinations(fs,k):
   if sum(g.degree() for g in gs)!=d:continue
   G=math.prod(gs,start=sp.Poly(1,T,modulus=p))
   if G.nth(d-1)%p:continue
   H=F.exquo(G);v=lift(q,p,e,G,H,d)
   if v[d-1]:continue
   assert math.gcd(v[0],p)==1;out.add(v)
 return sorted(out)

def data(q,d):
 assert d>=3 and q>2*d+1 and factor(q)=={q:1}
 bs,nn,no=norms(q,d);out=[]
 print('norms',q,d,nn,no,bs,flush=True)
 for p,e in sorted(bs.items()):
  rr=[]
  for v in range(1,e+1):
   rs=ratios(q,d,p,v)
   if rs:rr.append((p**v,rs))
  if rr:out.append((p,rr))
 print('local',[(p,[(m,len(rs)) for m,rs in rr]) for p,rr in out],flush=True)
 return out

def gate(q,d):
 ds=data(q,d);N=0
 for k in range(-5*d+1,5*d):
  gs=[(1,(0,)*(d+1))]
  for p,rr in ds:
   new=[(m,v) for m,rs in rr for v in rs if (v[d-3]-v[d-2]-k)%m==0]
   gs += [(m*n,tuple(crt(a,m,b,n) for a,b in zip(u,v))) for m,u in gs for n,v in new]
  good=[(m,v) for m,v in gs if m>=4 and k*k<m and all(v[i] for i in range(d+1) if i!=d-1)]
  N+=len(good)
  if good:print('k',k,'classes',len(good),'max K',max(m for m,v in good),flush=True)
  for m,v in good:yield m,k,v
 print('total classes',N,flush=True)

def recurrence(q,d,K,a):
 v=[0]*q;v[-(d-1)]=1;ai=pow(a[0],-1,K)
 for j in range(1,q):
  x=-ai*sum(a[l]*v[(j-l)%q] for l in range(1,d+1))%K
  if j>=q-d:assert x==(j==q-d+1)
  v[j]=x
 assert all(sum(a[l]*v[(j-l)%q] for l in range(d+1))%K==0 for j in range(q))
 return v

def viable(v):
 pos=[x for x in v if x];return pos and min(pos)<max(pos) and math.gcd(*pos)==1

def candidates(d,K,v,cap,scalar_cap,which,k):
 out=[]
 for t in range(1,min(cap,scalar_cap)+1):
  if math.gcd(t,K)>1:continue
  w=tuple(t*x%K for x in v)
  if which==0:
   if w[d-3]-w[d-2]!=k*t:continue
  else:
   if w[-d-1]-w[-d-2]!=k*t:continue
  if max(w)<=cap and viable(w):out.append((max(w),t,w))
 return out

def scan(q,d):
 N=F=E=W=0;maxK=0
 for K,k,a in gate(q,d):
  N+=1;maxK=max(maxK,K);cap=math.isqrt(K);scalar_cap=(K-1)//(k*k) if k else K
  v=recurrence(q,d,K,a)
  x=candidates(d,K,a,cap,scalar_cap,0,k);y=candidates(d,K,v,cap,scalar_cap,1,k)
  if not x and not y:continue
  if not x:x=candidates(d,K,a,K//min(p[0] for p in y),scalar_cap,0,k)
  if not y and x:y=candidates(d,K,v,K//min(p[0] for p in x),scalar_cap,1,k)
  if not x or not y or min(p[0] for p in x)*min(p[0] for p in y)>K:continue
  F+=1
  x=candidates(d,K,a,K//min(p[0] for p in y),scalar_cap,0,k)
  if not x:continue
  y=candidates(d,K,v,K//min(p[0] for p in x),scalar_cap,1,k)
  for mx,ds,X in x:
   for my,us,Y in y:
    if mx*my>K:continue
    E+=1;Z=[sum(X[l]*Y[(j-l)%q] for l in range(d+1)) for j in range(q)]
    if Z==[0]+[K]*(q-1):print('WITNESS',K,k,X,Y);W+=1
 print('RESULT',q,d,N,F,E,W,'maxK',maxK,flush=True)
if __name__=='__main__':
 d=int(sys.argv[1])
 for q in map(int,sys.argv[2:]):scan(q,d)
