from collections import Counter
from itertools import combinations_with_replacement
from math import gcd
from random import Random
mapping={(2,2):'A',(1,1):'B',(0,2):'C',(2,0):'C',(0,0):'D',(1,2):'E',(2,1):'E',(0,1):'F',(1,0):'F'}
def step(S, free):
 return frozenset((e if f is None else f,(c+e)%3,e) for f,c,d in S for e in range(3) if (e or free) and (d is None or (d+e)%3))
states={frozenset({(None,0,None)}):''};found={};pairs={}
for L in range(1,21):
 nxt={}
 for S,mask in states.items():
  for free in (0,1):nxt.setdefault(step(S,free),mask+str(free))
 states=nxt
 for S,mask in states.items():
  if L<2:continue
  pair=frozenset((f,d) for f,c,d in S if c==1)
  sig=frozenset(mapping[a] for a in pair)
  if sig:
   found.setdefault(sig,(L+1,mask))
   pairs.setdefault(sig,pair)
Sigs=sorted(found,key=lambda x:(len(x),sorted(x)))
for sig in Sigs:
 assert sig&set('ABC')
 assert not (sig<=set('AD') and 'D' in sig)
 assert ('A' in sig or 'C' in sig or 'D' not in sig or 'B' in sig)
def color_class(sig):
 return 0 if sig=={'A'} else 1 if not sig&set('ACD') else 2
def formula(sigs):
 m=len(sigs)
 t=sum(not(s&set('ABE')) for s in sigs)
 a,b,f=(sum(color_class(s)==i for s in sigs) for i in range(3))
 if not t or m%2 or not a:return True
 if b==0 and f==1:return False
 return not any(m%(z-1)==1 and (b,f) in ((z-1,1),(z,1),(z-1,2)) for z in (4,16))
def mask(p,sig):
 G=[gcd(p[i],*(p[j]-1 for j in range(3) if j!=i))==1 for i in range(3)]
 H=[gcd(p[i]-2,*(p[j] for j in range(3) if j!=i))==1 for i in range(3)]
 out=0
 for i in range(3):
  j,k=[x for x in range(3) if x!=i]
  tests={'A':G[j] and G[k],'B':G[i], 'C':(G[j] and H[j]) or (G[k] and H[k]), 'D':H[j] and H[k], 'E':G[i] and (G[j] or G[k]), 'F':G[i] and (H[j] or H[k])}
  if any(tests[x] for x in sig):out|=1<<i
 return out
def precompute(m):
 O=[]
 for x in range(m+1):
  for y in range(x,m+1):
   z=2*m-x-y
   if y<=z<=m:
    p=(x,y,z);ms=[mask(p,s) for s in Sigs]
    O.append((tuple(ms),tuple(sum(m-p[i] for i in range(3) if S>>i&1) for S in range(7))))
 return O
def exact(O,ids):
 counts=Counter(ids)
 for ms,cs in O:
  if all(sum(c for j,c in counts.items() if ms[j]&~S==0)<=cs[S] for S in range(7)):return True
 return False
n=0
for m in range(2,5):
 O=precompute(m)
 for ids in combinations_with_replacement(range(len(Sigs)),m):
  pred=formula([Sigs[i] for i in ids]);act=exact(O,ids)
  assert pred==act,(m,ids,[Sigs[i] for i in ids],pred,act)
  n+=1
print('all mixed signatures',n,len(Sigs),flush=True)
R=Random(29);n=0
for m in (5,6,10,16,20,30,46,76):
 O=precompute(m)
 for _ in range(400):
  a=R.randrange(m+1);b=R.randrange(m-a+1);f=m-a-b
  ids=[R.choice([i for i,s in enumerate(Sigs) if color_class(s)==j]) for j,k in enumerate((a,b,f)) for _ in range(k)]
  pred=formula([Sigs[i] for i in ids]);act=exact(O,ids)
  assert pred==act,(m,ids,[Sigs[i] for i in ids],pred,act)
  n+=1
print('random mixed signatures',n)
