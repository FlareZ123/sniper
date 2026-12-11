#!/usr/bin/env python3
"""Necessary P5 constraints: one of two projections lies in 13 low-rank orbits.

The 13 templates are derived exhaustively by low_rank110.cpp using the
order-eight Lehman catalogue.  Add exact product/cover counts and rectangle
gluing across shared hub worlds, then encode a simultaneous permutation
of the selected rank template via a two-stage relabelling.
"""
import sys,json,runpy,pathlib
from itertools import combinations
base=runpy.run_path(str(pathlib.Path(__file__).with_name('p5_block_modes110.py')))
E=base['E'];N=base['N'];mode=base['mode'];v=base['v'];add=base['add'];f=base['f'];vars=base['vars'];clauses=base['clauses'];path=base['path'];center=base['center'];ends=base['ends']
assert mode in ('center','coupled','full')
TEMPLATES=[
(30,45,89,166,225,210,166,89),
(30,45,90,165,225,210,150,105),
(30,45,90,165,225,210,165,90),
(30,45,90,210,225,210,165,45),
(30,45,90,225,225,210,150,45),
(30,45,209,226,225,210,30,45),
(30,45,209,226,226,209,30,45),
(30,45,210,225,78,210,177,45),
(30,45,210,225,99,210,156,45),
(30,45,210,225,106,210,149,45),
(30,45,210,225,204,210,45,51),
(30,45,210,225,225,210,30,45),
(30,45,210,225,226,209,29,46),
]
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
 side=v('lowside',i)
 ts=[v('template',i,t) for t in range(len(TEMPLATES))];exact(ts,1)
 q={(a,b):v('permutation',i,a,b) for a in D for b in range(8)}
 for a in D:exact([q[a,b] for b in range(8)],1)
 for b in range(8):exact([q[a,b] for a in D],1)
 T={(a,b):OR(('template_entry',i,a,b),[ts[t] for t,M in enumerate(TEMPLATES) if M[a]>>b&1]) for a in range(8) for b in range(8)}
 W={(a,b):v('row_relabel',i,a,b) for a in D for b in range(8)}
 for a in D:
  for b in range(8):
   for c in range(8):equiv(W[a,b],T[c,b],q[a,c])
 # side true => left P, side false => right P.
 for a in D:
  for b in D:
   for c in range(8):
    z=q[b,c]
    for s,sel in ((0,side),(1,-side)):
     p=P(i,s,a,b);w=W[a,c]
     add(neg(sel),-z,neg(p),w);add(neg(sel),-z,p,neg(w))
 # Exact sum of products per view, and each B U is J plus a permutation.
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
# For a target c at distance two from h, a common-neighbor edge supplies
# its rectangle entirely from h.  Its restriction to the common domain
# is contained in the rectangle for every other incident edge of h.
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
print('rank strengthened',len(vars),len(clauses))
