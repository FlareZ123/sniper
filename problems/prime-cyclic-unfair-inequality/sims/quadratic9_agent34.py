#!/usr/bin/env python3
"""Exact (1,9) quadratic replay: finite coefficient bounds, then QF_UFLIA.
Requires libz3 (tested 4.13.3.0). Analytic bounds and final exceptional
multiset contradiction are proved in quadratic-nine-agent34.md.
"""
from itertools import combinations_with_replacement as cwr
from collections import Counter
from fractions import Fraction
import json,sys,time

def alph(tau,nu,K,M):
 # Rational certified interval a=(tau-sqrt(tau^2-4nu))/2 or positive root for tau<0.
 # 0<a<1, with exact sign tests of minimal polynomial at endpoints.
 den=10**15;L=618033988749894 if tau==-1 else 381966011250105;H=L+1
 f=lambda t:t*t-tau*t*den+nu*den*den
 assert f(L)*f(H)<0
 out={}
 for p in list(range(-K,0))+list(range(1,M+1)):
  x,y=sorted((L*p,H*p));n=x//den+1
  assert y<n*den and x>(n-1)*den
  out[p]=(n,p)
 return out

def rows(v,tau,nu):
 M=len(v);s=[(0,0)]*(1<<M)
 for i in range(1,1<<M):
  bit=(i&-i).bit_length()-1;x,y=s[i&(i-1)];n,p=v[bit];s[i]=(x+n,y+p)
 opts=[]
 target=(1-nu,1-tau)
 end=[i for i in range(1,1<<M) if s[i]==target]
 if not end:return None
 for j,(n,p) in enumerate(v):
  T=(1-nu*p,n-tau*p);o=[i for i in range(1,1<<M) if not i>>j&1 and s[i]==T]
  if not o:return None
  opts.append(o)
 return opts,end

def inclusion_feasible(opts):
 M=len(opts);order=sorted(range(M),key=lambda j:len(opts[j]));a=[None]*M
 def go(k):
  if k==M:return True
  i=order[k]
  for x in opts[i]:
   if any((x>>j&1 and y&x==y) or (y>>i&1 and x&y==x) for j in order[:k] for y in [a[j]]):continue
   a[i]=x
   if go(k+1):return True
  return False
 return go(0)

def run(tau,nu):
 st=Counter();out=[];start=time.monotonic()
 cases=[(N,7-N,15,13) for N in (3,4,5)] if tau==3 else [(4,3,4,86),(4,3,10,3),(3,4,2,8)]
 for N,P,K,M in cases:
  a=alph(tau,nu,K,M);bd={-1,1,1-tau};neg=[x for x in cwr(range(-K,0),N) if -1 in x and a[x[0]][0]<0]
  pos=list(cwr(range(1,M+1),P))
  for negs in neg:
   Y=-sum(negs);K0=-negs[0];nn=sum(p in bd for p in negs)
   for poss in pos:
    if nn+sum(p in bd for p in poss)<2:continue
    if sum(poss)+2<=Y:continue
    M0=poss[-1]
    if tau==3:
     if 13*K0>=5*sum(poss) or 13*M0>=5*(Y+1):continue
    else:
     if tau==-1 and N==4 and M>3 and nn<2:continue
     if tau==-1 and N==4 and M<=3 and not any(p in (1,2) for p in poss):continue
     if tau==-1 and N==3 and negs!=(-2,-2,-1):continue
    st['mass/boundary candidates']+=1
    p=negs+poss;v=tuple(a[x] for x in p);r=rows(v,tau,nu)
    if r is None:continue
    st['subset rows']+=1
    if not inclusion_feasible(r[0]):continue
    st['inclusion']+=1
    out.append({'p':p,'v':v,'rows':r[0],'end':r[1]})
  print('case',tau,nu,N,P,K,M,dict(st),'elapsed',time.monotonic()-start,flush=True)
 unique={tuple(o['p']):o for o in out};print('FINAL',tau,nu,dict(st),'unique',len(unique),flush=True)
 # Return exact multisets to the geometry stage.
 for x in unique.values():print(x['p'],x['v'],x['end'],flush=True)
 return list(unique.values()),st

