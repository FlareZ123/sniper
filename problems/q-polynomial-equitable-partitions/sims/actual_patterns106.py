from terminal_six106 import robust, fmask, sym
from robust_patterns106 import cover,rank_count
from itertools import product,combinations_with_replacement
from collections import Counter,defaultdict
from functools import reduce
N=1<<14

def patterns(d,L,threshold=None):
 threshold=threshold or L
 rb=[bytearray(N) for _ in range(16)]
 for k in range(1,threshold+1):
  for w in combinations_with_replacement(range(1,15),k):
   f=fmask(w)
   for t in range(16):
    if robust(w,t):rb[t][f]=1
 for t in range(16):
  for i in range(14):
   h=1<<i
   for f in range(N):
    if f&h:rb[t][f]|=rb[t][f^h]
 out=[]
 for t in range(16):
  if t!=min(sym(t,a,b) for a,b in product(range(2),repeat=2)):continue
  fam=[f for f in cover if not rb[t][f]];words=[]
  if not fam:continue
  for w in combinations_with_replacement(range(15),L):
   if w!=min(tuple(sorted(sym(h,a,b) for h in w)) for a,b in product(range(2),repeat=2) if sym(t,a,b)==t):continue
   c=[sum(h>>i&1 for h in w) for i in range(4)]
   if not all(c[i]>0 if t>>i&1 else c[i]!=1 for i in range(4)):continue
   f=fmask([h for h in w if h]);
   if not any(F&f==f for F in fam):continue
   cost=rank_count(sum(not x&1 for x in w)+(not t&1))*rank_count(sum(not x&2 for x in w)+(not t&2))
   words.append((t,w,cost))
  print('d',d,'target',t,'families',len(fam),'words',len(words),'rank specs raw',sum(x[2] for x in words),flush=True);out+=words
 print('TOTAL',len(out),sum(x[2] for x in out),flush=True);return out
if __name__=='__main__':
 import sys
 d=int(sys.argv[1]);L=int(sys.argv[2]) if len(sys.argv)>2 else d-1;print(patterns(d,L))
