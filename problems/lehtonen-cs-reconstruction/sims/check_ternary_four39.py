"""Exact ternary max-weight-four weak reconstruction proof checker.
Run Python 3; no dependencies. Partition/cycle cover plus literal path witnesses.
"""
from itertools import permutations, combinations_with_replacement
from collections import Counter, defaultdict, deque
from functools import lru_cache

SALL=(1,2,3,4)
U=tuple((1,)+p for j in range(4) for p in permutations((2,3,4),j))
E=((2,),(3,),(4,),(2,3),(2,4),(3,4),(2,3,4),(2,4,3))

def partitions(S):
 if not S: yield ();return
 x,*ys=S
 for p in partitions(ys):
  yield ((x,),)+p
  for i,s in enumerate(p):yield p[:i]+((x,)+s,)+p[i+1:]

def edges(c):return tuple(zip(c,c[1:]+c[:1]))

def allowed_parts(S):
 seen=set()
 for p in partitions(S):
  for q in partitions(S):
   if len(p)!=len(q):continue
   for qq in permutations(q):
    z=tuple(sorted((tuple(sorted(a)),tuple(sorted(b))) for a,b in zip(p,qq)))
    if all(a==b for a,b in z):continue
    z2=tuple(sorted((b,a) for a,b in z));z=min(z,z2)
    if z in seen:continue
    seen.add(z)
    A=set((i,j) for a,b in z for i in a for j in b)
    uc=tuple(c for c in U if all(e in A for e in edges(c)))
    ec=tuple(c for c in E if all(e in A for e in edges(c)))
    if not uc or not set(S)<=set(v for c in uc+ec for v in c):continue
    yield z,uc,ec

def stock(core,es,ns):return tuple(sum(c.count(i) for c in core)+sum(n*c.count(i) for c,n in zip(es,ns)) for i in SALL)

def canon(s,z):
 out=[]
 for I,J in z:
  i=j=0;a=s[I[0]-1];b=s[J[0]-1]
  while i<len(I) and j<len(J):
   d=min(a,b);assert d>0;out.append((I[i],J[j],d));a-=d;b-=d
   if a==0:
    i+=1
    if i<len(I):a=s[I[i]-1]
   if b==0:
    j+=1
    if j<len(J):b=s[J[j]-1]
  assert i==len(I) and j==len(J)
 return tuple(sorted(out))

def visible(s):
 T=0
 for i,c in enumerate(s):
  if c and T<2*i:return False
  T+=(i+1)*c
 return True

FINITE=((2,3,0,2),(3,2,0,3),(4,0,1,1),(4,1,0,4))

def bad(s,es,free):
 m,a,b,c=s
 def eq(co,rhs=0):return sum(x*y for x,y in zip(co,s))==rhs and all(sum(co[v-1] for v in es[i])==0 for i in free)
 if eq((0,0,0,1)):return 'B<=3'
 if not c:return None
 if m<2:return 'invisible'
 if m in (2,3) and b and eq((0,1,0,0)):return 'invisible'
 if m+2*a+3*b<6 and all(not any(v in (1,2,3) for v in es[i]) for i in free):return 'invisible'
 if eq((-1,1,0,-1)):return 'mod3'
 if eq((-1,0,1,0)):return 'mod4'
 if eq((-1,0,0,1)) and eq((0,1,-1,0)):return 'mod5'
 if eq((-1,1,0,0)) and eq((-1,0,0,1)) and eq((0,0,1,0)):return 'mod7'
 if m==2 and eq((0,1,0,0),1) and eq((0,0,1,0),1):return 'star134'
 if m==2 and eq((0,1,0,0),2):return 'swap12'
 if m in (2,3) and eq((0,0,1,0)) and eq((0,1,0,-1)):return 'parity'
 if not free and s in FINITE:return 'finite'
 return None

def feasible_support(s,es,free,S):return all(s[i-1] or any(i in es[j] for j in free) for i in S)

def comps3(n):
 return [(a,b,n-a-b) for a in range(n+1) for b in range(n-a+1)]

def grouped_edges(mat):
 N=sum(a*c for a,b,c in mat);B=N+1
 E={(0,0):0};r=1
 for a,b,c in mat:
  alloc=[]
  for p,q,z in comps3(c):
   code=sum(3**i for i in range(p,p+q))+2*sum(3**i for i in range(p+q,c));t=p+B*q
   alloc.append((a*t,b*t,code*r))
  E={(x+u,y+v):h+j for (x,y),h in E.items() for u,v,j in alloc};r*=3**c
 return N,E

