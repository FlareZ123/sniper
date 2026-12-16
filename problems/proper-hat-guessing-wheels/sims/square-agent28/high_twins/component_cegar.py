#!/usr/bin/env python3
"""Certified counterexample-guided component cuts for q25 high-twin shapes.
A cut is a finite upper compatibility graph H whose transversal-vector
component obstruction is checked exactly. The next CNF requires a resolution
with a class outside the union of the component spans of H. Such a class is
necessary in every full solution, regardless of how the cut graph was found.
"""
from component_cut import classes,components,obstruction,graph,bits
from exact_twins import gen_exact
from high_twin_sat import N,neg,read_model
from itertools import combinations
from fractions import Fraction
from collections import defaultdict
from pathlib import Path
from subprocess import run
import json,sys,time


def basis_of(ms,n):
 piv={}
 for m in ms:
  v=[Fraction(int(bool(m>>j&1)))for j in range(n)]
  for p,r in sorted(piv.items()):
   a=v[p]
   if a:
    for j in range(p,n):v[j]-=a*r[j]
  if any(v):
   p=next(j for j,x in enumerate(v)if x);a=v[p];piv[p]=[x/a for x in v]
 return piv


def in_span(m,piv,n):
 v=[Fraction(int(bool(m>>j&1)))for j in range(n)]
 for p,r in sorted(piv.items()):
  a=v[p]
  if a:
   for j in range(p,n):v[j]-=a*r[j]
 return not any(v)


def span_family(adj,t):
 C,P=classes(adj,t);n=len(adj)
 if P is None:return []
 # If the union of possible resolved classes is disconnected, allow all
 # 5-sets contained in any one connected component. Every full U row is
 # contained in one such class, so G would be block diagonal.
 conn=list(range(n))
 for m in C:
  u={conn[j]for j in bits(m)};a=min(u);conn=[a if x in u else x for x in conn]
 if len(set(conn))>1:
  return sorted(sum(1<<j for j in T)for a in sorted(set(conn))for T in combinations([j for j in range(n)if conn[j]==a],5))
 groups=components(C,n)
 # Coarsen independent groups while retaining a transport-deficit certificate.
 # Any merging keeps the component spans a direct sum.
 def deficits(gs):
  ind={x:i for i,g in enumerate(gs)for x in g};k=len(gs)
  w=[[0]*n for _ in gs];m=[0]*k
  for x in P:
   a=ind[x];m[a]+=1
   for j in bits(x):w[a][j]+=1
  d=[[sum(bool(w[a][j])and bool(w[b][j])for j in range(n))for b in range(k)]for a in range(k)]
  for a in range(k):
   if sum(max(0,m[a]*m[b]-d[a][b])for b in range(k)if b!=a)>m[a]:return True
   for b in range(k):
    if a==b:continue
    if not d[a][b] and (m[a]!=1 or m[b]!=1):return True
    if not d[a][b] and m[a]==m[b]==1 and sum(w[a][j]==1 for j in range(t,n))>=2:return True
  return False
 assert deficits(groups)
 changed=True
 while changed:
  changed=False
  for a,b in combinations(range(len(groups)),2):
   gs=[g for j,g in enumerate(groups)if j not in (a,b)]+[groups[a]+groups[b]]
   if deficits(gs):groups=gs;changed=True;break
 # Enlarge every direct summand by independent coordinate axes in its support.
 # This keeps the original mu decomposition fixed and allows every 5-set
 # lying in an enlarged summand. Sum of the coordinates on it still measures
 # c times its class count. New axes cannot create cross-group support.
 support=[]
 for g in groups:
  a=0
  for m in g:a|=m
  support.append(a)
 gs=[g[:]for g in groups];whole=C[:];piv=basis_of(whole,n)
 for j in range(n):
  b=1<<j
  if not in_span(b,piv,n):
   a=next(a for a,s in enumerate(support)if s&b)
   gs[a].append(b);whole.append(b);piv=basis_of(whole,n)
 out=set()
 for g,sp in zip(gs,support):
  piv=basis_of(g,n)
  for T in combinations(bits(sp),5):
   m=sum(1<<j for j in T)
   if in_span(m,piv,n):out.add(m)
 return sorted(out)


def add_cut(s,v,t,adj):
 assert obstruction(adj,t), 'cut graph lacks exact component obstruction'
 F=span_family(adj,t);n=len(v)
 # Witness a genuine resolution containing a class outside the forbidden family.
 # Rows consist of type bits, with multiplicity two at twin types and one at singles.
 z=[[s.var()for e in range(n)]for a in range(5)]
 for e in range(n):s.exact([z[a][e]for a in range(5)],2 if e<t else 1)
 for a in range(5):
  s.exact(z[a],5)
  for h in range(N):s.exact([s.conj(z[a][e],v[e][h])for e in range(n)],1)
 for m in F:s.add(*(-z[0][e]for e in bits(m)))
 return len(F)


