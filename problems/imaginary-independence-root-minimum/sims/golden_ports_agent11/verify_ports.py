#!/usr/bin/env python3
"""Exact rational image certificates; no numerical acceptance conditions.
Run with Python 3 and the sibling port_cert.json, assertions enabled.
"""
import json,math
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
D=json.loads(Path(__file__).with_name('port_cert.json').read_text())
N=tuple(map(tuple,D['normals']));P=D['P']; assert len(N)==len(P)==40
SCALE=10**24;ONE=(SCALE,SCALE)
bl=F(618033988749894848,10**18);bh=bl+F(1,10**18)
assert bl*bl+bl<1<bh*bh+bh

def rat(a):
 a=F(a)*SCALE
 return a.numerator//a.denominator,-((-a.numerator)//a.denominator)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def mul(a,b):
 vals=[x*y for x in a for y in b];return min(vals)//SCALE,-((-max(vals))//SCALE)
def scale(a,k):return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def div(a,k):
 assert k>0
 return a[0]//k,-((-a[1])//k)
BETA=(rat(bl)[0],rat(bh)[1])
@lru_cache(maxsize=200000)
def exp_point(x):
 assert abs(x)<=16
 z=rat(x/16);r=term=ONE
 assert 3*SCALE<math.factorial(29)
 for i in range(1,29):
  term=div(mul(term,z),i);r=add(r,term)
 r=add(r,(-1,1))
 for _ in range(4):r=mul(r,r)
 return r
@lru_cache(maxsize=200000)
def sincos_point(x):
 assert abs(x)<=16
 z=rat(x/16);zz=neg(mul(z,z));s=ts=z;c=tc=ONE
 assert SCALE<math.factorial(29)
 for i in range(1,15):
  ts=div(mul(ts,zz),(2*i)*(2*i+1));s=add(s,ts)
  tc=div(mul(tc,zz),(2*i-1)*(2*i));c=add(c,tc)
 s=add(s,(-1,1));c=add(c,(-1,1))
 for _ in range(4):s,c=scale(mul(s,c),2),add(mul(c,c),neg(mul(s,s)))
 return s,c
@lru_cache(maxsize=200000)
def log_small(q):
 assert 1<=q<=2
 t=rat((q-1)/(q+1));tt=mul(t,t);term=t;v=t
 for j in range(1,32):term=mul(term,tt);v=add(v,div(term,2*j+1))
 assert F(2,65)*F(1,3)**65/F(8,9)*SCALE<1
 return add(scale(v,2),(-1,1))
@lru_cache(maxsize=200000)
def log_point(q):
 assert q>0
 k=0
 while q<1:q*=2;k-=1
 while q>2:q/=2;k+=1
 return add(log_small(q),scale(log_small(F(2)),k))
@lru_cache(maxsize=200000)
def atan_small(q):
 assert abs(q)<=F(1,2)
 t=rat(q);tt=neg(mul(t,t));term=t;v=t
 for j in range(1,48):term=mul(term,tt);v=add(v,div(term,2*j+1))
 assert F(1,2)**97/F(97)*SCALE<1
 return add(v,(-1,1))
PI=add(scale(atan_small(F(1,5)),16),scale(atan_small(F(1,239)),-4))
@lru_cache(maxsize=200000)
def atan_point(q):
 if q<0:return neg(atan_point(-q))
 if q<=F(1,2):return atan_small(q)
 if q>2:return add(div(PI,2),neg(atan_small(1/q)))
 return add(div(PI,4),atan_small((q-1)/(q+1)))
def log_message(x,y):
 s,c=sincos_point(y);a=mul(BETA,exp_point(-x));re=add(ONE,mul(a,s));im=mul(a,c)
 if re[0]<=0:return None,re
 norm=add(mul(re,re),mul(im,im));assert norm[0]>0
 r=div((log_point(F(norm[0],SCALE))[0],log_point(F(norm[1],SCALE))[1]),2)
 qs=[F(u,v) for u in im for v in re]
 phi=(atan_point(min(qs))[0],atan_point(max(qs))[1]);return (r,phi),re

def polygon(cs):
 assert len(cs)==len(N) and all(type(c) is int and c>0 for c in cs)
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
 pts=polygon(cs);assert len(out)==len(N) and all(type(c) is int and c>0 for c in out)
 leaves=0;deep=0;min_margin=None
 def rec(p,q,depth):
  nonlocal leaves,deep,min_margin
  x=(p[0]+q[0])/2;y=(p[1]+q[1])/2
  d=(abs(p[0]-q[0])+abs(p[1]-q[1]))/2
  z,re=log_message(x,y)
  M=F(mul(BETA,exp_point(-min(p[0],q[0])))[1],SCALE)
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

def sm(*args):return [sum(k*c[i] for k,c in args) for i in range(len(N))]
def main():
 assert set([(1,0),(-1,0),(0,1),(0,-1),(-1,-1),(-1,1)])<=set(N)
 print('P INVARIANCE',check(sm((4,P)),P),flush=True)
 E=dict(zip(N,P));assert BETA[1]*3<2*SCALE and F(PI[0],SCALE)>F(314,100)
 assert F(11*E[0,-1],10000)<F(5*314,200)
 assert F(11*E[0,1],10000)<F(7*314,200)
 assert F(11*E[-1,-1],10000)<F(1,3)+F(314,200)
 assert F(11*E[-1,1],10000)<F(1,3)+F(3*314,200)
 assert [(c['a'],c['d'],c['b'],c['t']) for c in D['cases']]==[(4,6,4,4),(3,7,4,2),(2,9,4,1),(2,9,3,3),(2,11,3,1)]
 for c in D['cases']:
  a,d,b,t=(c[k] for k in ('a','d','b','t'));S,Q,R=(c[k] for k in ('S','Q','R'));T=list(map(max,zip(P,R)))
  assert all(s<=p for s,p in zip(S,P)) and d<=11
  print('CASE',a,d,b,t,flush=True)
  for name,src,dst in [('A high absent',sm((a-1,T)),S),('High',sm((d-1,S)),Q),('A high present',sm((1,Q),(a-2,T)),R)]+[(f'B {k} A-neighbors',sm((k,T),(b-1-k,P)),P) for k in range(min(t,b-1)+1)]:
   print(name,check(src,dst),flush=True)
 print('ALL EXACT PASS',flush=True)
if __name__=='__main__':main()
