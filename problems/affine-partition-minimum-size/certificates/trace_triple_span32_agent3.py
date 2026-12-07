# Exact constant-character triple-signature span census.
from collections import defaultdict,Counter
from itertools import combinations
q=32
mul=lambda a,b: __import__('functools').reduce(lambda z,i:z^(a<<i if b>>i&1 else 0),range(5),0)
def m(a,b):
 c=mul(a,b)
 for i in range(8,4,-1):
  if c>>i&1:c^=37<<(i-5)
 return c
inv={a:next(b for b in range(1,32) if m(a,b)==1) for a in range(1,32)}
D=defaultdict(list);bad=set()
pi=lambda a,b:(a>>1)+16*(b>>1)
for r in range(2,32):
 for a in range(32):
  for b in range(32):
   u,v=pi(a,b),pi(m(r,a),m(r,b))
   if not u:continue
   if not v or u==v or not a or not b or a==b:bad.add((u,v));continue
   D[u,v].append((r,m(b,inv[a]),a))
for u in range(1,256):bad.update([(u,0),(u,u),(0,u)])
for p in bad:D.pop(p,None)
T=[k for k,v in D.items() if len(v)==3]
def good(P):
 rm={};mr={};masks=defaultdict(set)
 for p in P:
  if p in bad:return False
  for r,m,a in D.get(p,[]):
   if r in rm and rm[r]!=m or m in mr and mr[m]!=r:return False
   rm[r]=m;mr[m]=r;masks[r].add(a)
   if len(masks[r])>3:return False
 return True
D={u|(w<<8):ss for (u,w),ss in D.items()};bad={u|(w<<8) for u,w in bad};T=[u|(w<<8) for u,w in T]
# valid span, no zero nonrational signature, maps injective, masks<=3.
def extend(S,rm,mr,masks,p):
 Q=[x^p for x in S];
 rm=rm.copy();mr=mr.copy();masks=masks.copy()
 for y in Q:
  if y in bad:return None
  for r,m,a in D.get(y,()):
   if (rm[r] and rm[r]!=m) or (mr[m] and mr[m]!=r):return None
   rm[r]=m;mr[m]=r;masks[r]|=1<<a
   if masks[r].bit_count()>3:return None
 return S+Q,rm,mr,masks
visited=[set() for _ in range(6)];best=[0]*6;example=[]
Ts=set(T)
def dfs(S,rm,mr,masks,depth):
 global example
 key=tuple(sorted(S));
 if key in visited[depth]:return
 visited[depth].add(key)
 score=len(Ts.intersection(S));
 if score>best[depth]:best[depth]=score;example=S
 if depth==5:return
 for p in T:
  if p in S:continue
  e=extend(S,rm,mr,masks,p)
  if e:dfs(*e,depth+1)
dfs([0],[0]*32,[0]*32,[0]*32,0)
print('span states',list(map(len,visited)),'max triples per rank',best,'example',example)
