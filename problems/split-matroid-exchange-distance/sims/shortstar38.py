#!/usr/bin/env python3
# Positive first-failure proof of a short disjoint row-simple rotation.
from itertools import combinations
from functools import lru_cache
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 7
bit=lambda i:1<<i
mk=lambda *q:sum(bit(i) for i in q)
X=tuple(mk(i,N+2*i,N+2*i+1) for i in range(N))
Y=tuple(mk((i-1)%N,N+2*i,N+2*i+1) for i in range(N))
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
lines=()
for i in range(N):
 lines=add(lines,bases,mk((i+1)%N,(i-2)%N,N+2*i,N+2*i+1))
 if lines is None:raise AssertionError('root inconsistent')

def build(i,j,d,head_indices):
 z=list(X);path=[];tested=[]
 def sw(i,a,j,b):
  assert i!=j and z[i]&bit(a) and z[j]&bit(b)
  z[i]^=bit(a)|bit(b);z[j]^=bit(a)|bit(b)
  path.append((i,a,j,b));tested.extend((z[i],z[j]))
 sw(i,d,j,j)
 h=(i+1)%N;t=(j+1)%N;u=i;v=j
 for k in range(N-2):
  if k in head_indices:sw(i,u,h,h);u=h;h=(h+1)%N
  else:sw(i,v,t,t);v=t;t=(t+1)%N
 sw(i,u,j,d)
 assert tuple(z)==Y
 return tuple(path),tuple(dict.fromkeys(tested))
P=[]
for i in range(N):
 for j in range(N):
  if i==j:continue
  h=(j-i-1)%N
  for d in (N+2*i,N+2*i+1):
   for hs in combinations(range(N-2),h):
    p,tests=build(i,j,d,hs)
    if all(legal(lines,r) for r in tests):P.append((p,tests))
print('N',N,'templates',len(P),flush=True)
NODES=0;LEAVES=0;MAXDEP=0;CERT=[]
def prove(ls,bs,choices,depth=0):
 global NODES,LEAVES,MAXDEP
 NODES+=1;MAXDEP=max(MAXDEP,depth)
 if NODES%10000==0:print('nodes',NODES,'depth',depth,flush=True)
 choices=[(len(set(P[i][1])-bs),i) for i in choices if all(legal(ls,r) for r in P[i][1])]
 if not choices:
  print('RESIDUAL',ls,bs,'depth',depth,flush=True);return False
 _,i=min(choices);p,t=P[i];CERT.append(('P',i));branches=0
 choices=[i for _,i in choices]
 for r in t:
  if r in bs:continue
  nl=add(ls,bs,r)
  if nl is not None:
   branches+=1;CERT.append(('B',r))
   if not prove(nl,bs,choices,depth+1):return False
  bs=bs|{r}
 if not branches:LEAVES+=1
 CERT.append(('E',))
 return True
if __name__=='__main__':
 ok=prove(lines,bases,range(len(P)));print('RESULT',ok,'nodes',NODES,'leaves',LEAVES,'depth',MAXDEP)
 if ok:
  with open('shortstar%d.cert'%N,'w') as f:
   for l in CERT:f.write(' '.join(map(str,l))+'\n')
