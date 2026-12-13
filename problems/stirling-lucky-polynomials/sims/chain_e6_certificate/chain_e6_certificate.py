"""Replay all 34 shapes for e=6, B=3, K=4, t=16.
Uses fzero.py, chain_smt.py and z3s.py from chain39-certificate.tar.gz.
"""
from itertools import product
from pathlib import Path
import re
from fzero import shapes
from z3s import run, version, mkconf, mkctx, delconf, delctx, evalstr
from chain_smt import sm, add, sub, And, Or, Not, eq, le, lt, ge, gt, imp, ite, distinct, sum_b

EASY={(6,0),(6,1),(6,2)} | {(7,k) for k in list(range(13))+list(range(14,18))+list(range(20,24))}
ROOT={(5,0),(6,3),(6,4),(7,13),(7,18),(7,19),(7,24),(7,25),(7,26)}
CEGAR={(6,5)}

class Base:
 def __init__(self,shape):
  self.shape=shape; self.U=len(shape)//2; self.E=5; self.N=7
  self.lines=[]; self.par=[1]; self.out('(set-logic QF_LIA)')
  self.const('a0',1)
  for i,(a,b) in enumerate(zip(shape,shape[1:]),1):
   self.par.append(self.par[-1]^(a==b)); m=1 if a==b else 2
   if i>=2*self.U-self.E+1: self.const('a'+str(i),add('a'+str(i-1),m))
   else:
    self.decl('g'+str(i)); self.ass(ge('g'+str(i),0))
    self.const('a'+str(i),add('a'+str(i-1),m,sm('*',2,'g'+str(i))))
  self.A=['a'+str(i) for i in range(2*self.U)]
  self.S=[a for a,x in zip(self.A,shape) if x==1]; self.T=[a for a,x in zip(self.A,shape) if x==-1]
  self.tp=[p for p,x in zip(self.par,shape) if x==-1]; self.sp=[p for p,x in zip(self.par,shape) if x==1]
  self.const('n',sub(self.T[-self.E],1)); self.ass(eq('n',26)); self.D=[]
  for i in range(self.N):
   self.decl('d'+str(i)); self.ass(ge('d'+str(i),1))
   self.D.append(self.const('D'+str(i),sm('*',2,'d'+str(i))))
  self.ass(eq(add(*self.D),sub(add(*self.T),add(*self.S))))
 def out(self,s): self.lines.append(s)
 def ass(self,s): self.out(sm('assert',s))
 def const(self,n,v,ty='Int'): self.out('(define-fun '+n+' () '+ty+' '+str(v)+')'); return n
 def decl(self,n,ty='Int'): self.out('(declare-const '+n+' '+ty+')'); return n
 def paths(self):
  z=[]; h=0; down=-1
  for x in self.shape:
   h+=x
   if x==-1:
    down+=1
    if h==0: z.append(down)
  for f in product(range(self.U),repeat=self.N):
   if len(set(f))<self.U: continue
   pos=[f.index(x) for x in range(self.U)]
   if any(not pos[self.U-1-i]<pos[self.U-2-i] for i in range(self.E-1)): continue
   if f[0] not in z: continue
   yield f

class Count7(Base):
 def build(self):
  weights=[]
  for k,f in enumerate(self.paths()):
   p='c'+str(k)+'_'; inds=[[i for i in range(self.N) if f[i]==g] for g in range(self.U)]
   L=[self.const(p+'l'+str(g),sub(self.T[g],add(*(self.D[i] for i in ii)))) for g,ii in enumerate(inds)]
   ok=[Or(*(eq(L[g],s) for s,sp in zip(self.S,self.sp) if sp==self.tp[g])) for g in range(self.U)]
   ok.append(distinct(*L)); cur=self.T.copy()
   for i,g in enumerate(f):
    b=cur[g]; s=self.const(p+'s'+str(i),sub(b,self.D[i])); ok.append(le(s,'n'))
    for h in range(self.U):
     if h==g or i>inds[h][-1]: continue
     ok.append(Or(lt(b,L[h]),gt(b,cur[h]))); ok.append(distinct(s,L[h],cur[h]))
    cur[g]=s
   weights.append(self.const(p+'w',ite(And(*ok),1,0)))
  self.const('W',add(*weights)); self.ass(gt('W',13)); self.out('(check-sat)')
  return '\\n'.join(self.lines)+'\\n'

