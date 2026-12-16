from terminal_six106 import robust, fmask, sym
from itertools import product,combinations_with_replacement
from collections import defaultdict, Counter
from functools import lru_cache,reduce
N=1<<14
cover=[f for f in range(N) if reduce(int.__or__,(m for m in range(1,15) if f>>(m-1)&1),0)==15]
@lru_cache(None)
def rank_count(n):
 return sum(1 for b in range(1,n+2) for rs in product(range(b),repeat=n) if set(range(1,b)).issubset(rs))
def word_cost(w,t):
 ty=set(w);return rank_count(sum(not x&1 for x in ty)+(not t&1))*rank_count(sum(not x&2 for x in ty)+(not t&2))
def table(L):
 short=[bytearray(N) for _ in range(16)];cand=[{} for _ in range(16)]
 for k in range(1,L+1):
  for w in combinations_with_replacement(range(1,15),k):
   f=fmask(w)
   for t in range(16):
    if robust(w,t):
     if k<L:short[t][f]=1
     else:
      if f not in cand[t] or (word_cost(w,t),w)<(word_cost(cand[t][f],t),cand[t][f]):cand[t][f]=w
 for t in range(16):
  for b in range(14):
   h=1<<b
   for f in range(N):
    if f&h:short[t][f]|=short[t][f^h]
 out=[]
 for t in range(16):
  if t!=min(sym(t,a,b) for a,b in product(range(2),repeat=2)):continue
  cs=[(f,w) for f,w in cand[t].items() if not short[t][f] and not any(g!=f and g&f==g for g in cand[t])]
  fam=[f for f in cover if not short[t][f] and any(g&f==g for g,w in cs)]
  famset=set(fam);pats=[]
  for f,w in sorted(cs,key=lambda fw:(word_cost(fw[1],t),fw[1])):
   symfs={fmask(tuple(sym(h,a,b) for h in w)) for a,b in product(range(2),repeat=2) if sym(t,a,b)==t}
   here={g for g in famset if any(h&g==h for h in symfs)}
   if here:
    pats.append((t,w,len(here),word_cost(w,t)));famset-=here
  assert not famset
  print('L',L,'t',t,'families',len(fam),'patterns',len(pats),'rank specs',sum(p[3] for p in pats))
  out+=pats
 print('TOTAL',L,len(out),sum(p[3] for p in out));return out
if __name__=='__main__':
 import sys
 L=int(sys.argv[1]);out=table(L);print(repr([(t,w) for t,w,_,_ in out]))