def literal_edge(ws,z,N):
 assert 0<=z<3**len(ws)
 x=y=0
 for a,b in ws:
  d=z%3;z//=3
  if d<2:x+=a*(N+1)**d;y+=b*(N+1)**d
 return x,y

@lru_cache(None)
def paths(mat):
 N,E=grouped_edges(mat);B=N+1;W=B*B
 A=defaultdict(list)
 for (x,y),c in E.items():A[x].append((y+W,c));A[y+W].append((x,c))
 ws=[(a,b) for a,b,c in mat for _ in range(c)]
 P=[]
 for a,b,c in comps3(N):
  if not a<=b<=c:continue
  x=a+B*b;start=x;end=x+W
  Q=deque([start]);seen={start:None}
  while Q and end not in seen:
   u=Q.popleft()
   for v,c in A[u]:
    if v not in seen:seen[v]=(u,c);Q.append(v)
  if end not in seen:return None
  p=[];z=end
  while z!=start:
   z,c=seen[z];p.append(c)
  p=p[::-1];v=start
  for code in p:
   l,r=literal_edge(ws,code,N);r+=W
   assert v==l or v==r
   v=r if v==l else l
  assert v==end
  P.append(p)
 return P

def negative_check():
 # Infinite star residue witness checked on the core's 3^4 assignments.
 mat=((1,2,1),(1,3,1),(2,1,1),(3,1,1));N,E=grouped_edges(mat);B=N+1
 for x,y in E:
  p=(x%B%4,x//B%4);q=(y%B%4,y//B%4)
  assert (p==(1,1))==(q in ((2,2),(2,3),(3,2)))
 # Four exact closed sets, represented by triples (all total N).
 data=[
  (((1,4,2),(2,2,3),(4,1,2)),[(3,6,7)],[(6,3,7)]),
  (((1,4,3),(2,2,2),(4,1,3)),[(3,3,13),(9,3,7),(3,9,7)],[(6,6,7)]),
  (((1,1,4),(3,4,1),(4,3,1)),[(2,3,6),(2,5,4)],[(2,4,5),(2,6,3)]),
  (((1,4,4),(2,2,1),(4,1,4)),[(3,6,13),(9,6,7),(3,12,7)],[(6,3,13),(12,3,7),(6,9,7)])]
 for mat,L,R in data:
  N,E=grouped_edges(mat);B=N+1
  assert all(sum(x)==N for x in L+R) and set(L)!=set(R)
  l={a+B*b for a,b,c in L};r={a+B*b for a,b,c in R}
  assert all((x in l)==(y in r) for x,y in E)

def cover(C=5):
 stats=Counter();cert=[];positives=set()
 for S in [(1,4),(1,2,4),(1,3,4),(1,2,3,4)]:
  for z,uc,es in allowed_parts(S):
   stats['partitions']+=1;seeds=[]
   def rec(i,ns,core):
    stats['nodes']+=1;s=stock(core,es,ns);free=tuple(j for j in range(len(es)) if j>=i or ns[j]==C)
    if not feasible_support(s,es,free,S):stats['support']+=1;return
    if any(all(a<=b for a,b in zip(g,s)) for g in seeds):stats['seed']+=1;return
    why=bad(s,es,free)
    if why:stats[why]+=1;return
    if all(s[i-1] for i in S) and visible(s) and not bad(s,es,()):
     mat=canon(s,z);mat=min(mat,tuple(sorted((b,a,c) for a,b,c in mat)));stats['test']+=1
     if paths(mat) is not None:
      seeds.append(s);positives.add(mat);stats['good']+=1;return
    assert i<len(es),(S,z,core,es,ns,s,free)
    for v in range(C+1):rec(i+1,ns[:i]+(v,)+ns[i+1:],core)
   for m in range(2,6):
    for core in combinations_with_replacement(uc,m):
     stats['cores']+=1;rec(0,(0,)*len(es),core)
   cert.append((S,z,seeds))
 stats['distinct_pairs']=len(positives)
 stats['paths']=sum(len(paths(p)) for p in positives)
 stats['path_edges']=sum(len(q) for p in positives for q in paths(p))
 return stats,sorted(positives),cert

if __name__=='__main__':
 import json
 negative_check();stats,pos,cert=cover();print(dict(stats))
 assert (stats['partitions'],stats['cores'],stats['nodes'],stats['good'],stats['distinct_pairs'])==(134,4119,51177,235,143)
 print('PASS: all cylinders covered, all positive paths replayed, all negative witnesses checked')
 if __import__('sys').argv[1:]:
  with open(__import__('sys').argv[1],'w') as f:json.dump(pos,f)
