# degree-eight closed-surface local obstruction search
from itertools import combinations
from collections import Counter
from functools import lru_cache
import time
D=int(__import__("sys").argv[1]) if len(__import__("sys").argv)>1 else 8;FULL=(1<<D)-1;rot=lambda s:((s<<1)&FULL)|(s>>(D-1));edge=lambda s:s&rot(s)
end=lambda s:edge(s)|(edge(s)>>1)|((edge(s)&1)<<(D-1))
I=tuple(s for s in range(FULL+1) if not edge(s));I3=tuple(s for s in I if s.bit_count()==3)
C={s:tuple(t for t in I3 if s&t==t) for s in range(FULL+1)}
@lru_cache(maxsize=200000)
def graph(masks,extra=()):
 n=len(masks);nbr=[0]*n
 for i,s in enumerate(masks):
  for j in range(i):
   if (s&masks[j]).bit_count()<=1:
    nbr[i]|=1<<j;nbr[j]|=1<<i
 for i,j in extra:
  if i==j or (masks[i]&masks[j]).bit_count()>2:return
  nbr[i]|=1<<j;nbr[j]|=1<<i
 for i in range(n):
  for j in range(i):
   if nbr[i]>>j&1:
    z=nbr[i]&nbr[j]
    if z.bit_count()+(masks[i]&masks[j]).bit_count()>2:return
    while z:
     v=z&-z;z^=v;k=v.bit_length()-1
     if nbr[k]&z:return
 for b in range(D):
  sb=1<<b;ids=sum(1<<i for i,s in enumerate(masks) if s&sb);ep=[]
  for i,s in enumerate(masks):
   if end(s)&sb:ep.append(i)
   if s&sb and (nbr[i]&ids).bit_count()>(1 if end(s)&sb else 2):return
  if len(ep)!=2:return
  remain=ids
  while remain:
   v=remain&-remain;seen=v;front=v;ec=0
   while front:
    w=front&-front;front^=w;i=w.bit_length()-1;nei=nbr[i]&ids;ec+=nei.bit_count()
    new=nei&~seen;seen|=new;front|=new
   size=seen.bit_count()
   if ec!=2*(size-1):return
   if all(seen>>i&1 for i in ep) and (size<D-3 or seen!=ids):return
   remain&=~seen
 return tuple(nbr)

def check(masks,extra=()):
 extra=tuple(sorted(set(tuple(sorted(e)) for e in extra)))
 return graph(tuple(masks),extra)

def canon(masks):
 r=[]
 for reflect in range(2):
  for t in range(D):
   r.append(tuple(sorted(sum(1<<(((-i if reflect else i)+t)%D) for i in range(D) if s>>i&1) for s in masks)))
 return min(r)

