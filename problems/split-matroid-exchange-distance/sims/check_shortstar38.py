#!/usr/bin/env python3
# Independent literal-set verifier. Does not import the constructor.
from itertools import combinations
import hashlib,sys
n=int(sys.argv[1]) if len(sys.argv)>1 else 7
source=tuple(frozenset((i,n+2*i,n+2*i+1)) for i in range(n))
target=tuple(frozenset(((i-1)%n,n+2*i,n+2*i+1)) for i in range(n))
known=frozenset(source+target)
def dependent(ls,b):return any(b<=line for line in ls)
def force(ls,bs,b):
 ls=list(ls)
 while True:
  hit=next((line for line in ls if len(line&b)>1),None)
  if hit is None:break
  ls.remove(hit);b=b|hit
 if any(base<=b for base in bs):return None
 return tuple(ls+[b])
root=()
for i in range(n):
 root=force(root,known,frozenset(((i+1)%n,(i-2)%n,n+2*i,n+2*i+1)))
 assert root is not None
paths=[]
for i in range(n):
 for j in range(n):
  if i==j:continue
  a=(j-i-1)%n
  for d in (n+2*i,n+2*i+1):
   for head in combinations(range(n-2),a):
    z=[set(row) for row in source];tests=[]
    def swap(r,p,s,q):
     assert r!=s and p in z[r] and q in z[s] and p not in z[s] and q not in z[r]
     z[r].remove(p);z[s].remove(q);z[r].add(q);z[s].add(p)
     tests.extend((frozenset(z[r]),frozenset(z[s])))
    swap(i,d,j,j)
    u,v=i,j;h,t=(i+1)%n,(j+1)%n
    for k in range(n-2):
     if k in head:swap(i,u,h,h);u=h;h=(h+1)%n
     else:swap(i,v,t,t);v=t;t=(t+1)%n
    swap(i,u,j,d)
    assert tuple(map(frozenset,z))==target
    tests=tuple(dict.fromkeys(tests))
    if not any(dependent(root,b) for b in tests):paths.append(tests)
raw=open('shortstar%d.cert'%n,'rb').read();records=iter(raw.decode().splitlines());nodes=leaves=maxdepth=0
def visit(ls,bs,depth=0):
 global nodes,leaves,maxdepth
 nodes+=1;maxdepth=max(maxdepth,depth)
 p=next(records).split();assert len(p)==2 and p[0]=='P';i=int(p[1]);assert 0<=i<len(paths)
 tests=paths[i];assert not any(dependent(ls,b) for b in tests)
 children=0
 for b in tests:
  if b in bs:continue
  nl=force(ls,bs,b)
  if nl is not None:
   assert next(records).split()==['B',str(sum(1<<p for p in b))]
   children+=1;visit(nl,bs,depth+1)
  bs=bs|{b}
 if not children:leaves+=1
 assert next(records)=='E'
visit(root,known);assert next(records,None) is None
print('PASS',n,'templates',len(paths),'nodes',nodes,'leaves',leaves,'depth',maxdepth,'bytes',len(raw),'sha256',hashlib.sha256(raw).hexdigest())
