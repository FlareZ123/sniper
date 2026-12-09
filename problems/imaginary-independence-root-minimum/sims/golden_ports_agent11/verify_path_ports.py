#!/usr/bin/env python3
"""Exact rational certificate for arbitrary pendant paths on a bounded-degree base.
Requires verify_ports.py (rational interval primitives), port_cert.json, and path_leaf_cert.json.
"""
from verify_ports import N,P,F,SCALE,BETA,ONE,add,neg,mul,scale,div,exp_point,sincos_point,log_point,atan_point
import json
from pathlib import Path
from functools import lru_cache
D=json.loads(Path(__file__).with_name('path_leaf_cert.json').read_text())

@lru_cache(maxsize=200000)
def exp_any(x):
 k=0
 while abs(x)>16:x/=2;k+=1
 v=exp_point(x)
 for _ in range(k):v=mul(v,v)
 return v
@lru_cache(maxsize=200000)
def sc_any(x):
 k=0
 while abs(x)>16:x/=2;k+=1
 s,c=sincos_point(x)
 for _ in range(k):s,c=scale(mul(s,c),2),add(mul(c,c),neg(mul(s,s)))
 return s,c

def lm(x,y):
 s,c=sc_any(y);a=mul(BETA,exp_any(-x));re=add(ONE,mul(a,s));im=mul(a,c)
 if re[0]<=0:return None,re
 norm=add(mul(re,re),mul(im,im));assert norm[0]>0
 r=div((log_point(F(norm[0],SCALE))[0],log_point(F(norm[1],SCALE))[1]),2)
 qs=[F(u,v) for u in im for v in re]
 phi=(atan_point(min(qs))[0],atan_point(max(qs))[1]);return (r,phi),re

def polygon(cs):
 assert len(cs)==len(N) and all(type(c) is int for c in cs)
 rows=[(a,b,F(c,10000)) for (a,b),c in zip(N,cs)];p=[]
 for j,(a,b,c) in enumerate(rows):
  for d,e,f in rows[:j]:
   t=a*e-b*d
   if not t:continue
   x=(c*e-b*f)/t;y=(a*f-c*d)/t
   if all(a*x+b*y<=c for a,b,c in rows):p.append((x,y))
 p=sorted(set(p));assert len(p)>=3
 def cross(o,a,b):return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])
 def half(qs):
  out=[]
  for x in qs:
   while len(out)>=2 and cross(out[-2],out[-1],x)<=0:out.pop()
   out.append(x)
  return out[:-1]
 return half(p)+half(reversed(p))

def check(cs,out):
 pts=polygon(cs);assert len(out)==len(N) and all(type(c) is int for c in out)
 leaves=0;deep=0;min_margin=None
 def rec(p,q,depth):
  nonlocal leaves,deep,min_margin
  x=(p[0]+q[0])/2;y=(p[1]+q[1])/2
  d=(abs(p[0]-q[0])+abs(p[1]-q[1]))/2
  z,re=lm(x,y)
  M=F(mul(BETA,exp_any(-min(p[0],q[0])))[1],SCALE)
  wlo=F(re[0],SCALE)-M*d
  if wlo>0 and z is not None:
   err=M*d/wlo
   slack=min(F(c,10000)-F(add(scale(z[0],a),scale(z[1],b))[1],SCALE)-(abs(a)+abs(b))*err for (a,b),c in zip(N,out))
   if slack>0:
    leaves+=1;deep=max(deep,depth);min_margin=slack if min_margin is None else min(min_margin,slack);return
  assert depth<30,(cs,out,p,q,depth,wlo)
  mid=x,y;rec(p,mid,depth+1);rec(mid,q,depth+1)
 for p,q in zip(pts,pts[1:]+pts[:1]):rec(p,q,0)
 return leaves,deep,float(min_margin)

def point_check(z,cs):
 assert z is not None
 for (a,b),c in zip(N,cs):assert F(add(scale(z[0],a),scale(z[1],b))[1],SCALE)<=F(c,10000)

def sm(*args):return [sum(k*c[i] for k,c in args) for i in range(len(N))]
def main():
 assert set([(1,0),(-1,0),(0,1),(0,-1)])<=set(N)
 L=D['L'];S=D['S'];assert len(L)==len(S)==len(N);assert all(type(x) is int for x in L+S)
 z,re=lm(F(0),F(0));point_check(z,L);assert all(a<=b for a,b in zip(L,S))
 print('LEAF POINT PASS',flush=True)
 z=check(S,S);print('PATH INVARIANT',z,flush=True);total=z[0];tests=1;deep=z[1]
 wide=[10000000]*len(N);nx=N.index((-1,0));delta=-F(S[nx],10000);assert delta>0
 for row in D['cases']:
  kind=row['kind'];assert kind in ('path','leaf');T=S if kind=='path' else L
  d,K,mlo,mhi=(row[k] for k in ('d','K','mlo','mhi'));Q=row['Q'];assert all(type(x) is int and x>0 for x in Q);assert 2<=d<=5 and 1<=K<=200
  delta=-F(T[nx],10000);assert delta>0
  eta=min(F(0),-F(Q[nx],10000))*d
  t=F(mul(BETA,exp_any(-K*delta-eta))[1],SCALE)
  assert 0<t<1
  rad=t/(1-t);assert all(F(c,10000)**2>rad**2*(a*a+b*b) for (a,b),c in zip(N,Q))
  r=min(float(F(c,10000))/(a*a+b*b)**.5 for (a,b),c in zip(N,Q))
  print('CASE',kind,d,K,mlo,mhi,'tail bound',float(t/(1-t)),'radius',float(r),flush=True)
  finite=[m for m in range(K) if m<=mhi or (mlo>0 and m>=mlo)]
  for m in finite:
   z=check(sm((d-1,Q),(m,T)),Q);total+=z[0];deep=max(deep,z[1]);tests+=1;print('CAVITY',m,z,flush=True)
   z=check(sm((d,Q),(m,T)),wide);total+=z[0];deep=max(deep,z[1]);tests+=1;print('ROOT',m,z,flush=True)
 print('ALL EXACT PASS',tests,'image/root tests',total,'boundary leaves','maxdepth',deep,flush=True)
if __name__=='__main__':main()
