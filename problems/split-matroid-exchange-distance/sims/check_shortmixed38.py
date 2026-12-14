#!/usr/bin/env python3
# Independent literal set replay for all doubled-slot patterns.
from itertools import combinations
import hashlib,sys
n=int(sys.argv[1])
# Enumerate involutions with fixed points; forbid adjacent two-cycles.
def generate(left):
 if not left:yield ();return
 a,*rest=left
 for p in generate(rest):yield p
 for b in rest:
  if (b-a)%n not in {1,n-1}:
   for p in generate([x for x in rest if x!=b]):yield ((a,b),)+p
def norm(p):
 return min(tuple(sorted(tuple(sorted(((a*s+t)%n,(b*s+t)%n))) for a,b in p)) for t in range(n) for s in (-1,1))
def dependent(lines,b):return any(b<=l for l in lines)
def force(lines,known,b):
 lines=list(lines)
 while True:
  j=next((j for j,l in enumerate(lines) if len(l&b)>=2),None)
  if j is None:break
  b=b|lines.pop(j)
 if any(q<=b for q in known):return None
 return tuple(lines+[b])
def root(p):
 rows=list(p)+[(i,) for i in range(n) if all(i not in pair for pair in p)];rows.sort();owner={i:r for r,row in enumerate(rows) for i in row};anchors=[];v=n
 for row in rows:
  anchors.append(tuple(range(v,v+3-len(row))));v+=3-len(row)
 X=tuple(frozenset(row+anchors[r]) for r,row in enumerate(rows));Y=tuple(frozenset(tuple((i-1)%n for i in row)+anchors[r]) for r,row in enumerate(rows));known=frozenset(X+Y)
 for r,row in enumerate(rows):
  if len(row)==2:
   for i in row:known=known|{(X[r]-{i})|{(i-1)%n}}
 lines=()
 for i in range(n):
  r=owner[i];pair=rows[r];l=set(anchors[r])|{(i+1)%n,(i-2)%n}
  if len(pair)==2:
   j=next(j for j in pair if j!=i);l|={j,(j-1)%n}
  lines=force(lines,known,frozenset(l))
  if lines is None:return None
 return rows,owner,anchors,X,Y,known,lines

def paths(data):
 rows,owner,anchors,X,Y,known,lines=data;out=[]
 for i in range(n):
  r=owner[i];double=len(rows[r])==2
  js=[j for j in range(n) if (j in rows[r] and j!=i) if double] if double else [j for j in range(n) if owner[j]!=r]
  for j in js:
   for d in ([-1] if double else anchors[r]):
    for head in combinations(range(n-2),(j-i-1)%n):
     z=[set(row) for row in X];test=[];ok=True
     def swap(r,p,s,q):
      nonlocal ok
      if r==s or p not in z[r] or q not in z[s]:ok=False;return
      assert p not in z[s] and q not in z[r]
      z[r].remove(p);z[s].remove(q);z[r].add(q);z[s].add(p)
      for b in (frozenset(z[r]),frozenset(z[s])):
       if dependent(lines,b):ok=False;return
       if b not in test:test.append(b)
     if d>=0:swap(r,d,owner[j],j)
     u,v=i,j;h,t=(i+1)%n,(j+1)%n
     for k in range(n-2):
      if not ok:break
      if k in head:swap(r,u,owner[h],h);u=h;h=(h+1)%n
      else:swap(r,v,owner[t],t);v=t;t=(t+1)%n
     if ok and d>=0:swap(r,u,owner[j],d)
     if ok:
      assert tuple(map(frozenset,z))==Y
      out.append(test)
 return out
raw=open('shortmixed%d.cert'%n,'rb').read();records=iter(raw.decode().splitlines());nodes=leaves=maxdepth=0
patterns=sorted({norm(p) for p in generate(list(range(n))) if p});roots=0
for p in patterns:
 data=root(p)
 if data is None:continue
 roots+=1;P=paths(data);assert next(records).split()==['R']+[str(x) for pair in p for x in pair]
 def visit(lines,known,dep=0):
  global nodes,leaves,maxdepth
  nodes+=1;maxdepth=max(maxdepth,dep)
  r=next(records).split();assert len(r)==2 and r[0]=='P';i=int(r[1]);assert 0<=i<len(P);test=P[i];assert all(not dependent(lines,b) for b in test);children=0
  for b in test:
   if b in known:continue
   nl=force(lines,known,b)
   if nl is not None:
    assert next(records).split()==['B',str(sum(1<<j for j in b))];children+=1;visit(nl,known,dep+1)
   known=known|{b}
  if not children:leaves+=1
  assert next(records)=='E'
 visit(data[-1],data[-2])
 print('PASS root',p,'templates',len(P),'cumulative nodes',nodes)
assert next(records,None) is None
print('PASS',n,'patterns',len(patterns),'roots',roots,'nodes',nodes,'leaves',leaves,'depth',maxdepth,'bytes',len(raw),'sha256',hashlib.sha256(raw).hexdigest())
