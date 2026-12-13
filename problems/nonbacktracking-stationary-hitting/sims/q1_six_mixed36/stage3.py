"""Reproduce the six-spoke first-hidden-layer exact gate (d=13, optionally 12)."""
from gate import run
from short import canonical,short_gate,perms
from refine import reduced
from stars import Problem,caps_filter
from pairfilter import filterpairs
from fullcover import covers
from structgate import gate
from collections import Counter
import sys

def structural(P,types,out):
 groups=set(tuple(sorted((types[i][0],types[i][1]) for i in o)) for o in out)
 pp=[p for p in perms(P.b) if all((P.w[i][j],P.l[i][j])==(P.w[p[i]][p[j]],P.l[p[i]][p[j]]) for i in range(6) for j in range(6))]
 return sorted(g for g in groups if all(g<=tuple(sorted((r,tuple(n[p[i]] for i in range(6))) for r,n in g)) for p in pp))

def stage3(d):
 res=reduced(d,[x for x in run(d) if canonical(*x[:3]) and short_gate(d,*x)])
 counts=Counter();survivors=[]
 for idx,x in enumerate(res):
  P=Problem(d,*x);types,_=P.types();cap=caps_filter(P,types)
  if not cap:continue
  counts['star_pass']+=1;types=filterpairs(P,cap)
  if not types:continue
  counts['pair_pass']+=1
  out,stats=covers(P,types);gs=structural(P,types,out);rem=[g for g in gs if gate(P,g)[0]]
  print('stage3',d,idx,len(types),stats['leaf'],len(gs),len(rem),flush=True)
  counts['cover']+=stats['leaf'];counts['structure']+=len(gs);counts['survive']+=len(rem)
  if rem:survivors.append((idx,x,types,rem))
 print('STAGE3',d,dict(counts),flush=True)
 return survivors
if __name__=='__main__':
 for d in map(int,sys.argv[1:] or ['13']):
  rem=stage3(d)
  if d==13:assert not rem
