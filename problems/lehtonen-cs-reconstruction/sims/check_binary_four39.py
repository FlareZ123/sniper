"""Exact finite-cylinder proof for binary shapes of maximum weight 4.
No external libraries. Every pruned cylinder is either identically excluded by a
proved arithmetic obstruction, or contains an aligned smaller pairing of mass
at least 8. Positive seeds are independently replayed as literal paths.
"""
from itertools import permutations, combinations_with_replacement
from collections import Counter, defaultdict, deque
from functools import lru_cache

C=4
U=tuple((1,)+p for j in range(4) for p in permutations((2,3,4),j))
E=((2,),(3,),(4,),(2,3),(2,4),(3,4),(2,3,4),(2,4,3))
V=tuple(tuple(c.count(i) for i in (1,2,3,4)) for c in E)

def cyc_slots(c):return tuple(zip(c,c[1:]+c[:1]))
def slots(core,n):return tuple(e for c in core for e in cyc_slots(c))+tuple(e for x,c in zip(n,E) for _ in range(x) for e in cyc_slots(c))
def stock(core,n):return tuple(sum(c.count(i) for c in core)+sum(x*v[i-1] for x,v in zip(n,V)) for i in (1,2,3,4))
def mass(s):return sum((i+1)*v for i,v in enumerate(s))
def visible(s):
 p=0
 for i,c in enumerate(s):
  if c and p<i:return False
  p+=(i+1)*c
 return True

def bad_clause(s,free):
 # Check a linear identity on the entire cylinder with free nonnegative increments.
 m,a,b,c=s
 def eq(coeff,rhs=0):return sum(x*y for x,y in zip(coeff,s))==rhs and all(sum(x*y for x,y in zip(coeff,V[i]))==0 for i in free)
 if eq((0,0,0,1)):return 'B<=3'
 if not c:return None
 if m==1 and eq((0,1,0,0)):return 'invisible1'
 if m==2 and eq((0,1,1,0)):return 'invisible2'
 if eq((-1,1,0,-1)):return 'mod3'
 if eq((-1,0,1,0)):return 'mod4'
 if eq((-1,0,0,1)) and eq((0,1,-1,0)):return 'mod5'
 if eq((-1,1,0,0)) and eq((-1,0,0,1)) and eq((0,0,1,0)):return 'mod7'
 if m==1 and eq((0,1,0,0),1):return 'one_two'
 if eq((0,0,1,0)) and eq((0,1,0,-1)):return 'even_equal'
 if m==1 and eq((0,0,1,0)) and eq((0,-1,0,1),1):return 'star4'
 if m==2 and not free and (a,b,c) in ((0,1,1),(0,1,2),(0,1,3),(1,0,2)):return 'finite'
 return None

def literal_edges(ws):
 # Each key is the pair of literal subset sums; value is one witnessing bit mask.
 D={(0,0):0}
 for i,(a,b) in enumerate(ws):
  for (x,y),code in list(D.items()):D.setdefault((x+a,y+b),code|(1<<i))
 return D

@lru_cache(None)
def aligns(ws):
 N=sum(a for a,b in ws);B=N+1;par=list(range(2*B))
 def root(x):
  while x!=par[x]:par[x]=par[par[x]];x=par[x]
  return x
 for x,y in literal_edges(ws):par[root(x)]=root(y+B)
 return all(root(x)==root(x+B) for x in range(B))

def paths(ws):
 N=sum(a for a,b in ws);B=N+1;adj=defaultdict(list)
 for (x,y),code in literal_edges(ws).items():adj[x].append((y+B,code));adj[y+B].append((x,code))
 cert=[]
 for x in range(N//2+1):
  q=deque([x]);seen={x:None}
  while q and x+B not in seen:
   v=q.popleft()
   for w,c in adj[v]:
    if w not in seen:seen[w]=(v,c);q.append(w)
  assert x+B in seen
  p=[];v=x+B
  while v!=x:v,c=seen[v];p.append(c)
  p=p[::-1];v=x;side=0
  for c in p:
   assert 0<=c<2**len(ws)
   l=sum(a for j,(a,b) in enumerate(ws) if c>>j&1);r=sum(b for j,(a,b) in enumerate(ws) if c>>j&1)
   if side:assert v==r;v=l
   else:assert v==l;v=r
   side^=1
  assert v==x and side==1
  cert.append(p)
 return cert

def cover():
 stats=Counter();data=[]
 for m in (1,2):
  for core in combinations_with_replacement(U,m):
   good=[];allseed=[]
   def rec(i,n):
    stats['nodes']+=1
    if any(all(a<=b for a,b in zip(g,n)) for g in good):stats['padding']+=1;return
    s=stock(core,n);free=tuple(j for j in range(8) if j>=i or n[j]==C)
    why=bad_clause(s,free)
    if why:stats[why]+=1;return
    N=mass(s)
    if (N>=8 or i==8) and visible(s):
     ws=slots(core,n);stats['test']+=1
     if aligns(tuple(sorted(ws))):
      cert=paths(ws);allseed.append((n,cert));stats['good']+=1;stats['paths']+=len(cert);stats['steps']+=sum(map(len,cert))
      if N>=8:good.append(n)
      return
    assert i<8,(core,n,s,free)
    for z in range(C+1):rec(i+1,n[:i]+(z,)+n[i+1:])
   rec(0,(0,)*8)
   data.append((core,allseed))
  print('m',m,'stats',dict(stats),flush=True)
 assert len(data)==152
 return data,stats

# Explicit finite lower witnesses: the closed sets have equal membership on every literal edge.
NEG=[(((1,1),)*2+((3,4),(4,3)),(3,5),(4,6),3),
     (((1,4),(4,1))*2+((3,3),),(1,7),(4,),1),
     (((1,4),(4,1))*2+((3,4),(4,3)),(1,3,6,8,13,15),(2,4,9,11,14,16),1),
     (((1,4),(4,1))*2+((2,2),),(3,9),(6,),3)]

def main():
 data,stats=cover()
 for ws,L,R,x in NEG:
  assert x in L and x not in R
  assert all((u in L)==(v in R) for u,v in literal_edges(ws))
 assert stats['good']==491
 print('PASS 152 cores, 491 positive seeds, 4 finite negative witnesses, 0 uncovered cylinders')
 return data
if __name__=='__main__':main()