import ctypes as C
import ctypes.util
z=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
z.Z3_get_full_version.restype=C.c_char_p
z.Z3_mk_config.restype=C.c_void_p
z.Z3_mk_context.argtypes=[C.c_void_p];z.Z3_mk_context.restype=C.c_void_p
z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];z.Z3_eval_smtlib2_string.restype=C.c_char_p
z.Z3_del_context.argtypes=[C.c_void_p]
z.Z3_del_config.argtypes=[C.c_void_p]
def solve(q):
 c=z.Z3_mk_config();ctx=z.Z3_mk_context(c);z.Z3_del_config(c)
 res=z.Z3_eval_smtlib2_string(ctx,q.encode()).decode();z.Z3_del_context(ctx);return res

def smtsum(ls):return '(+ '+ ' '.join(ls)+')' if len(ls)>1 else ls[0] if ls else '0'
def conj(ls):return '(and '+' '.join(ls)+')' if len(ls)>1 else ls[0] if ls else 'true'
def disj(ls):return '(or '+' '.join(ls)+')' if len(ls)>1 else ls[0] if ls else 'false'
def eq(a,b):return f'(= {a} {b})'
def neg(x):return f'(not {x})'
def num(n):return str(n) if n>=0 else f'(- {-n})'


def add(*ls):return smtsum(list(ls))
def sub(x,y):return f'(- {x} {y})'
def ge(x,y):return f'(>= {x} {y})'
def le(x,y):return f'(<= {x} {y})'
def gt(x,y):return f'(> {x} {y})'
def lt(x,y):return f'(< {x} {y})'
def imp(x,y):return f'(=> {x} {y})'
def ite(x,k):return f'(ite {x} {num(k)} 0)' if k else '0'

def make(tau,nu,pv,level=1,timeout=180000,proof=False):
 M=len(pv);N=M+2;J=range(1,N-1);I=range(N);v=[(1,1)]+list(map(tuple,pv))+[(1,1)];n,p=zip(*v)
 Q=['(set-option :timeout '+str(timeout)+')','(set-option :produce-models true)']
 if proof:Q+=['(set-option :produce-proofs true)']
 Q+=['(set-logic QF_UFLIA)','(declare-fun U (Int) Bool)','(declare-fun V (Int) Bool)']
 ss=['0']+[f's{i}' for i in range(1,N-1)]+['L'];d='(+ r q)';D='(+ r q L)';A=[];U=set();V=set()
 for t in ['r','q','L']+ss[1:-1]:Q.append(f'(declare-const {t} Int)')
 def u(t):U.add(t);return f'(U {t})'
 def w(t):V.add(t);return f'(V {t})'
 def first(i):return conj([lt(ss[i],ss[j]) for j in J if i!=j])
 def last(i):return conj([gt(ss[i],ss[j]) for j in J if i!=j])
 A+=['(> r 0)','(> q 0)','(not (= r q))','(> L 0)']+[conj([gt(ss[i],0),lt(ss[i],'L')]) for i in J]+['(distinct '+' '.join(ss)+')']
 # Equal coefficients can be relabeled in increasing exponent order.
 for i in J:
  for j in range(i+1,N-1):
   if v[i]==v[j]:A.append(lt(ss[i],ss[j]))
 A += [u('0'),u(d),w('0'),w(D),neg(u('r'))]
 # Boundary conditions. Use both actual first and last, no imposed order across different values.
 for i in J:
  a,b,T=(0,-1),(1,1),(1-nu,1-tau)
  for islast,f,gap,base,up,vp in [(False,first(i),ss[i],'r',ss[i],ss[i]),(True,last(i),sub('L',ss[i]),'q',sub(d,sub('L',ss[i])),sub(D,sub('L',ss[i])))]:
   if v[i]==a:A += [imp(f,conj([lt(gap,base),u(up),neg(w(vp))]))]
   elif v[i]==b:A += [imp(f,conj([lt(gap,base),neg(u(up)),w(vp)]))]
   elif v[i]==T:A += [imp(f,eq(gap,base))]
   else:A += [neg(f)]
 # Pair-product targets: all sources, plus exact rational basis.
 pp=[add('r','r',s) for s in ss];frac=[add('r',s) for s in ss]
 def target(z,trigger,unitchecks=()):
  us=[u(sub(z,f)) for f in frac];ps=[eq(z,t) for t in pp];vv=w(sub(z,'r'))
  const=smtsum([ite(t,k) for t,k in zip(us,n)]+[ite(t,nu*k) for t,k in zip(ps,p)])
  aa=smtsum([ite(t,-k) for t,k in zip(us,p)]+[ite(t,i-tau*j) for t,i,j in zip(ps,n,p)]+[ite(vv,1)])
  A.append(imp(trigger,conj([eq(const,1),eq(aa,0)])))
  for t in unitchecks:A.append(imp(conj([trigger,u(t)]),neg(w(sub(z,t)))))
 # Include known U endpoints and all potential pair-row unit exponents.
 rowunits=[add('r',sub(ss[i],ss[j])) for i in I for j in J if i!=j]
 boundaryunits=[ss[i] for i in J if v[i]==(0,-1)]+[sub(d,sub('L',ss[i])) for i in J if v[i]==(0,-1)]
 known=list(dict.fromkeys(['0',d]+rowunits+boundaryunits))
 # At pairs, constant terms 1 imply all known unit-unit contributions absent.
 for z in pp:target(z,'true',known if level>=1 else ['0',d])
 # Unit endpoints of A times every fraction of B.
 for f in frac:
  for t in ['0',d]:target(add(f,t),'true',known if level>=1 else ['0',d])
 # At boundary-unit products and all graph-unit products. Only necessary implications.
 if level>=2:
  for t in boundaryunits:
   for f in frac:target(add(f,t),u(t),['0',d])
 if level>=3:
  for t in rowunits:
   for f in frac:target(add(f,t),u(t),['0',d])
 # Unit functions are bounded, disjoint from fractional positions and same-index overlaps.
 for t in list(U):
  A += [imp(u(t),conj([ge(t,0),le(t,d),neg(eq(t,'r'))]+[neg(eq(t,f)) for f in frac]+[neg(eq(t,sub(f,'L'))) for f in frac]))]
  A += [imp(conj([u(t),gt(t,0)]),neg(w(t))),imp(conj([u(t),lt(t,d)]),neg(w(add(t,'L'))))]
 for t in list(V):A.append(imp(w(t),conj([ge(t,0),le(t,D)]+[neg(eq(t,f)) for f in frac])))
 # Explicitly every endpoint-source column is empty at pair targets, since U overlaps above.
 Q += [f'(assert {a})' for a in A]+['(check-sat)']
 return '\n'.join(Q),[ss[1:-1],len(U),len(V),len(A)]

