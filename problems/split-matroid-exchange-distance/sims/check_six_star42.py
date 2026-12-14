#!/usr/bin/env python3
"""Independent set replay of the simple disjoint six-cycle certificate."""
from itertools import combinations
from pathlib import Path
from sys import argv

N=6
F=frozenset
X=tuple(F((i,6+2*i,7+2*i)) for i in range(N))
Y=tuple(F(((i-1)%N,6+2*i,7+2*i)) for i in range(N))
L=tuple(F([c,c+3]+[6+2*j+b for j in range(N) for b in range(2) if (j+1)%3==c]) for c in range(3))
B=F(X+Y)

def valid(ls,row):
 return len(row)==3 and not any(row<=l for l in ls)

def force(ls,bs,row):
 ls=list(ls);u=set(row)
 while True:
  hit=[l for l in ls if len(l&u)>=2]
  if not hit:break
  for l in hit:u.update(l);ls.remove(l)
 if any(b<=u for b in bs):return None
 return tuple(ls+[F(u)])

def templates():
 for pivot in range(N):
  for donor in range(N):
   if donor==pivot:continue
   head=[];tail=[];j=(pivot+1)%N
   while j!=donor:head.append(j);j=(j+1)%N
   j=(donor+1)%N
   while j!=pivot:tail.append(j);j=(j+1)%N
   for d in (6+2*pivot,7+2*pivot):
    for pos in combinations(range(N-2),len(head)):
     h=iter(head);t=iter(tail);a=pivot;b=donor
     path=[(pivot,d,donor,donor)]
     for m in range(N-2):
      if m in pos:j=next(h);path.append((pivot,a,j,j));a=j
      else:j=next(t);path.append((pivot,b,j,j));b=j
     path.append((pivot,a,donor,d))
     rows=[set(r) for r in X];test=[]
     for i,a,j,b in path:
      assert i!=j and a in rows[i] and b in rows[j] and a not in rows[j] and b not in rows[i]
      rows[i].remove(a);rows[i].add(b);rows[j].remove(b);rows[j].add(a)
      for r in (F(rows[i]),F(rows[j])):
       assert len(r)==3
       if r not in test:test.append(r)
     assert tuple(map(F,rows))==Y and len(path)==6
     if all(valid(L,r) for r in test):yield tuple(test)

P=list(templates());assert len(P)==48
record=iter(Path(argv[1] if len(argv)>1 else 'six_star42.cert').read_text().splitlines())
counts=[0,0,0,0]

def replay(ls,bs,depth=0):
 counts[0]+=1;counts[3]=max(counts[3],depth)
 p=next(record).split();assert len(p)==2 and p[0]=='P'
 idx=int(p[1]);assert 0<=idx<len(P)
 tests=P[idx];assert all(valid(ls,r) for r in tests)
 branches=0
 for row in tests:
  if row in bs:continue
  child=force(ls,bs,row)
  if child is not None:
   assert next(record)==f'B {sum(1<<j for j in row)}'
   counts[1]+=1;branches+=1
   replay(child,bs,depth+1)
  bs=bs|{row}
 if not branches:counts[2]+=1
 assert next(record)=='E'

replay(L,B);assert next(record,None) is None
assert counts==[354,353,116,12],counts
print('PASS templates',len(P),'nodes',counts[0],'branches',counts[1],'leaves',counts[2],'depth',counts[3])
