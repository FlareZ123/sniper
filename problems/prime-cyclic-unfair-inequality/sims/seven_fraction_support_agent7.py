"""Exact necessary support CSP on pair-product targets in an algebraic field.
Only identically forced equalities are used; unresolved exponents remain free.
"""
from itertools import product
import sympy as sp
from seven_fraction_algebra_agent7 import geom,group,echelon_add,reduce,add,sub,allowed,inside

def sign_at(p,h,iv):
 if p.is_zero:return 0
 lo,hi=iv
 for _ in range(100):
  a=b=sp.Rational(0)
  for c in p.all_coeffs():
   z=[a*lo,a*hi,b*lo,b*hi];a=min(z)+c;b=max(z)+c
  if a>0:return 1
  if b<0:return -1
  lo,hi=h.refine_root(lo,hi,eps=(hi-lo)/2)
 raise ValueError('sign unresolved')

def check(n,m,idx,htext,values):
 A,B,E,M=geom(n,m);rows=()
 for (_,_,e),b in zip(E,M[idx]):
  if b:rows=echelon_add(rows,e)
 AA=[reduce(x,rows) for x in A];BB=[reduce(x,rows) for x in B]
 t=sp.Symbol('b'+str(m-2));h=sp.Poly(htext,t,domain=sp.QQ);p=lambda v:sp.Poly(v,t,domain=sp.QQ).rem(h)
 av=list(map(p,values[:n]));bv=[p(1-av[0].as_expr())]+list(map(p,values[n:]))+[p(1-av[-1].as_expr())]
 # Direct sums at a shared fractional position, forward or reciprocal,
 # must not exceed one. Check every possible real embedding of the tuple.
 inequalities=[(av[i]+bv[j]-1).rem(h) for i in range(n) for j in range(m) if AA[i]==BB[j] or sub(AA[-1],AA[i])==sub(BB[-1],BB[j])]
 intervals=[iv for iv,mul in sp.polys.polytools.intervals(h,inf=0,sup=1,eps=sp.Rational(1,10**20))]
 if not any(all(inside(v,h,iv) for v in av+bv) and all(sign_at(p,h,iv)<=0 for p in inequalities) for iv in intervals):return False,0
 allopts=[];targets=set()
 for G in group(n,m,E,M[idx]):
  a,b=allowed(n,m,G,A,B,rows);T=add(AA[G[0][0]],BB[G[0][1]]);targets.add(T)
  vv=[av[i] for i in a]+[bv[j] for j in b]
  flags=[(1,sub(T,AA[i])) for i in a]+[(0,sub(T,BB[j])) for j in b]
  pp=sum((av[i]*bv[j] for i,j in G),p(0));opts=[]
  for mask in product((0,1),repeat=len(vv)):
   if (pp+sum((v for v,k in zip(vv,mask) if k),p(0))-1).rem(h).is_zero:
    opts.append((frozenset(f for f,k in zip(flags,mask) if k),frozenset(f for f,k in zip(flags,mask) if not k)))
  allopts.append(opts)
 allopts.sort(key=len);nodes=0
 def go(k,yes,no):
  nonlocal nodes;nodes+=1
  if k==len(allopts):return True
  for yt,nt in allopts[k]:
   Y=yes|yt;N=no|nt
   if Y&N:continue
   U=[f for typ,f in Y if typ==0];V=[f for typ,f in Y if typ==1]
   if any(add(u,v) in targets for u in U for v in V):continue
   if go(k+1,Y,N):return True
  return False
 return go(0,frozenset(),frozenset()),nodes
if __name__=='__main__':
 import json,sys
 from pathlib import Path
 n,m=map(int,sys.argv[1:3]);folder=Path(sys.argv[3] if len(sys.argv)>3 else f'jobs{n}{m}');total=0;bad=0;surv=[]
 for f in sorted(folder.glob('*.json')):
  r=json.loads(f.read_text());i=r['index']
  for h,v in r.get('candidates',[]):
   ok,nodes=check(n,m,i,h,v);print('candidate',i,'SURVIVES' if ok else 'EXCLUDED',nodes,flush=True);total+=1;bad+=not ok
   if ok:surv.append((i,h,v))
 print('total',total,'excluded',bad,'survivors',surv,flush=True)