def options(masks,extra,nbr):
 n=len(masks)
 pool=[s for s in I if check(masks+(s,),extra) is not None]
 best=None
 def test(target,known,new,links):
  nonlocal best
  cand=[]
  for j in known:
   ex=extra+tuple((x,j) for x in links)
   if check(masks,ex) is not None:cand.append((masks,ex))
  for s in new:
   ex=extra+tuple((x,n) for x in links)
   if check(masks+(s,),ex) is not None:cand.append((masks+(s,),ex))
  if best is None or len(cand)<len(best[1]):best=(target,cand)
  return len(cand)>0
 for x,m in enumerate(masks):
  for b in range(D):
   if not m>>b&1:continue
   need=1 if end(m)>>b&1 else 2
   old=sum(bool(nbr[x]>>j&1) for j in range(n) if masks[j]>>b&1)
   if old==need:continue
   if not test(('L-X',b,x),[j for j in range(n) if j!=x and masks[j]>>b&1 and not nbr[x]>>j&1],[s for s in pool if s>>b&1],(x,)):return best
 for x in range(n):
  for y in range(x):
   if not nbr[x]>>y&1:continue
   need=2-(masks[x]&masks[y]).bit_count()-(nbr[x]&nbr[y]).bit_count()
   if need<=0:continue
   if not test(('X-X',x,y),[j for j in range(n) if j not in (x,y) and not (nbr[x]&nbr[y])>>j&1],pool,(x,y)):return best
 # independent triples forced by mask/nonedge constraints, find necessary witnesses
 # Build entire known graph indices: 0...D-1 L, D central v, D+1... X
 adj=[0]*(D+1+n)
 for i in range(D):
  adj[i]|=(1<<((i-1)%D))|(1<<((i+1)%D))|(1<<D)
 adj[D]=FULL
 for x,m in enumerate(masks):
  u=D+1+x;adj[u]=m|(nbr[x]<<(D+1))
  for b in range(D):
   if m>>b&1:adj[b]|=1<<u
 def possible(i,j):
  if adj[i]>>j&1:return True
  if i<=D or j<=D:return False
  return check(masks,extra+((i-D-1,j-D-1),)) is not None
 for a,b,c in combinations(range(len(adj)),3):
  if any(possible(i,j) for i,j in [(a,b),(a,c),(b,c)]):continue
  # all nonedges in every completion
  nn=(adj[a]&adj[b]&adj[c]);need=2-nn.bit_count()
  if need<=0:continue
  # at least one additional common neighbor. Any old L or v would already be known.
  tt=(a,b,c);links=tuple(i-D-1 for i in tt if i>D);L=sum(1<<i for i in tt if i<D)
  # If v in triple, unknown X cannot see v; L common already known => violation.
  if D in tt:return (('triple',tt),[])
  known=[j for j,m in enumerate(masks) if D+1+j not in tt and not nn>>(D+1+j)&1 and m&L==L]
  new=[s for s in pool if s&L==L]
  if not test(('triple',tt),known,new,links):return best
 return best

# Branch only on witnesses of required properties. A bounded depth cut is OPEN, never UNSAT.
counts=Counter();seen2=set();start=time.time();limit=25

def prove(masks,extra=(),depth=0):
 extra=tuple(sorted(set(tuple(sorted(e)) for e in extra)))
 k=(masks,extra)
 if k in seen2:return True
 counts['nodes']+=1;counts['maxdepth']=max(counts['maxdepth'],depth)
 if depth>=limit:
  counts['open']+=1;print('OPEN LIMIT',masks,extra,flush=True);return False
 nbr=check(masks,extra)
 if nbr is None:return True
 z=options(masks,extra,nbr)
 if z is None:
  counts['open']+=1;print('OPEN FULL',masks,extra,flush=True);return False
 target,children=z
 if not children:counts['closed_leaf']+=1;seen2.add(k);return True
 for m,e in children:
  if not prove(m,e,depth+1):return False
 seen2.add(k);return True


# All representative families. Edge index i denotes {i-1,i}.
R=tuple(s for s in range(1,FULL+1) if edge(s) and not (s&rot(s)&rot(rot(s))))
by=[[s for s in R if edge(s)>>i&1] for i in range(D)]
seen=set(); cover=Counter()
def enumerate_covers(covered=0,reps=()):
 if covered==FULL:
  cover['labeled']+=1
  r=canon(reps)
  if r in seen:return
  seen.add(r);cover['orbits']+=1
  if check(r) is None:return
  cover['valid']+=1
  assert prove(r), ('unclosed orbit',r)
  return
 i=((FULL^covered)&-(FULL^covered)).bit_length()-1
 for s in by[i]:
  e=edge(s)
  if e&covered:continue
  adj=rot(e)|(e>>1)|((e&1)<<(D-1))
  if any(edge(r)&adj and (r&s).bit_count()<2 for r in reps):continue
  enumerate_covers(covered|e,reps+(s,))

if __name__=='__main__':
 enumerate_covers();print('PASS',D,cover,counts,'seconds',round(time.time()-start,3))