class Root7(Base):
 def __init__(self,shape):
  super().__init__(shape); self.sel=[]; self.pset=[]
  self.out('(set-option :timeout 300000)')
  self.ass(eq(sum_b(['e'+str(i) for i in range(self.N)]),4)) if False else None
  for i in range(self.N): self.decl('e'+str(i),'Bool')
  self.ass(eq(sum_b(['e'+str(i) for i in range(self.N)]),4))
  self.area=self.const('area0',sub(add(*(x for x,p in zip(self.T,self.tp) if p==0)),add(*(x for x,p in zip(self.S,self.sp) if p==0))))
 def ep(self,i): return ite('e'+str(i),1,0)
 def odd(self,i): return 'e'+str(i)
 def isdouble(self,j,p=None):
  cond=[]
  if p in (None,0): cond.append(And(lt(j,self.A[0]),eq(sm('mod',j,2),0)) if p is None else lt(j,self.A[0]))
  for i,a in enumerate(self.A[:-self.E]):
   x=int(self.shape[i]==1); target=self.par[i]^(1-x)
   if p is not None and p!=target: continue
   rr=And(le(a,j),lt(j,self.A[i+1]))
   cond.append(And(rr,eq(sm('mod',j,2),target)) if p is None else rr)
  return And(ge(j,0),lt(j,'n'),Or(*cond))
 def newpath(self,k,f):
  p='p'+str(k)+'_'; inds=[[i for i in range(self.N) if f[i]==g] for g in range(self.U)]
  L=[self.const(p+'l'+str(g),sub(self.T[g],add(*(self.D[i] for i in ii)))) for g,ii in enumerate(inds)]
  ok=[]; B=[]; J=[]; carry=[]
  iset=frozenset(i for i,g in enumerate(f) if self.tp[g]==0); self.pset.append(iset)
  ok.append(eq(add(*(self.D[i] for i in sorted(iset))),self.area))
  for g in range(self.U): ok.append(Or(*(eq(L[g],s) for s,sp in zip(self.S,self.sp) if sp==self.tp[g])))
  ok.append(distinct(*L)); cur=self.T.copy()
  for i,g in enumerate(f):
   b=cur[g]; s=self.const(p+'s'+str(i),sub(b,self.D[i])); B.append(b)
   j=self.const(p+'j'+str(i),sub(s,self.ep(i))); J.append(j)
   ok.append(ite(self.odd(i),self.isdouble(j,self.tp[g]^1),self.isdouble(j,self.tp[g])))
   own=ite(self.odd(i),0,1) if i==inds[g][-1] else 1; cv=[own]
   for h in range(self.U):
    if h==g or i>inds[h][-1]: continue
    ok.append(Or(lt(b,L[h]),gt(b,cur[h]))); ok.append(distinct(s,L[h],cur[h]))
    cv.append(ite(And(le(L[h],j),lt(j,cur[h])),1,0))
   carry.append(self.const(p+'R'+str(i),add(*cv))); cur[g]=s
  pair=[[] for _ in range(self.N)]; prev=[[] for _ in range(self.N)]
  for i,j in enumerate(J):
   for k in range(i+1,self.N):
    if f[i]==f[k]: continue
    if self.tp[f[i]]==self.tp[f[k]]:
     ok.append(Not(eq(j,J[k]))); continue
    same=self.const(p+'m'+str(i)+'_'+str(k),eq(j,J[k]),'Bool')
    pair[i].append(same); pair[k].append(same); prev[k].append(same)
    ok.append(imp(same,And(distinct(self.ep(i),self.ep(k)),gt(B[i],B[k]),*(lt(j,J[a]) for a in range(i+1,k)))))
  for i,j in enumerate(J):
   bp=self.const(p+'both'+str(i),Or(*pair[i]),'Bool')
   op=self.const(p+'open'+str(i),Not(Or(*prev[i])),'Bool')
   expected=ite(And(Not(self.odd(i)),op),1,0)
   ok.append(eq(sm('mod',carry[i],2),expected))
   ok.append(imp(Not(bp),eq(carry[i],ite(self.odd(i),0,1))))
   ok.append(imp(And(self.odd(i),op,bp),ge(carry[i],2)))
   for k in range(i+1,self.N):
    ok.append(distinct(B[i],J[k]))
    ok.append(imp(And(ge(B[i],'n'),ge(B[k],'n')),gt(B[i],B[k])))
    ok.append(imp(And(op,ge(B[i],'n'),ge(B[k],'n'),*(lt(B[a],'n') for a in range(i+1,k))),le(j,J[k])))
   ok.append(imp(And(eq(j,sub('n',1)),Not(bp)),And(Not(self.odd(i)),eq(self.D[i],2))))
   for k in range(i+1,self.N):
    if k==i+1: ok.append(imp(And(eq(j,sub('n',1)),eq(j,J[k])),eq(B[i],add(B[k],1))))
    else: ok.append(Not(And(eq(j,sub('n',1)),eq(j,J[k]))))
  v=self.decl(p+'v','Bool'); self.ass(imp(v,And(*ok))); self.sel.append(v)
 def build(self):
  for k,f in enumerate(self.paths()): self.newpath(k,f)
  for i,x in enumerate(self.pset):
   for j in range(i):
    y=self.pset[j]
    if x<y or y<x: self.ass(Not(And(self.sel[i],self.sel[j])))
  self.ass('((_ at-least 14) '+' '.join(self.sel)+')'); self.out('(check-sat)')
  return '\\n'.join(self.lines)+'\\n'

