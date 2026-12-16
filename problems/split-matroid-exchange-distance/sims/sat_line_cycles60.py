#!/usr/bin/env python3
"""Generate line-closure CNFs for all dihedral classes of subset-feasible
row-simple/doubled cycles, with actual literal swap traces as path clauses.
A satisfying assignment would only obstruct the chosen template family.
"""
from itertools import combinations
from pathlib import Path
import sys,json

def patterns(left,n):
 if not left:
  yield ();return
 a,*rest=left
 yield from patterns(rest,n)
 for b in rest:
  if (b-a)%n not in (1,n-1):
   for p in patterns([x for x in rest if x!=b],n):yield ((a,b),)+p

def canon(p,n):
 return min(tuple(sorted(tuple(sorted(((a*s+t)%n,(b*s+t)%n))) for a,b in p)) for t in range(n) for s in (-1,1))

def root(p,n):
 rows=list(p)+[(i,) for i in range(n) if all(i not in pair for pair in p)];rows.sort();owner={i:r for r,row in enumerate(rows) for i in row};anchors=[];v=n
 for row in rows:
  anchors.append(tuple(range(v,v+3-len(row))));v+=3-len(row)
 X=tuple(frozenset(row+anchors[r]) for r,row in enumerate(rows));Y=tuple(frozenset(tuple((i-1)%n for i in row)+anchors[r]) for r,row in enumerate(rows));known=set(X+Y)
 for r,row in enumerate(rows):
  if len(row)==2:
   for i in row:known.add((X[r]-{i})|{(i-1)%n})
 lines=[]
 for i in range(n):
  r=owner[i];pair=rows[r];l=frozenset(anchors[r])|{(i+1)%n,(i-2)%n}
  if len(pair)==2:
   j=next(j for j in pair if j!=i);l=l|{j,(j-1)%n}
  while True:
   hit=next((x for x in lines if len(l&x)>1),None)
   if hit is None:break
   lines.remove(hit);l=l|hit
  if any(b<=l for b in known):return None
  lines.append(l)
 return rows,owner,anchors,X,Y,known,lines,v

def traces(data,n):
 rows,owner,anchors,X,Y,known,lines,v=data
 for i in range(n):
  r=owner[i];double=len(rows[r])==2
  js=[j for j in rows[r] if j!=i] if double else [j for j in range(n) if owner[j]!=r]
  for j in js:
   for d in ([-1] if double else anchors[r]):
    for head in combinations(range(n-2),(j-i-1)%n):
     z=[set(row) for row in X];test=[];moves=[];ok=True
     def swap(r,p,s,q):
      nonlocal ok
      if r==s or p not in z[r] or q not in z[s]:ok=False;return
      assert p not in z[s] and q not in z[r]
      z[r].remove(p);z[s].remove(q);z[r].add(q);z[s].add(p)
      moves.append((r,p,s,q))
      for b in (frozenset(z[r]),frozenset(z[s])):
       if any(b<=l for l in lines):ok=False
       test.append(b)
     if d>=0:swap(r,d,owner[j],j)
     u,w=i,j;h,t=(i+1)%n,(j+1)%n
     for k in range(n-2):
      if not ok:break
      if k in head:swap(r,u,owner[h],h);u=h;h=(h+1)%n
      else:swap(r,w,owner[t],t);w=t;t=(t+1)%n
     if ok and d>=0:swap(r,u,owner[j],d)
     if ok:
      assert tuple(map(frozenset,z))==Y and len(moves)<=n
      yield frozenset(test),moves

def build(data,n,path):
 rows,owner,anchors,X,Y,known,lines,v=data
 triples=list(combinations(range(v),3)); idx={t:i+1 for i,t in enumerate(triples)}
 def tid(t):return idx[tuple(sorted(t))]
 base=set(map(tid,known));root={tid(t) for L in lines for t in combinations(L,3)};assert not base&root
 C=set();
 def add(c):
  c=set(c)
  if any(l in root or -l in base for l in c):return
  c={l for l in c if -l not in root and l not in base}
  assert c
  C.add(tuple(sorted(c)))
 for Q in combinations(range(v),4):
  vs=[tid(t) for t in combinations(Q,3)]
  for i,j in combinations(range(4),2):
   for k in range(4):
    if k!=i and k!=j:add((-vs[i],-vs[j],vs[k]))
 T={};paths=0
 for tests,moves in traces(data,n):
  paths+=1
  clause=tuple(sorted(set(map(tid,tests))-base));assert clause
  T.setdefault(clause,moves)
 C.update(T)
 clauses=[(x,) for x in sorted(root)]+[(-x,) for x in sorted(base)]+sorted(C)
 with open(str(path)+'.cnf','w') as f:
  f.write(f'p cnf {len(triples)} {len(clauses)}\n')
  for c in clauses:f.write(' '.join(map(str,c))+' 0\n')
 # A witness for every path clause, independent validator need not regenerate templates.
 with open(str(path)+'.paths','w') as f:
  for c,moves in sorted(T.items()):f.write(json.dumps([c,moves],separators=(',',':'))+'\n')
 return len(triples),len(clauses),paths,len(T)

def main():
 n=int(sys.argv[1]);out=Path(sys.argv[2]);out.mkdir(exist_ok=True,parents=True)
 pending=set(patterns(list(range(n)),n)); ps=[]
 for p in sorted(pending):
  if p not in pending:continue
  ps.append(p)
  for sign in (-1,1):
   for shift in range(n):
    pending.discard(tuple(sorted(tuple(sorted(((sign*a+shift)%n,(sign*b+shift)%n))) for a,b in p)))
 assert not pending
 print('classes including row-simple',len(ps),flush=True);roots=[]
 for p in ps:
  d=root(p,n)
  if d is None:continue
  k=len(roots);roots.append(p);s=build(d,n,out/f'r{k:03d}');print(k,p,s,flush=True)
 (out/'patterns.json').write_text(json.dumps({'n':n,'classes':len(ps),'consistent':roots},indent=2)+'\n')
 print('consistent roots',len(roots),flush=True)
if __name__=='__main__':main()
