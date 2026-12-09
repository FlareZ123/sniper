#!/usr/bin/env python3
"""Rank 35 all-width proof: enumerate the finite score patterns of the coarse
parametric LIA relaxation, then close each via the increment-aware envelope.
Uses the sibling parametric generator and libz3; no width cutoff.
"""
import importlib.util
from pathlib import Path
import re,time
spec=importlib.util.spec_from_file_location('param',Path(__file__).with_name('rook-square-parametric-agent26.py'))
param=importlib.util.module_from_spec(spec);spec.loader.exec_module(param)
from itertools import product
plus,prod,minus,eq,ge,le,conj,disj,ite,neg,max0,tri,target,Bthresh,signatures=(getattr(param,x) for x in ('plus','prod','minus','eq','ge','le','conj','disj','ite','neg','max0','tri','target','Bthresh','signatures'))
solve=param.solve

def patterns():
 r,p=35,5
 s,_=param.make(r,p,18,timeout=180000)
 a=param.cfg();b=param.ctx(a);param.dcfg(a)
 keys=[f'{a}{i}' for a in ('T','F','B') for i in range(p)]
 found=[]
 try:
  ans=param.run(b,s.encode()).decode().strip()
  while ans=='sat':
   raw=param.run(b,('(get-value ('+' '.join(keys)+'))').encode()).decode()
   vals={k:int(v) for k,v in re.findall(r'\((\w+) (\d+)\)',raw)}
   assert len(vals)==len(keys),raw
   pat=tuple(vals[k] for k in keys)
   assert pat not in found
   found.append(pat)
   print('coarse pattern',len(found),pat,flush=True)
   block='(assert (not (and '+' '.join(f'(= {k} {vals[k]})' for k in keys)+'))) (check-sat)'
   ans=param.run(b,block.encode()).decode().strip()
  assert ans=='unsat',ans
 finally:param.dctx(b)
 return found