class Cegar7(Root7):
 def __init__(self,shape):
  super().__init__(shape); self.paths_list=[]; self.base_sel=[]; self.base_pset=[]
 def newbase(self,k,f):
  p='b'+str(k)+'_'; inds=[[i for i in range(self.N) if f[i]==g] for g in range(self.U)]
  L=[self.const(p+'l'+str(g),sub(self.T[g],add(*(self.D[i] for i in ii)))) for g,ii in enumerate(inds)]
  ok=[Or(*(eq(L[g],s) for s,sp in zip(self.S,self.sp) if sp==self.tp[g])) for g in range(self.U)]
  ok.append(distinct(*L)); cur=self.T.copy()
  for i,g in enumerate(f):
   b=cur[g]; s=self.const(p+'s'+str(i),sub(b,self.D[i])); ok.append(le(s,'n'))
   for h in range(self.U):
    if h==g or i>inds[h][-1]: continue
    ok.append(Or(lt(b,L[h]),gt(b,cur[h]))); ok.append(distinct(s,L[h],cur[h]))
   cur[g]=s
  v='v'+str(k); self.decl(v,'Bool'); self.ass(imp(v,And(*ok)))
  self.base_sel.append(v); self.base_pset.append(frozenset(i for i,g in enumerate(f) if self.tp[g]==0)); self.paths_list.append(f)
 def strengthen(self,k,f):
  p='p'+str(k)+'_'; inds=[[i for i in range(self.N) if f[i]==g] for g in range(self.U)]
  L=[self.const(p+'l'+str(g),sub(self.T[g],add(*(self.D[i] for i in ii)))) for g,ii in enumerate(inds)]
  ok=[]; B=[]; J=[]; carry=[]
  iset=frozenset(i for i,g in enumerate(f) if self.tp[g]==0)
  ok.append(eq(add(*(self.D[i] for i in sorted(iset))),self.area))
  for g in range(self.U): ok.append(Or(*(eq(L[g],s) for s,sp in zip(self.S,self.sp) if sp==self.tp[g])))
  ok.append(distinct(*L)); cur=self.T.copy()
  for i,g in enumerate(f):
   b=cur[g]; s=self.const(p+'s'+str(i),sub(b,self.D[i])); B.append(b)
   j=self.const(p+'j'+str(i),sub(s,self.ep(i))); J.append(j)
   ok.append(ite(self.odd(i),self.isdouble(j,self.tp[g]^1),self.isdouble(j,self.tp[g])))
   own=ite(self.odd(i),0,1) if i==inds[g][-1] else 1; cv=[own]
   for h in range(self.U):
    if h==g or i>inds[h][-1]: continue
    ok.append(Or(lt(b,L[h]),gt(b,cur[h]))); ok.append(distinct(s,L[h],cur[h]))
    cv.append(ite(And(le(L[h],j),lt(j,cur[h])),1,0))
   carry.append(self.const(p+'R'+str(i),add(*cv))); cur[g]=s
  pair=[[] for _ in range(self.N)]; prev=[[] for _ in range(self.N)]
  for i,j in enumerate(J):
   for k in range(i+1,self.N):
    if f[i]==f[k]: continue
    if self.tp[f[i]]==self.tp[f[k]]:
     ok.append(Not(eq(j,J[k]))); continue
    same=self.const(p+'m'+str(i)+'_'+str(k),eq(j,J[k]),'Bool')
    pair[i].append(same); pair[k].append(same); prev[k].append(same)
    ok.append(imp(same,And(distinct(self.ep(i),self.ep(k)),gt(B[i],B[k]),*(lt(j,J[a]) for a in range(i+1,k)))))
  for i,j in enumerate(J):
   bp=self.const(p+'both'+str(i),Or(*pair[i]),'Bool'); op=self.const(p+'open'+str(i),Not(Or(*prev[i])),'Bool')
   expected=ite(And(Not(self.odd(i)),op),1,0); ok.append(eq(sm('mod',carry[i],2),expected))
   ok.append(imp(Not(bp),eq(carry[i],ite(self.odd(i),0,1))))
   ok.append(imp(And(self.odd(i),op,bp),ge(carry[i],2)))
   for k in range(i+1,self.N):
    ok.append(distinct(B[i],J[k]))
    ok.append(imp(And(ge(B[i],'n'),ge(B[k],'n')),gt(B[i],B[k])))
    ok.append(imp(And(op,ge(B[i],'n'),ge(B[k],'n'),*(lt(B[a],'n') for a in range(i+1,k))),le(j,J[k])))
   ok.append(imp(And(eq(j,sub('n',1)),Not(bp)),And(Not(self.odd(i)),eq(self.D[i],2))))
   for k in range(i+1,self.N):
    if k==i+1: ok.append(imp(And(eq(j,sub('n',1)),eq(j,J[k])),eq(B[i],add(B[k],1))))
    else: ok.append(Not(And(eq(j,sub('n',1)),eq(j,J[k]))))
  self.ass(imp('v'+str(k),And(*ok)))
 def build_base(self):
  for k,f in enumerate(self.paths()): self.newbase(k,f)
  for i,x in enumerate(self.base_pset):
   for j in range(i):
    y=self.base_pset[j]
    if x<y or y<x: self.ass(Not(And(self.base_sel[i],self.base_sel[j])))
  self.ass('((_ at-least 14) '+' '.join(self.base_sel)+')')
  return '\\n'.join(self.lines)+'\\n'

