"""Self-contained replay of the mixed six-spoke d=12 exclusion."""
from gate import run
from short import canonical,short_gate,inv
from refine import reduced
from stars import Problem,caps_filter
from pairfilter import filterpairs
from structcover_fast import search
from deepedges import DeepGate
from structgate import matrix
from collections import Counter

def stage4():
 d=12;res=reduced(d,[x for x in run(d) if canonical(*x[:3]) and short_gate(d,*x)])
 counts=Counter();unresolved=[]
 for idx,x in enumerate(res):
  P=Problem(d,*x);types,_=P.types();cap=caps_filter(P,types)
  if not cap:continue
  counts['star_pass']+=1;types=filterpairs(P,cap)
  if not types:continue
  counts['pair_pass']+=1
  gs,sc=search(P,types);counts['structural']+=len(gs);deepstats=Counter();bad=Counter()
  for g in gs:
   out,ds=DeepGate(P,g).search();deepstats+=ds
   for e in out:
    A,rem=matrix(P,g,e)
    if any(rem):
     unresolved.append((idx,g,e,'open'));bad['open']+=1;continue
    Q=inv(A)
    ep=[(P.g[j][0]-Q[j][j])/P.R[j] for j in range(6)]
    if len(set(ep))!=1:bad['unequal']+=1
    elif ep[0]<=0:bad['nonpositive']+=1
    elif (1/ep[0]).denominator!=1 or int(1/ep[0])%2:bad['nonintegral']+=1
    else:unresolved.append((idx,g,e,ep));bad['unresolved']+=1
  counts['direct_hidden_leaves']+=deepstats['leaf'];counts['unequal']+=bad['unequal']
  print('stage4',idx,''.join(map(str,P.b)),len(types),dict(sc),dict(deepstats),dict(bad),flush=True)
 print('STAGE4',dict(counts),'unresolved',len(unresolved),flush=True)
 assert not unresolved
 return counts
if __name__=='__main__':stage4()
