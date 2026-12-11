#!/usr/bin/env python3
"""Necessary full P5 CNF with an exact low-rank constraint from sign geometry.

For a balanced sign matrix of rank <=3, at least one of rows/columns has
matched opposite vectors and <=3 antipodal classes. Conversely that
condition implies rank <=3. At order 8 it means a complement perfect
matching and at least one duplicated vector. No catalogue is used.
"""
import json,runpy,pathlib
from itertools import combinations
base=runpy.run_path(str(pathlib.Path(__file__).with_name('p5_block_modes110.py')))
E=base['E'];N=base['N'];mode=base['mode'];v=base['v'];add=base['add'];f=base['f'];t=base['t'];vars=base['vars'];clauses=base['clauses'];path=base['path'];center=base['center'];ends=base['ends'];assert mode in ('center','coupled','full')
def neg(x):
 if x is True:return False
 if x is False:return True
 return -x

def OR(key,xs):
 xs=list(xs)
 if any(x is True for x in xs):return True
 xs=[x for x in xs if x is not False]
 if not xs:return False
 if len(xs)==1:return xs[0]
 z=v(*key);add(-z,*xs)
 for x in xs:add(z,neg(x))
 return z

def AND(key,xs):return neg(OR(key,[neg(x) for x in xs]))
def atmost(xs,k,guard=True):
 for q in combinations(xs,k+1):add(neg(guard),*[neg(x) for x in q])
def atleast(xs,k,guard=True):
 if k<=0:return
 if k>len(xs):add(neg(guard));return
 for q in combinations(xs,len(xs)-k+1):add(neg(guard),*q)
def exact(xs,k,guard=True):atmost(xs,k,guard);atleast(xs,k,guard)
def equiv(a,b,guard=True):add(neg(guard),neg(a),b);add(neg(guard),a,neg(b))
def P(e,s,c,b):return False if c==b else v('P',e,s,c,b)
edgeid={frozenset(e):i for i,e in enumerate(E)}
for i,(h,k) in enumerate(E):
 D=[a for a in range(10) if a not in (h,k)]
 opts=[v('rank_orientation',i,s,tr) for s in range(2) for tr in range(2)]
 exact(opts,1)
 for s in range(2):
  for tr in range(2):
   sel=v('rank_orientation',i,s,tr)
   def A(a,b):return P(i,s,b,a) if tr else P(i,s,a,b)
   match={};dups=[]
   for a,b in combinations(D,2):
    z=v('complement_pair',i,s,tr,a,b);match[a,b]=match[b,a]=z;add(-z,sel)
    y=v('duplicate_pair',i,s,tr,a,b);dups.append(y);add(-y,sel)
    for c in D:
     equiv(A(a,c),neg(A(b,c)),z)
     equiv(A(a,c),A(b,c),y)
   for a in D:exact([match[a,b] for b in D if a!=b],1,sel)
   # Existence of a duplicate among eight vectors paired by complements.
   add(-sel,*dups)
 for b in D:
  for d in D:
   z=[AND(('LR',i,b,d,c),[P(i,0,c,b),P(i,1,c,d)]) for c in D]
   exact(z,2)
 if ends:
  for s in range(2):
   U={(b,a): True if b==a else OR(('U',i,s,b,a),[f(s,h,b,a),f(s,k,b,a)]) for b in D for a in D}
   for c in D:
    reps=[]
    for a in D:
     z=[AND(('BU',i,s,c,a,b),[False if b==c else -P(i,s,c,b),U[b,a]]) for b in D]
     atleast(z,1);atmost(z,2)
     p=v('repeat',i,s,c,a);reps.append(p);atleast(z,2,p);atmost(z,1,neg(p))
    exact(reps,1)
   for a in D:exact([v('repeat',i,s,c,a) for c in D],1)
   if mode=='full':
    for a in D:
     for c in D:
      repeat=v('repeat',i,s,c,a)
      Q={b:AND(('required',i,s,a,c,b),[neg(P(i,s,c,b)),neg(f(s,h,b,a)),neg(f(s,k,b,a))]) if b not in (a,c) else False for b in D}
      exact(list(Q.values()),2,-repeat);exact(list(Q.values()),1,repeat)
      for b in D:add(neg(Q[b]),t(s,h,a,c,b),t(s,k,a,c,b))
      for z in (h,k):
       for b in range(10):
        if b not in (z,a,c):add(repeat,neg(t(s,z,a,c,b)),Q.get(b,False))
# Rectangle gluing and exact endpoint occurrence equality across common neighbours.
for h in N:
 for c in range(10):
  if c==h or c in N[h]:continue
  common=N[h]&N.get(c,set())
  for k in sorted(common):
   i=edgeid[frozenset((h,k))]
   for l in sorted(N[h]-{k}):
    j=edgeid[frozenset((h,l))]
    for s in range(2):
     for b in range(10):
      if b not in (h,k,l,c):add(-P(i,s,c,b),P(j,s,c,b))
    if l in common and ends:
     for s in range(2):equiv(f(s,h,k,c),f(s,h,l,c))
open(path+'.keys','w').write(json.dumps([[list(k),x] for k,x in vars.items()]))
with open(path+'.cnf','w') as out:
 print('p cnf',len(vars),len(clauses),file=out)
 for ls in clauses:print(*ls,0,file=out)
print('complement rank',len(vars),len(clauses))
