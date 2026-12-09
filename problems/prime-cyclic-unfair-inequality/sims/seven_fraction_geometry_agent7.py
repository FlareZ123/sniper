"""Exact necessary Boolean/rational-linear support constraints, no degree cap.
This module only generates assertions; proof replay uses an exact independent checker.
"""
from itertools import combinations
from fractions import Fraction as Q
from collections import defaultdict
from functools import lru_cache
import sympy as sp
from itertools import product
from seven_fraction_algebra_agent7 import geom,group,echelon_add,reduce,add,sub
def rat(x):return str(x.numerator) if x.denominator==1 else f'(/ {x.numerator} {x.denominator})'
def conj(*x):
 if 'false' in x:return 'false'
 x=tuple(dict.fromkeys(t for t in x if t!='true'))
 return 'true' if not x else x[0] if len(x)==1 else '(and '+' '.join(x)+')'
def disj(*x):
 if 'true' in x:return 'true'
 x=tuple(dict.fromkeys(t for t in x if t!='false'))
 return 'false' if not x else x[0] if len(x)==1 else '(or '+' '.join(x)+')'
def neg(x):return 'true' if x=='false' else 'false' if x=='true' else f'(not {x})'
def summ(terms):
 terms=[t for t in terms if t!='0'];return '0' if not terms else terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'
def ite(f,v):return v if f=='true' else '0' if f=='false' else f'(ite {f} {v} 0)'
def imp(f,g):return disj(neg(f),g)

