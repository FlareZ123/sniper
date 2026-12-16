#!/usr/bin/env python3
"""Exact necessary finite flags for B=0 E=2 two-clean K4 support-size-four.
Masks 10,18,20 exhaust canonical B=0 two-clean source patterns with E=2.
Only four constraints: two distinct image targets per good edge, each site
residual K4 clique, finite source-group equivalence, and regular K5 group
cardinality and orientation. No parity or actual tag lower bound imposed.
SAT is only a necessary relaxation, not an actual host witness.
"""
import itertools,hashlib,argparse
from itertools import combinations
class CNF:
 def __init__(self):self.d={};self.c=[]
 def v(self,k):
  if k not in self.d:self.d[k]=len(self.d)+1
  return self.d[k]
 def add(self,*l):
  if len(set(l)) != len(l):l=tuple(dict.fromkeys(l))
  if any(-x in l for x in l):return
  self.c.append(tuple(l))
 def atleast(self,vs,k,gate=None):
  if k<=0:return
  if len(vs)<k:self.add(*([-gate] if gate else []));return
  for C in combinations(vs,len(vs)-k+1):self.add(*(([-gate] if gate else [])+list(C)))
 def exactly(self,vs,k):
  self.atleast(vs,k)
  for C in combinations(vs,k+1):self.add(*[-x for x in C])
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {len(self.d)} {len(self.c)}\n')
   for cl in self.c:f.write(' '.join(map(str,cl))+' 0\n')

def build(mask,m0,m1):
 assert mask in (10,18,20) and m0 in range(4) and m1 in range(4)
 P=list(range(4,8))
 arcs={10:[(0,2),(1,0)],18:[(0,2),(1,2)],20:[(0,3),(1,2)]}[mask]
 rows=[{arcs[0][1]}|(set(P)-{4+m0}),{arcs[1][1]}|(set(P)-{4+m1}),set(P),set(P)]
 pairs=set()
 for i in range(4):
  for a in rows[i]:
   e=tuple(sorted((i,a)));pairs.add(e)
 assert len(pairs)==16
 Q=CNF()
 def f(i,a,t):
  e=tuple(sorted((i,a)))
  return Q.v(('F',e,t))
 for e in sorted(pairs):
  candidates=[t for t in range(8) if t not in e]
  Q.exactly([f(*e,t) for t in candidates],2)
 for i in range(4):
  for a,b in combinations(sorted(rows[i]),2):
   Q.add(f(i,a,b),f(i,b,a))
 for a in P:
  labels=[x for x in range(8) if x!=a]
  def g(s,t):return Q.v(('G',a,*sorted((s,t))))
  for s,t in combinations(labels,2):g(s,t)
  for s in range(4):
   if a not in rows[s]:continue
   for t in labels:
    if t!=s:Q.add(-f(s,a,t),g(s,t))
  for s,t,u in itertools.permutations(labels,3):Q.add(-g(s,t),-g(t,u),g(s,u))
  for C in combinations(labels,6):Q.add(*[-g(C[0],x) for x in C[1:]])
  inc=[s for s in range(4) if a in rows[s]]
  for s,t in combinations(inc,2):
   p,q=f(s,a,t),f(t,a,s)
   Q.add(-p,-q);Q.add(-g(s,t),p,q)
 return Q

def dimacs(Q):
 return (f'p cnf {len(Q.d)} {len(Q.c)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in Q.c)).encode()

if __name__=='__main__':
 p=argparse.ArgumentParser(description='Exact necessary projected model, support n=4, B=0, E=2, two clean rows')
 p.add_argument('mask',type=int,choices=(10,18,20));p.add_argument('m0',type=int);p.add_argument('m1',type=int)
 p.add_argument('--output');args=p.parse_args()
 data=dimacs(build(args.mask,args.m0,args.m1))
 if args.output:open(args.output,'wb').write(data)
 print('mask',args.mask,'omissions',(args.m0,args.m1),'SHA256',hashlib.sha256(data).hexdigest())