def lex(s,a,b):
 eq=True
 for x,y in zip(a,b):
  if type(x)==type(y) and x==y:continue
  s.add(neg(eq),neg(x),y)
  # eq' = eq & (x iff y), with constant-aware conjunctions
  same=neg(s.conj(neg(s.conj(x,y)),neg(s.conj(neg(x),neg(y)))))
  eq=s.conj(eq,same)
  if eq is False:break


def symmetries(s,v,types,blocks,t):
 n=len(v);typ=[j//2 if j<2*t else j-t for j in range(N)]
 cls={j:a for a,bl in enumerate(blocks)for j in bl}
 groups=defaultdict(list)
 for e in range(t):groups[(cls[2*e],cls[2*e+1])].append(e)
 # All comparisons are against relabelled V under generators. The global
 # lexicographic minimum over the finite relabeling group satisfies each.
 # Endpoint flips preserve fixed P/Q reduced class types; actual representatives
 # of shared Q class can be restored by flipping the type between its two classes.
 for e in range(t):
  x,y=2*e,2*e+1;lex(s,[v[f][x]for f in range(n)],[v[f][y]for f in range(n)])
 vec=[v[e][j]for e in range(n)for j in range(N)]
 def perm(p):
  lex(s,vec,[v[typ[p[types[e][0]]]][p[j]]for e in range(n)for j in range(N)])
 for g in groups.values():
  for e,f in zip(g,g[1:]):
   p=list(range(N))
   for a in (0,1):p[2*e+a],p[2*f+a]=p[2*f+a],p[2*e+a]
   perm(p)
 for bl in blocks:
  g=[j for j in bl if j>=2*t]
  for x,y in zip(g,g[1:]):
   p=list(range(N));p[x],p[y]=p[y],p[x];perm(p)


def gen(t,i,cuts,sym=True):
 s,v,q,z,types,blocks,shape=gen_exact(t,i,True)
 if sym:symmetries(s,v,types,blocks,t)
 for A in cuts:add_cut(s,v,t,A)
 return s,v,types


def run_cegar(t,i,d,limit=600,per=120,sym=True):
 d=Path(d);d.mkdir(parents=True,exist_ok=True)
 cutsfile=d/'cuts.json';cuts=json.loads(cutsfile.read_text())if cutsfile.exists()else []
 s,v,types=gen(t,i,cuts,sym);start=time.monotonic();itr=len(cuts)
 while time.monotonic()-start<limit:
  cnf=d/'outer.cnf';log=d/'outer.log';s.dump(cnf)
  with log.open('w')as f:p=run(['cadical','-t',str(per),str(cnf)],stdout=f)
  if p.returncode!=10:
   print('FINAL',t,i,p.returncode,'cuts',len(cuts),'variables',s.n,'clauses',len(s.cl),flush=True);return p.returncode
  tr=read_model(log);val=lambda x:int(x if isinstance(x,bool)else x in tr)
  rs=[sum(val(x)<<j for j,x in enumerate(row))for row in v]
  assert len(set(rs))==len(rs)
  A=graph(rs);obs=obstruction(A,t,True)
  if obs is None:
   print('UNRESOLVED MODEL',t,i,'cuts',len(cuts),'rowmasks',rs,'graph',A,flush=True)
   return 10
  F=add_cut(s,v,t,A);cuts.append(A);cutsfile.write_text(json.dumps(cuts,separators=(',',':'))+'\n')
  itr+=1;print('CUT',t,i,itr,obs,'spanfamily',F,'vars',s.n,'time',round(time.monotonic()-start,1),flush=True)
 print('TIME LIMIT',t,i,len(cuts),flush=True);return 0

if __name__=='__main__':
 t,i,path=int(sys.argv[1]),int(sys.argv[2]),sys.argv[3]
 if 'generate' in sys.argv:
  cuts=json.loads(Path(path,'cuts.json').read_text());s,*_=gen(t,i,cuts,'nosym' not in sys.argv);s.dump(Path(path,'outer.cnf'));print(t,i,len(cuts),s.n,len(s.cl))
 else:sys.exit(run_cegar(t,i,path,limit=int(sys.argv[4])if len(sys.argv)>4 and sys.argv[4].isdigit()else 600,per=120,sym='nosym' not in sys.argv))