def make(n,m,idx,timeout=5000,depth=0,mode='critical',fixed=None):
 A0,B0,eqs,masks=geom(n,m);mask=masks[idx];groups=group(n,m,eqs,mask);N=n+m-2
 rows=()
 for (_,_,f),bit in zip(eqs,mask):
  if bit:rows=echelon_add(rows,f)
 zero=(Q(0),)*(N+2);one=(Q(1),)+zero[1:];q=zero[:-1]+(Q(1),)
 def lift(f):return (Q(0),)+reduce(f,rows)+(Q(0),)
 A=[add(one,lift(f)) for f in A0];B=[add(one,lift(f)) for f in B0];d=add(A[-1],q);e=add(B[-1],q)
 def form(f):
  parts=[]
  for i,k in enumerate(f):
   if k:
    x=rat(abs(k)) if i==0 else f'p{i}' if abs(k)==1 else f'(* {rat(abs(k))} p{i})'
    parts.append(x if k>0 else f'(- {x})')
  return summ(parts)
 @lru_cache(None)
 def eq(a,b):
  diff=sub(a,b)
  if diff==zero:return 'true'
  if not any(diff[1:]):return 'false'
  first=next(i for i in diff if i);diff=tuple(i/first for i in diff)
  return f'(= {form(diff)} 0)'
 lines=['(set-logic QF_LRA)',f'(set-option :timeout {timeout})'];ass=set()
 def assert_(t):
  if t=='true' or t in ass:return
  ass.add(t);lines.append(f'(assert {t})')
 for i in range(1,N+2):
  if i-1 not in {p for p,r in rows}:lines.append(f'(declare-const p{i} Real)')
 for F in (A,B):
  for i,j in zip(F,F[1:]):assert_(f'(> {form(sub(j,i))} 0)')
 assert_(f'(> {form(q)} 0)')
 for (_,_,f),bit in zip(eqs,mask):assert_(eq(lift(f),zero) if bit else neg(eq(lift(f),zero)))
 htext,values=fixed;t=sp.Symbol('b'+str(m-2));h=sp.Poly(htext,t,domain=sp.QQ);p=lambda v:sp.Poly(v,t,domain=sp.QQ).rem(h);D=h.degree()
 av=list(map(p,values[:n]));bv=[p(1-av[0].as_expr())]+list(map(p,values[n:]))+[p(1-av[-1].as_expr())]
 def vec(w):return tuple(Q(w.nth(i)) for i in range(D))
 vzero=vec(p(0));vone=vec(p(1));lv=list(map(vec,av+bv));ss=defaultdict(list)
 for bits in product((0,1),repeat=n+m):
  val=tuple(sum(v[i]*b for v,b in zip(lv,bits)) for i in range(D));ss[val].append(bits)
 pp=[]
 for G in groups:
  i,j=G[0];pp.append((add(A[i],B[j]),vec(sum((av[k]*bv[l] for k,l in G),p(0)).rem(h))))
 targets={t:'true' for t,_ in pp}
 for t in A+B+[add(a,e) for a in A]+[add(b,d) for b in B]:targets[t]='true'
 U={zero:'true',d:'true'};V={zero:'true',e:'true'}
 def add_unit(D,t,prefix,F,G,own,other):
  if t not in D:
   if t in F or t in G or add(t,sub(other,own)) in G or (not any(t[1:]) and t[0]<0) or (not any(sub(own,t)[1:]) and sub(own,t)[0]<0):D[t]='false'
   else:
    name=f'{prefix}{len(D)}';D[t]=name;lines.append(f'(declare-const {name} Bool)')
  return D[t]
 for dep in range(depth+1):
  for t in targets:
   for b in B:add_unit(U,sub(t,b),'u',A,B,d,e)
   for a in A:add_unit(V,sub(t,a),'v',B,A,e,d)
  if dep<depth:
   nxt=defaultdict(list)
   for a in A:
    for j,flag in V.items():
     if flag!='false':nxt[add(a,j)].append(flag)
   for b in B:
    for i,flag in U.items():
     if flag!='false':nxt[add(b,i)].append(flag)
   for t,flags in nxt.items():targets[t]=disj(targets.get(t,'false'),*flags)
 for Dct,F,G,own,other in [(U,A,B,d,e),(V,B,A,e,d)]:
  shift=sub(other,own)
  for t,flag in Dct.items():
   if flag=='false':continue
   restr=[f'(>= {form(t)} 0)',f'(>= {form(sub(own,t))} 0)']+[neg(eq(t,f)) for f in F]+[neg(eq(t,g)) for g in G]+[neg(eq(add(t,shift),g)) for g in G]
   assert_(imp(flag,conj(*restr)))
  for (t,f),(s,g) in combinations(Dct.items(),2):
   test=eq(t,s)
   if test!='false' and f!=g:assert_(imp(test,f'(= {f} {g})'))
 for t,flag in U.items():
  if flag=='false':continue
  for s,g in V.items():
   if g=='false':continue
   cond=conj(flag,g);eq1=eq(t,s);eq2=eq(add(t,sub(e,d)),s)
   if eq1!='false':assert_(neg(conj(cond,eq1,neg(eq(t,zero)))))
   if eq2!='false':assert_(neg(conj(cond,eq2,neg(eq(t,d)))))
 for t,active in targets.items():
  flags=[V[sub(t,a)] for a in A]+[U[sub(t,b)] for b in B]
  opts=[];nonmatches=[]
  for s,prodval in pp:
   cond=eq(t,s)
   if cond=='false':continue
   nonmatches.append(neg(cond));need=tuple(a-b for a,b in zip(vone,prodval))
   masks_here=[conj(*(f if b else neg(f) for b,f in zip(bits,flags))) for bits in ss.get(need,[])]
   opts.append(conj(cond,disj(*masks_here)))
  if all(x!='false' for x in nonmatches):
   masks_here=[conj(*(f if b else neg(f) for b,f in zip(bits,flags))) for bits in ss.get(vone,[])]
   opts.append(conj(*nonmatches,disj(*masks_here)))
  assert_(imp(active,disj(*opts)))
 if mode=='all':
  for t,active in targets.items():
   for u,fu in U.items():
    if fu=='false':continue
    for v,fv in V.items():
     if fv=='false':continue
     cond=eq(t,add(u,v))
     if cond!='false':assert_(neg(conj(active,fu,fv,cond)))
 elif mode=='critical':
  for t,active in targets.items():
   for u,fu in U.items():
    v=sub(t,u)
    if v in V:assert_(neg(conj(active,fu,V[v])))
 sums=defaultdict(list)
 for u,fu in U.items():
  if fu=='false':continue
  for v,fv in V.items():
   if fv!='false':sums[add(u,v)].append((u,fu,v,fv))
 for pairs_same in sums.values():
  for (u,fu,v,fv),(w,fw,z,fz) in combinations(pairs_same,2):assert_(neg(conj(fu,fv,fw,fz,neg(eq(u,w)))))
 lines.append('(check-sat)')
 return '\n'.join(lines)+'\n',dict(targets=len(targets),U=len(U),V=len(V),asserts=len(ass))
