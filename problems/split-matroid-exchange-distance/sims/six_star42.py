#!/usr/bin/env python3
# Positive first-failure certificate for a disjoint simple rank-three six-cycle.
from itertools import combinations
from functools import lru_cache
N=6
bit=lambda i:1<<i
mk=lambda *q:sum(bit(i) for i in q)
X=tuple(mk(i,6+2*i,7+2*i) for i in range(N))
Y=tuple(mk((i-1)%N,6+2*i,7+2*i) for i in range(N))
lines=tuple(sorted(mk(i,(i+3)%6,*[6+2*j+k for j in range(N) if (j+1)%3==i%3 for k in range(2)]) for i in range(3)))
bases=frozenset(X+Y)

def legal(ls,r):return all(r&l!=r for l in ls)
def add(ls,bs,r):
 ls=list(ls)
 while True:
  hit=next((i for i,l in enumerate(ls) if (l&r).bit_count()>=2),None)
  if hit is None:break
  r|=ls.pop(hit)
 if any(b&r==b for b in bs):return None
 return tuple(sorted(ls+[r]))

def build(i,j,d,head_indices):
 z=list(X);path=[];tested=[]
 def sw(i,a,j,b):
  assert z[i]&bit(a) and z[j]&bit(b)
  z[i]^=bit(a)|bit(b);z[j]^=bit(a)|bit(b)
  path.append((i,a,j,b));tested.extend((z[i],z[j]))
 sw(i,d,j,j)
 # cyclic head i+1..j-1; tail j+1..i-1
 h=(i+1)%6;t=(j+1)%6;u=i;v=j
 for k in range(4):
  if k in head_indices:sw(i,u,h,h);u=h;h=(h+1)%6
  else:sw(i,v,t,t);v=t;t=(t+1)%6
 sw(i,u,j,d)
 assert tuple(z)==Y
 return tuple(path),tuple(dict.fromkeys(tested))

P=[]
for i in range(6):
 for j in range(6):
  if i==j:continue
  h=(j-i-1)%6
  for d in (6+2*i,7+2*i):
   for hs in combinations(range(4),h):
    p,tests=build(i,j,d,hs)
    if all(legal(lines,r) for r in tests):P.append((p,tests))
print('templates',len(P),flush=True)
NODES=0;LEAVES=0;DEPTH=0;MAXDEP=0;CERT=[]
def prove(ls,bs,depth=0):
 global NODES,LEAVES,MAXDEP
 NODES+=1;MAXDEP=max(MAXDEP,depth)
 if NODES%10000==0:print('nodes',NODES,'depth',depth,flush=True)
 # Minimize number of consistent first failures; first choose paths with few unknown triples.
 choices=[(len(set(t)-bs),i) for i,(p,t) in enumerate(P) if all(legal(ls,r) for r in t)]
 if not choices:
  print('RESIDUAL',ls,bs,'depth',depth,flush=True);return False
 _,i=min(choices);p,t=P[i];CERT.append(('P',i));branches=0
 for r in t:
  if r in bs:continue
  nl=add(ls,bs,r)
  if nl is not None:
   branches+=1;CERT.append(('B',r))
   if not prove(nl,bs,depth+1):return False
  bs=bs|{r}
 if not branches:LEAVES+=1
 CERT.append(('E',))
 return True
if __name__=='__main__':
 ok=prove(lines,bases);print('RESULT',ok,'nodes',NODES,'leaves',LEAVES,'depth',MAXDEP)
 if ok:
  with open('six_star42.cert','w') as f:
   for l in CERT:f.write(' '.join(map(str,l))+'\n')
