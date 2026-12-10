#!/usr/bin/env python3
'''Incremental SAT search over necessary incidence/nerve constraints.
Each learned clause is justified by deterministic symbolic_closure.py,
with the witness and exact facts recorded in a replayable JSONL trace.
Requires libz3; no Python package dependencies. Use --replay to regenerate
and independently solve the accumulated CNF with an external SAT checker.
'''
import sys,ctypes as ct,ctypes.util,json,time,argparse,itertools
from label_nerve_sat import build
from symbolic_closure import Oracle,bits

class Solver:
 def __init__(self):
  z=ct.CDLL(ctypes.util.find_library('z3')); self.z=z
  P=ct.c_void_p;I=ct.c_int;U=ct.c_uint;B=ct.c_bool;S=ct.c_char_p
  for name,rest,args in [
   ('mk_config',P,[]),('del_config',None,[P]),('mk_context',P,[P]),
   ('set_param_value',None,[P,S,S]),('mk_tactic',P,[P,S]),('tactic_inc_ref',None,[P,P]),
   ('mk_solver_from_tactic',P,[P,P]),('solver_inc_ref',None,[P,P]),
   ('mk_bool_sort',P,[P]),('mk_int_symbol',P,[P,I]),('mk_const',P,[P,P,P]),
   ('mk_not',P,[P,P]),('mk_or',P,[P,U,ct.POINTER(P)]),('mk_false',P,[P]),
   ('solver_assert',None,[P,P,P]),('solver_check',I,[P,P]),('solver_get_model',P,[P,P]),
   ('model_inc_ref',None,[P,P]),('model_dec_ref',None,[P,P]),
   ('model_eval',B,[P,P,P,B,ct.POINTER(P)]),('get_bool_value',I,[P,P]),
  ]:
   f=getattr(z,'Z3_'+name);f.restype=rest;f.argtypes=args;setattr(self,name,f)
  cfg=self.mk_config();self.set_param_value(cfg,b'model',b'true');self.ctx=self.mk_context(cfg);self.del_config(cfg)
  t=self.mk_tactic(self.ctx,b'sat');self.tactic_inc_ref(self.ctx,t)
  self.s=self.mk_solver_from_tactic(self.ctx,t);self.solver_inc_ref(self.ctx,self.s)
  self.sort=self.mk_bool_sort(self.ctx);self.pos=[0];self.neg=[0];self.loaded=0
 def sync(self,c):
  ctx=self.ctx
  for i in range(len(self.pos),c.n+1):
   v=self.mk_const(ctx,self.mk_int_symbol(ctx,i),self.sort);self.pos.append(v);self.neg.append(self.mk_not(ctx,v))
  for cl in c.cl[self.loaded:]:
   a=[self.pos[x]if x>0 else self.neg[-x]for x in cl]
   expr=self.mk_false(ctx)if not a else a[0]if len(a)==1 else self.mk_or(ctx,len(a),(ct.c_void_p*len(a))(*a))
   self.solver_assert(ctx,self.s,expr)
  self.loaded=len(c.cl)
 def solve(self,types):
  result=self.solver_check(self.ctx,self.s)
  if result!=1:return result,None
  model=self.solver_get_model(self.ctx,self.s);self.model_inc_ref(self.ctx,model);sel=[]
  try:
   for t,v in types.items():
    out=ct.c_void_p();assert self.model_eval(self.ctx,model,self.pos[v],True,ct.byref(out))
    if self.get_bool_value(self.ctx,out.value)==1:sel.append(t)
  finally:self.model_dec_ref(self.ctx,model)
  return result,sel

def normalize(deps):
 # A conjunction of false OR facts is one false OR over their union.
 # Under that condition, remove absent types from true OR facts; remove
 # redundant true supersets. This preserves the learned clause logically.
 absent=0
 for mask,val in deps:
  if not val:absent|=mask
 pos=sorted({mask&~absent for mask,val in deps if val},key=lambda x:(x.bit_count(),x))
 minimal=[]
 for x in pos:
  assert x
  if not any(y&x==y for y in minimal):minimal.append(x)
 return tuple(sorted([(x,True)for x in minimal]+([(absent,False)]if absent else [])))

def learn(c,types,cache,deps):
 clause=[]
 for mask,val in normalize(deps):
  ls=[types[b.bit_length()-1]for b in bits(mask)]
  if not val:clause.extend(ls);continue
  if mask not in cache:cache[mask]=c.OR(ls)
  clause.append(-cache[mask])
 c.add(*clause)

class Orbits:
 def __init__(self,m):
  self.m=m;self.perms=list(itertools.permutations(range(m)));self.maps=[]
  for p in self.perms:
   self.maps.append([sum(1<<p[i]for i in range(m)if t>>i&1)for t in range(1<<m)])
  self.seen=set()
 def learn(self,c,types,cache,deps,selected):
  # The symmetry break requires the first k rows to be a maximum-size type.
  # Enumerate all row permutations carrying some maximum type to that mask.
  k=max(t.bit_count()for t in selected);mx=[t for t in selected if t.bit_count()==k];canon=(1<<k)-1
  dd=[(tuple(b.bit_length()-1 for b in bits(mask)),val)for mask,val in normalize(deps)]
  for mp in self.maps:
   if not any(mp[t]==canon for t in mx):continue
   facts=tuple(sorted((sum(1<<mp[t]for t in ts),val)for ts,val in dd))
   # A hash collision could only omit a valid cut (weaken the CNF), never
   # add an invalid one. Use the same deterministic normalization on replay.
   h=hash(facts)
   if h not in self.seen:
    self.seen.add(h);learn(c,types,cache,facts)

def main():
 p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('trace');p.add_argument('--homology',default='all');p.add_argument('--replay');p.add_argument('--max',type=int,default=1000000);p.add_argument('--resume',action='store_true');p.add_argument('--orbit',action='store_true');a=p.parse_args()
 c=build(a.m,a.homology);types={int(k[5:]):v for k,v in c.names.items()if k.startswith('type:')};cache={};start=time.monotonic();n=0;orb=Orbits(a.m)if a.orbit else None
 def cut(deps,sel):
  if orb:orb.learn(c,types,cache,deps,sel)
  else:learn(c,types,cache,deps)
 if a.replay or a.resume:
  for l in open(a.trace):
   rec=json.loads(l);why,deps,r,k=Oracle(a.m,rec['types']).run();assert why==rec['why'] and sorted(deps)==[tuple(x)for x in rec['facts']];assert deps;cut(deps,rec['types']);n+=1
  print('replayed',n,'clauses',len(c.cl),flush=True)
 if a.replay:c.write(a.replay);return
 s=Solver();s.sync(c);print('base',c.n,len(c.cl),'startup',time.monotonic()-start,flush=True)
 with open(a.trace,'a'if a.resume else 'w')as f:
  while n<a.max:
   result,sel=s.solve(types)
   if result!=1:print('result',result,'cuts',n,'elapsed',time.monotonic()-start,flush=True);break
   why,deps,r,k=Oracle(a.m,sel).run()
   if not deps:
    print('UNRESOLVED',why,sel,'round',r,'known',k,'cuts',n,flush=True);break
   rec={'types':sel,'why':why,'facts':sorted(deps),'round':r,'known':k};f.write(json.dumps(rec,separators=(',',':'))+'\n');f.flush();cut(deps,sel);s.sync(c);n+=1
   if n<=10 or n%50==0:print('cuts',n,'last',why,'facts',len(deps),'round',r,'known',k,'vars',c.n,'clauses',len(c.cl),'elapsed',round(time.monotonic()-start,2),flush=True)
if __name__=='__main__':main()
