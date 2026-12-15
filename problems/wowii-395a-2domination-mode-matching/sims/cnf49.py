#!/usr/bin/env python3
"""Exact Tseitin translation for the finite Boolean cardinality certificate."""
from lean_sat49 import parse
from functools import lru_cache
import sys
class CNF:
 def __init__(self):self.n=1;self.cs=[[1]];self.vars={};self.gates={};self.memo={}
 def fresh(self):self.n+=1;return self.n
 def clause(self,*xs):
  st=set(xs)
  if 1 in st or any(-x in st for x in st):return
  st.discard(-1);self.cs.append(sorted(st,key=lambda x:(abs(x),x)))
 def AND(self,xs):
  st=set(xs)
  if -1 in st or any(-x in st for x in st):return -1
  st.discard(1)
  if not st:return 1
  if len(st)==1:return next(iter(st))
  key=tuple(sorted(st))
  if key in self.gates:return self.gates[key]
  v=self.fresh();self.gates[key]=v
  for x in key:self.clause(-v,x)
  self.clause(v,*(-x for x in key));return v
 def OR(self,xs):return -self.AND(-x for x in xs)
 def EQ(self,x,y):return self.AND([self.OR([-x,y]),self.OR([x,-y])])
 @lru_cache(None)
 def ATL(self,xs,k):
  # xs sorted by variable id; repeated literals count separately if present.
  if k<=0:return 1
  if k>len(xs):return -1
  if k==1:return self.OR(xs)
  if k==len(xs):return self.AND(xs)
  if k>(len(xs)+1)//2:return -self.ATL(tuple(sorted((-x for x in xs),key=lambda x:(abs(x),x))),len(xs)-k+1)
  return self.OR([self.ATL(xs[:-1],k),self.AND([xs[-1],self.ATL(xs[:-1],k-1)])])
 def ATM(self,xs,k):
  xs=list(xs);k-=xs.count(1);xs=[x for x in xs if abs(x)!=1];return -self.ATL(tuple(sorted(xs,key=lambda x:(abs(x),x))),k+1)
 def expr(self,x):
  if isinstance(x,str):return 1 if x=='true' else -1 if x=='false' else self.vars[x]
  h,*xs=x
  if h=='and':return self.AND(map(self.expr,xs))
  if h=='or':return self.OR(map(self.expr,xs))
  if h=='not':return -self.expr(xs[0])
  if h=='=>':return self.OR([-self.expr(xs[0]),self.expr(xs[1])])
  if h=='=':return self.EQ(self.expr(xs[0]),self.expr(xs[1]))
  if isinstance(h,list) and h[:2]==['_','at-most']:return self.ATM(map(self.expr,xs),int(h[2]))
  raise ValueError(x)
 def read(self,s):
  for x in parse(s):
   if x[0]=='declare-const':self.vars[x[1]]=self.fresh()
   elif x[0]=='assert':self.clause(self.expr(x[1]))
   elif x[0] in ('check-sat','set-option'):continue
   else:raise ValueError(x)
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cs)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cs)
if __name__=='__main__':
 c=CNF();c.read(open(sys.argv[1]).read());c.write(sys.argv[2]);print(c.n,len(c.cs))
