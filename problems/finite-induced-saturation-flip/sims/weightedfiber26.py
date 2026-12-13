from itertools import combinations, permutations,product
from collections import deque
from math import comb
BULL=set()
P=list(combinations(range(5),2))
for p in permutations(range(5)):
 e={tuple(sorted((p[i],p[j]))) for i,j in [(0,1),(0,2),(1,2),(0,3),(1,4)]}
 BULL.add(sum(1<<k for k,pair in enumerate(P) if pair in e))
def pairs(n): return [(i,j) for j in range(1,n) for i in range(j)]
def bit(i,j):
 i,j=sorted((i,j));return 1<<(j*(j-1)//2+i)
def adj(g,i,j): return i!=j and bool(g&bit(i,j))
def admissible(g,col):
 n=len(col)
 def aa(i,j,ab):
  if j<n:return adj(g,i,j)
  if i<n:return col[i]!=2 if j==n else col[i]==1
  return ab
 for s in combinations(range(n+2),5):
  a=sum(1<<k for k,(i,j) in enumerate(P) if aa(s[i],s[j],False))
  b=sum(1<<k for k,(i,j) in enumerate(P) if aa(s[i],s[j],True))
  if a in BULL or b in BULL:return False
 return True

def rules(col):
 n=len(col);rs=[]
 for ss in combinations(range(n+2),5):
  m=0;bad=set();fixed=0;sem=0;inner=[]
  for k,(i,j) in enumerate(P):
   x,y=ss[i],ss[j]
   if y<n:inner.append((bit(x,y),1<<k));m|=bit(x,y)
   elif x<n:
    if (col[x]!=2 if y==n else col[x]==1): fixed|=1<<k
   else:sem=1<<k
  for s in BULL:
   for vv in [fixed,fixed|sem]:
    if s&~sum(b for a,b in inner)==vv:
     bad.add(sum(a for a,b in inner if s&b))
  if bad:rs.append((m,bad))
 return rs

def legal(g,rs):return all(g&m not in bad for m,bad in rs)

def target(g,col):
 cf=[bit(i,j) for i,j in pairs(len(col)) if {col[i],col[j]}=={0,2}]
 ce=[bit(i,j) for i,j in pairs(len(col)) if {col[i],col[j]}=={0,1}]
 return all(not g&b for b in cf) or all(g&b for b in ce)

# Compute a small representative graph for a block edit with uniform internals.
# Subbags with same completed-row pattern are modules, hence one rep enough.
def rep(g,col,u,v,types,rows,cols,active,done,partial):
 # rows, cols = number of vertices in each endpoint module (actual weights)
 # done = count of rows already toggled. partial = # columns toggled of active row.
 # if partial=0 there need be no active row.
 tags=[];cs=[];state=[]
 for i,c in enumerate(col):
  if i==u:
   if done:tags.append(i);cs.append(c);state.append(1)
   if partial:tags.append(i);cs.append(c);state.append(2)
   if rows-done-bool(partial)>0:tags.append(i);cs.append(c);state.append(0)
  elif i==v:
   if partial:tags.append(i);cs.append(c);state.append(1)
   if cols-partial>0:tags.append(i);cs.append(c);state.append(0)
  else:tags.append(i);cs.append(c);state.append(0)
 z=0
 for i,j in pairs(len(cs)):
  x,y=tags[i],tags[j];a,b=state[i],state[j]
  if x==y:edge=types[0 if x==u else 1]
  elif {x,y}=={u,v}:
   if x!=u:a,b=b,a
   edge=adj(g,x,y)^(a==1 or (a==2 and b==1))
  else:edge=adj(g,x,y)
  if edge:z|=bit(i,j)
 return admissible(z,cs)

def safe_block(g,col,w,u,v):
 if w[u]==w[v]==1:return True
 for types in product((False,True),repeat=2):
  if all(rep(g,col,u,v,types,w[u],w[v],True,i,j) for i in range(w[u]) for j in range(w[v])):return True
  if all(rep(g,col,v,u,types,w[v],w[u],True,i,j) for i in range(w[v]) for j in range(w[u])):return True
 return False

def bfs(col,w):
 n=len(col);rs=rules(col);P=pairs(n);states={g for g in range(1<<len(P)) if legal(g,rs)}
 seen={g for g in states if target(g,col)};q=deque(seen);forbidden=0
 while q:
  g=q.popleft()
  for i,j in P:
   h=g^bit(i,j)
   if h not in states or h in seen:continue
   if safe_block(g,col,w,i,j):seen.add(h);q.append(h)
   else:forbidden+=1
 return len(states),len(seen),forbidden,sorted(states-seen)
if __name__=='__main__':
 import sys
 total=[0,0,0,0];badcases=[]
 # heavy weights >= 4, singleton exterior otherwise. One heavy reduces 9 vertices to <=6.
 for n in range(3,7):
  for c in range(1,n-1):
   for e in range(1,n-c):
    f=n-c-e
    if e>f:continue
    col=[0]*c+[1]*e+[2]*f
    loc=[0,c,c+e]
    for h in loc:
     for size in range(4,10-n+1):
      w=[1]*n;w[h]=size
      a,b,z,bad=bfs(col,w)
      total[0]+=1;total[1]+=a;total[2]+=b;total[3]+=z
      if bad:badcases.append((col,w,bad));print('BAD',col,w,a,b,z,bad[:10],flush=True)
    if n==3:
     for i,j in combinations(loc,2):
      w=[1]*n;w[i]=w[j]=4
      a,b,z,bad=bfs(col,w);total[0]+=1;total[1]+=a;total[2]+=b;total[3]+=z
      if bad:badcases.append((col,w,bad));print('BAD',col,w,a,b,z,bad[:10],flush=True)
    print('PROFILE',col,'TOTAL',total,'badcases',len(badcases),flush=True)
 print('FINAL',total,'badcases',len(badcases))
