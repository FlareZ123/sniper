#!/usr/bin/env python3
"""Independent exact sufficient-projection compaction and corrected chambers."""
import king106 as k, itertools as it, re,time,sys, multiprocessing as mp
import argparse
from pathlib import Path

def parse(s):
 st=[[]]
 for t in re.findall(r'\(|\)|[^\s()]+',s):
  if t=='(':st.append([])
  elif t==')':v=st.pop();st[-1].append(v)
  else:st[-1].append(t)
 assert len(st)==1 and len(st[0])==1,s[:200]
 return st[0][0]
def unparse(e):return '('+' '.join(map(unparse,e))+')' if isinstance(e,list) else str(e)
def expand(e,env=None):
 if env is None:env={}
 if not isinstance(e,list):return env.get(e,e)
 if e[0]=='let':return expand(e[2],{**env,**{v:expand(x,env) for v,x in e[1]}})
 return [expand(v,env) for v in e]
def eval_ast(e,model):
 if not isinstance(e,list):
  if e=='true':return True
  if e=='false':return False
  if e in model:return model[e]
  return int(e)
 o,*args=e;a=[eval_ast(t,model) for t in args]
 if o=='+':return sum(a)
 if o=='-':return -a[0] if len(a)==1 else a[0]-a[1]
 if o=='*':return a[0]*a[1]
 if o=='div':return a[0]//a[1]
 if o=='mod':return a[0]%a[1]
 if o=='>=':return a[0]>=a[1]
 if o=='<=':return a[0]<=a[1]
 if o=='=':return a[0]==a[1]
 if o=='<':return a[0]<a[1]
 if o=='>':return a[0]>a[1]
 if o=='and':return all(a)
 if o=='or':return any(a)
 if o=='not':return not a[0]
 if o=='ite':return a[1] if a[0] else a[2]
 raise ValueError(e)
def int_ast(v):return -int(v[1]) if isinstance(v,list) else int(v)

def compact(raw):
 s=k.Solver();ns=k.names(4);s.run(k.declare(ns)+k.assertall(k.domain(4)))
 simp=s.run('(simplify '+raw+' :arith-lhs true :som true)');e=expand(parse(simp))
 if e in ('true','false'):
  # Verify simplified constants against original, independent of simplifier.
  o=s.run('(push)\n(assert '+e+')\n(assert (not '+raw+'))\n(check-sat)\n(pop)');assert o=='unsat',o;s.close();return e
 forms=e[1:] if e[0]=='and' else [e];forms.sort(key=lambda t:(len(unparse(t)),unparse(t)))
 # Critical: implication checked against the exact raw projection, not merely
 # the simplified expression. This does not need equivalence of simplification.
 s.run('(assert (not '+raw+'))');chosen=[];remaining=forms.copy()
 while True:
  o=s.run('(check-sat)')
  if o=='unsat':break
  assert o=='sat',o
  mdl={v:int_ast(x) for v,x in parse(s.run('(get-value ('+' '.join(ns)+'))'))}
  w=next((x for x in remaining if not eval_ast(x,mdl)),None)
  assert w is not None,('no violated conjunct',mdl)
  remaining.remove(w);c=unparse(w);chosen.append(c);s.run('(assert '+c+')')
 s.close();return k.AND(chosen)

def check_job(job):
 p,order,base=job;s=k.Solver();cs=[k.EQ(k.op('mod','L',2),p)]+[k.LE(f'b{i}',f'b{j}') for i,j in zip(order,order[1:])]
 if p==0:cs.append(k.LE('B',k.SUB(k.MUL(2,'L'),1)))
 t=time.time();o=s.run(base+k.assertall(cs)+'\n(check-sat)');mdl=s.run('(get-value ('+' '.join(k.names(4))+'))') if o=='sat' else '';s.close();return p,order,o,round(time.time()-t,3),mdl

def main():
 ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--jobs',type=int,default=4);ap.add_argument('--emit',type=Path);args=ap.parse_args()
 t=time.time();raw=[k.project(4,['x','y','X','Y'],*k.branch(4,w)) for w in k.COVER4]+list(k.adj_project(False))+list(k.adj_project(True));assert len(raw)==225
 with mp.Pool(args.jobs) as pool:
  comp=[]
  for i,q in enumerate(pool.imap(compact,raw)):
   comp.append(q)
   if i%20==19:print('compacted',i+1,'secs',round(time.time()-t,2),flush=True)
 print('projection compaction:',len(comp),'chars',sum(map(len,comp)),'secs',round(time.time()-t,2),flush=True)
 base=k.declare(k.names(4))+k.assertall(k.domain(4)+k.geometry4()+list(map(k.NOT,comp)))+'\n'
 if args.emit:args.emit.write_text(base)
 jobs=[(p,o,base) for p in (0,1) for o in it.permutations(range(4))]
 with mp.Pool(args.jobs) as pool:
  for p,o,status,sec,mdl in pool.imap_unordered(check_job,jobs):
   print('chamber',p,''.join(map(str,o)),status,'sec',sec,mdl,flush=True);assert status=='unsat',(p,o,status,mdl)
 print('done',round(time.time()-t,2),flush=True)
if __name__=='__main__':main()
