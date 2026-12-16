"""Exact modular residual reachability for arbitrary positive marker m.
A4 phase condition: input difference in D union {0} implies output in D.
D symmetric and excludes 0. No bound on factor count or core rank.
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter
from screen import info,DS,decode,enc,cost

@lru_cache(None)
def gapword(w):
 c=w.strip('b');l=len(w)-len(w.lstrip('b'));r=len(w)-len(w.rstrip('b'))
 return l,tuple(len(s) for s in c.split('a')[1:-1]),r
@lru_cache(None)
def cancel(g,r,h,s,m):
 k=min(len(g),len(h))
 if g[:k]!=h[:k]:return None
 if len(g)==len(h):return ('end',(r-s)%m)
 if len(g)>len(h):g,r,h,s=h,s,g,r
 d=h[k]-r
 return (d,h[k+1:],s) if d>=0 else None
@lru_cache(None)
def initial(u,v,m):
 l,g,r=gapword(u);k,h,s=gapword(v)
 return (l-k)%m,cancel(g,r,h,s,m)
@lru_cache(None)
def advance(state,w,m):
 d,g,s=state;l,h,r=gapword(w)
 if d<l or (d-l)%m:return None
 return cancel(h,r,g,s,m)

def mod_add(C,R,w,m,D):
 S=set(R);q=[]
 def push(x):
  if x is None:return True
  if x[0]=='end':return x[1] in D
  if x not in S:S.add(x);q.append(x)
  return True
 for v in C:
  d,st=initial(v,w,m)
  if d in D|{0} and not push(st):return None
 for r in R:
  if not push(advance(r,w,m)):return None
 for r in q:
  if not push(advance(r,w,m)):return None
  for v in C:
   if not push(advance(r,v,m)):return None
 return frozenset(S)

def mod_reach(C,m,D):
 F=[];R=frozenset()
 for w in C:
  if 'a' not in w:continue
  R=mod_add(F,R,w,m,D)
  if R is None:return None
  F.append(w)
 return R

def mod_graph(base,V,m,D,rs=1):
 F=[w for w in base if 'a' in w];R=mod_reach(F,m,D)
 if R is None:return None,None,None
 typ=Counter(info(w)[:2] for w in F)
 ok=[];RR=[]
 for w in V:
  a,b=info(w)[:2]
  if a<=rs and typ[a,b]:continue
  Rw=mod_add(F,R,w,m,D)
  if Rw is not None:ok.append(w);RR.append(Rw)
 n=len(ok);adj=[0]*n
 for i,w in enumerate(ok):
  for j in range(i):
   v=ok[j]
   if info(w)[:2]==info(v)[:2] and info(w)[0]<=rs:continue
   if mod_add(F+[w],RR[i],v,m,D) is not None:adj[i]|=1<<j;adj[j]|=1<<i
 return tuple(ok),adj,R

def mod_clauses(cnf,words,ids,m,D,guard=()):
 states={};queue=[]
 def dest(st):
  if st is None:return None
  if st[0]=='end':return [] if st[1] not in D else None
  if st not in states:states[st]=cnf.var();queue.append(st)
  return [states[st]]
 for i,j in combinations(range(len(words)),2):
  d,st=initial(words[i],words[j],m)
  if d not in D|{0}:continue
  v=dest(st)
  if v is not None:cnf.add(*guard,-ids[i],-ids[j],*v)
 for st in queue:
  for w,i in zip(words,ids):
   v=dest(advance(st,w,m))
   if v is not None:cnf.add(*guard,-states[st],-i,*v)
 return len(states)
