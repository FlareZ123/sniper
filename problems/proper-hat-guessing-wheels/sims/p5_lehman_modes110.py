#!/usr/bin/env python3
"""Necessary shared P5 constraints strengthened by order-eight cubic Lehman structure.

Usage: python p5_lehman_modes110.py '01 12 ...' /tmp/out ends|coupled|full
Base generator is p5_block_modes110.py; extra variables are definitional.
"""
import sys,json,runpy,pathlib
from itertools import combinations,permutations
base=runpy.run_path(str(pathlib.Path(__file__).with_name('p5_block_modes110.py')))
E=base['E'];mode=base['mode'];v=base['v'];add=base['add'];f=base['f'];vars=base['vars'];clauses=base['clauses'];path=base['path'];center=base['center'];ends=base['ends']
assert mode in ('ends','coupled','full')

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

def lehman_overlap(A,D,key,typ):
 # A is a 3-regular 8x8 matrix. Row and column 2-overlap graphs
 # are either C8 (type I) or 2P4 (type II), by lehman8_110.cpp.
 O={}
 for a,b in combinations(D,2):
  z=[AND((*key,'AND',a,b,c),[A[a,c],A[b,c]]) for c in D]
  atmost(z,2)
  p=v(*key,'overlap',a,b);O[a,b]=O[b,a]=p
  atmost(z,1,neg(p));atleast(z,2,p)
 for a in D:
  z=[O[a,b] for b in D if a!=b];atleast(z,1);atmost(z,2)
  exact(z,2,typ)
 # Both templates have equal row and column overlap counts, 8 or 6.
 # At most 2 at every vertex makes type I's total 8 automatic.
 # For type II, exactly four degree-one vertices. Reify degree 2.
 twos=[]
 for a in D:
  z=[O[a,b] for b in D if a!=b];p=v(*key,'deg2',a);twos.append(p)
  atmost(z,1,neg(p));atleast(z,2,p)
 exact(twos,4,neg(typ))
 # Both graphs have no cycles of length <8.
 for k in (3,4,5,6,7):
  for S in combinations(D,k):
   for perm in permutations(S[1:]):
    if perm[0]>perm[-1]:continue
    cyc=(S[0],)+perm
    add(*[neg(O[cyc[j],cyc[(j+1)%k]]) for j in range(k)])

for i,(h,k) in enumerate(E):
 D=[a for a in range(10) if a not in (h,k)]
 for s in range(2 if center else 1):
  U={(b,a): True if b==a else OR(('U',i,s,b,a),[f(s,h,b,a),f(s,k,b,a)]) for b in D for a in D}
  typ=v('typeI',i,s)
  lehman_overlap(U,D,('Urow',i,s),typ)
  lehman_overlap({(a,b):x for (b,a),x in U.items()},D,('Ucol',i,s),typ)
  # The covering-triple incidence B, even when the centre is not modelled,
  # can be indexed by the unique repeated target. Then BU=J+I.
  # In centre modes use existing B=J-I-P and a permutation of repeated targets.
  if not center:
   for a in D:
    B={b:v('B',i,s,a,b) for b in D};exact(list(B.values()),3)
    for c in D:
     z=[AND(('BU',i,s,a,c,b),[B[b],U[b,c]]) for b in D]
     exact(z,2 if a==c else 1)
   for b in D:exact([v('B',i,s,a,b) for a in D],3)
  else:
   B={(c,b):False if c==b else -v('P',i,s,c,b) for c in D for b in D}
   for c in D:
    reps=[]
    for a in D:
     z=[AND(('BU',i,s,c,a,b),[B[c,b],U[b,a]]) for b in D]
     atleast(z,1);atmost(z,2)
     p=v('repeat',i,s,c,a);reps.append(p);atleast(z,2,p);atmost(z,1,neg(p))
    exact(reps,1)
   for a in D:exact([v('repeat',i,s,c,a) for c in D],1)
   # B and B^T are themselves in the catalogue.  Add the same constraints.
   typB=v('BtypeI',i,s)
   lehman_overlap(B,D,('Brow',i,s),typB)
   lehman_overlap({(b,c):x for (c,b),x in B.items()},D,('Bcol',i,s),typB)
 if center:
  # Explicit orthogonality L^T R = 2J, a consequence of exact centre lists.
  for b in D:
   for d in D:
    z=[AND(('LR',i,b,d,c),[False if c==b else v('P',i,0,c,b),False if c==d else v('P',i,1,c,d)]) for c in D]
    exact(z,2)
open(path+'.keys','w').write(json.dumps([[list(k),x] for k,x in vars.items()]))
with open(path+'.cnf','w') as out:
 print('p cnf',len(vars),len(clauses),file=out)
 for ls in clauses:print(*ls,0,file=out)
print('strengthened',len(vars),len(clauses))