def make(r,pat,nlo=18,timeout=60000):
 p=len(pat)//3;T=pat[:p];F=pat[p:2*p];B=pat[2*p:];need=sum(F)-r;k,s0,h=target(r)
 assert tuple(T)==tuple(range(k,0,-1)) and p==k and need>0
 lines=[f'(set-option :timeout {timeout})','(set-logic QF_LIA)','(declare-const n Int)'];names=['n']
 def decl(x):lines.append(f'(declare-const {x} Int)');names.append(x);return x
 def assertion(e):lines.append(f'(assert {e})')
 def define(x,e):lines.append(f'(define-fun {x} () Int {e})');return x
 def rng(x,a,b):return conj(ge(x,a),le(x,b))
 assertion(ge('n',nlo));a=[decl(f'a{i}') for i in range(p)];w=[define(f'w{i}',minus(prod(T[i],'n'),a[i])) for i in range(p)];b=[define(f'b{i}',minus('n',a[i])) for i in range(p)]
 for i in range(p):
  assertion(rng(a[i],1,'n'))
  assertion(conj(ge(w[i],Bthresh(B[i])),le(w[i],minus(Bthresh(B[i]+1),1))))
  if i:assertion(ge(a[i-1],a[i]))
 assertion(ge(a[0],s0+1))
 savings=plus(*(minus(a[i],a[-1]) for i in range(p-1)))
 assertion(disj(ge(a[-1],s0+1),*(conj(eq(a[-1],t),ge(savings,plus(prod(s0-t,'n'),h))) for t in range(1,s0+1))))
 # Sharp upper envelope at constant target c. E is a linear term.
 def Uge(x,E,c,Tmin,Tmax):
  if c<=0:return 'true'
  bb=[ge(x,Bthresh(c))];qq=[le(prod(2*c,'n'),plus(prod(2*l,plus(x,'n')),prod(-l*l,minus('n',1)),E)) for l in range(0,k+7)]
  extra=[]
  for t in range(Tmin,Tmax+1):
   d=minus(prod(t,'n'),x)
   near=[conj(eq(d,aa),le(prod(2*(c-tri(t+1)+aa),'n'),plus(prod(-1,'n'),1+2*aa,E))) for aa in range(1,t+2)]
   c1=le(prod(2*(c-tri(t)),'n'),plus('n',1,prod(-2,d),E))
   extra.append(conj(ge(d,1),le(d,'n'),disj(c1,*near)))
  return disj(*bb,*qq,*extra)
 def UgeInc(y,x,E,c,Tmin,Tmax):
  if c<=0:return 'true'
  bb=[ge(x,Bthresh(c))];qq=[le(prod(2*c,'n'),plus(prod(2*l,plus(x,'n')),prod(-l*l,minus('n',1)),E)) for l in range(2,k+7)]
  extra=[]
  for t in range(Tmin,Tmax+1):
   d=minus(prod(t,'n'),x)
   near=[conj(eq(d,aa),le(prod(2*(c-tri(t+1)+aa),'n'),plus(prod(-1,'n'),1+2*aa,E))) for aa in range(1,t+3)]
   c2=le(prod(2*(c-tri(t)),'n'),plus(prod(2,'n'),4,prod(-4,d),E))
   m1=disj('true' if c<=tri(t) else 'false',conj(ge(y,prod(t-1,'n')),'true' if c<=tri(t)+1 else 'false'))
   extra.append(conj(ge(d,1),le(d,'n'),disj(c2,m1,*near)))
  return disj(*bb,*qq,*extra)
 for i in range(p):assertion(Uge(w[i],0,F[i],T[i],T[i]))
 dp=[decl(f'dp{i}') for i in range(p+1)];assertion(eq(dp[0],0));assertion(le(dp[-1],need-1))
 for i in range(p):assertion(ge(dp[i+1],dp[i]))
 all_rep={}
 for i in range(p-1):
  if F[i]<=B[i]:continue
  sigs=[]
  for j,s,W,L,caps in signatures(T[i],p-i,nlo,True):
   pref=j*T[i]-tri(j-1)+W;mf=pref+(tri(T[i]-j) if j<=T[i] else 0)
   if W>=F[i]-B[i] and pref<=F[i]<=mf:sigs.append((j,s,W,L,caps))
  if not sigs:
   assertion('false');continue
  qmax=max(s for j,s,W,L,caps in sigs)
  j=decl(f'j{i}');sz=decl(f'sz{i}');W=decl(f'W{i}');S=decl(f'S{i}');L=[decl(f'L{i}_{m}') for m in range(1,p-i)];I=[decl(f'I{i}_{u}') for u in range(i+1,p)]
  e=max0(minus(j,a[i]));assertion(conj(ge(W,plus(F[i]-B[i],e)),le(sz,minus(prod(2,minus(j,e)),1)),le(sz,'n'),ge(S,0)))
  opts=[]
  for jj,ss,ww,ll,caps in sigs:
   cs=[disj(ge(minus(l,a[i]),Wl),ge(plus(prod(2*l,b[i]),prod(-l,'n'),l*l),prod(2*Wl,'n'))) for l,Wl in enumerate(caps,1) if Wl>0]
   opts.append(conj(eq(j,jj),eq(sz,ss),eq(W,ww),eq(S,plus(prod(2*jj-3*ss-2*ww,'n'),prod(2*ss,b[i]),ss*ss)),*(eq(v,c) for v,c in zip(L,ll)),*cs))
  assertion(disj(*opts))
  gains=[]
  for m,u in enumerate(range(i+1,p),1):
   inc=I[m-1];g=define(f'G{i}_{m}',minus(L[m-1],plus(*I[:m])));gains.append(g)
   cs=[rng(inc,0,sz),le(g,need-1),ge(dp[u+1],plus(dp[i],g))]
   cs.append(disj(*(conj(eq(inc,x),Uge(plus(w[u],sz),S,F[u]+x,T[u],T[u]+1),UgeInc(w[u],plus(w[u],sz),S,F[u]+x,T[u],T[u]+1),Uge(plus(w[u],'n'),0,F[u]+x,T[u]+1,T[u]+1)) for x in range(qmax+1))))
   if F[u]!=B[u]:cs.append(neg(conj(eq(a[u],sz),le(S,minus('n',2)),ge(inc,tri(T[u]+1)-F[u]))))
   assertion(conj(*cs))
  all_rep[i]=(sz,gains)
 # Composable intervals meeting at a donor whose full suffix is nonnegative.
 for i,(sz,gains) in all_rep.items():
  for m,g in enumerate(gains,1):
   u=i+m
   if u not in all_rep:continue
   sz2,g2=all_rep[u]
   for gg in g2:assertion(disj(ge(sz2,T[u]+3),le(plus(g,gg),need-1)))
 lines.append('(check-sat)');return '\n'.join(lines)+'\n',names

def main():
 pats=patterns()
 assert all(p[:5]==(5,4,3,2,1) and p[10:]==(15,10,6,3,1) for p in pats)
 # Published coarse replay found 31 patterns; a stronger future generator
 # may yield a subset. Completeness requires the terminal UNSAT, not count.
 assert len(pats)<=31
 for i,pat in enumerate(pats):
  s,_=make(35,pat);t=time.monotonic();ans=solve(s).strip()
  Path(f'rook-rank35-pattern-{i}.smt2').write_text(s)
  print('sharp pattern',i,pat,ans,time.monotonic()-t,flush=True)
  assert ans=='unsat',(pat,ans)
 print('PASS: all rank 35 patterns eliminated',len(pats))
if __name__=='__main__':main()