if __name__=='__main__':
 import argparse,pathlib
 ap=argparse.ArgumentParser();ap.add_argument('--emit',type=pathlib.Path);ap.add_argument('--timeout-ms',type=int,default=180000);ap.add_argument('--proofs',action='store_true');args=ap.parse_args()
 print('Z3 version',z.Z3_get_full_version().decode(),flush=True)
 if args.emit:args.emit.mkdir(parents=True,exist_ok=True)
 expected={(-1,-1):19,(3,1):3};skip=(-2,-2,-1,1,1,1,1)
 done=Counter()
 for tau,nu in ((3,1),(-1,-1)):
  vals,st=run(tau,nu);assert len(vals)==expected[tau,nu]
  if tau==3:assert st==Counter({'mass/boundary candidates':38,'subset rows':3,'inclusion':3})
  else:assert st==Counter({'mass/boundary candidates':987828,'subset rows':20,'inclusion':20})
  for idx,o in enumerate(vals):
   p=tuple(o['p'])
   if tau==-1 and p==skip:
    # Check every row family used in the analytic two-u collision proof.
    for i,t in enumerate(p):
     sel={tuple(sorted(p[j] for j in range(7) if m>>j&1)) for m in o['rows'][i]}
     assert sel==({(-2,-1)} if t==-2 else {(-2,1)} if t==-1 else {(1,1)})
    assert {tuple(sorted(p[j] for j in range(7) if m>>j&1)) for m in o['end']}=={(1,1)}
    print('ANALYTIC two-u collision',p,flush=True);done['analytic']+=1;continue
   q,info=make(tau,nu,o['v'],level=1,timeout=args.timeout_ms,proof=args.proofs)
   if args.emit:(args.emit/f'quad_{tau}_{nu}_{idx}.smt2').write_text(q+'\n')
   result=solve(q).strip();print('GEOMETRY',tau,nu,idx,p,result,flush=True);assert result=='unsat',(tau,nu,idx,p,result)
   done['unsat']+=1
   if args.proofs and args.emit:
    # Optional native SMT proof object, separate from the core replay.
    proof=solve(q+'\n(get-proof)');assert proof.startswith('unsat');(args.emit/f'quad_{tau}_{nu}_{idx}.proof').write_text(proof)
 assert done==Counter({'unsat':21,'analytic':1}),done
 print('PASS: all 22 quadratic multisets excluded; 21 exact UFLIA UNSAT and one analytic.',flush=True)