def run_cegar(shape,timeout_ms=120000,max_rounds=200):
 g=Cegar7(shape); base=g.build_base().replace(':timeout 300000',':timeout '+str(timeout_ms))
 cfg=mkconf(); ctx=mkctx(cfg); delconf(cfg)
 def send(s): return evalstr(ctx,s.encode()).decode().strip()
 refined=set(); trace=[]
 try:
  send(base)
  for _ in range(max_rounds):
   ans=send('(check-sat)')
   if ans.startswith('unsat'): return {'result':'unsat','rounds':trace,'refined':sorted(refined),'paths':len(g.base_sel)}
   if not ans.startswith('sat'): return {'result':ans,'rounds':trace,'refined':sorted(refined),'paths':len(g.base_sel)}
   values=send('(get-value ('+' '.join(g.base_sel)+'))')
   selected=set(int(a) for a,b in re.findall(r'\\(v(\\d+) (true|false)\\)',values) if b=='true')
   new=sorted(selected-refined); trace.append((len(selected),len(new)))
   if not new: return {'result':'sat-unrefined-complete','rounds':trace,'refined':sorted(refined),'paths':len(g.base_sel)}
   for k in new:
    start=len(g.lines); g.strengthen(k,g.paths_list[k]); send('\\n'.join(g.lines[start:])+'\\n'); refined.add(k)
  return {'result':'round-limit','rounds':trace,'refined':sorted(refined),'paths':len(g.base_sel)}
 finally: delctx(ctx)

def main():
 rows=[]
 for U in (5,6,7):
  for k,shape in enumerate(shapes(U,5)):
   c=Count7(shape); cr=run(c.build()).strip()
   if cr=='unsat': method='count'; result=cr
   else:
    assert cr=='sat',(U,k,cr)
    if (U,k) in ROOT: result=run(Root7(shape).build()).strip(); method='root'
    elif (U,k) in CEGAR: result=run_cegar(shape)['result']; method='cegar'
    else: raise AssertionError(('unclassified',U,k))
   assert result=='unsat',(U,k,result)
   row=(U,k,''.join('+' if x==1 else '-' for x in shape),method,result); rows.append(row); print(row,flush=True)
 assert len(rows)==34
 Path('certificate_e6.log').write_text('Z3 '+version().decode()+'\\n'+'\\n'.join(map(str,rows))+'\\n34/34 UNSAT\\n')

if __name__=='__main__': main()
