#!/usr/bin/env python3
"""Non-normality of ordered-neighbor incidence semigroups; explicit half-integral indicator hole.
The optional census reader classifies the exact C++ half-indicator census and checks short certificates.
"""
from itertools import permutations
from collections import Counter,defaultdict,deque
from bounded_gap30 import all_views,krow,lincomb
from reconstruct30 import views
import argparse

ACTIVE={'-AA','-BA','-BB','AAA','BAB','BA-'}
ZERO={'ABAAB','ABBAA'}
def typ(x):return '-' if x==-1 else 'A' if x<3 else 'B'
def h5(p):return int(''.join(map(typ,p)) not in ZERO)
def w5(v):return int(''.join(map(typ,v)) in ACTIVE)
def extended(n):
 assert n>=5;A={a:int(a<3) for a in range(n)};T=sum(A.values());ell={}
 for a,b in permutations(range(n),2):
  if a<5 and b<5:z=int(not(a<3 and b>=3))
  elif a<5:z=A[a]-T
  elif b>=5:z=-T
  else:z=0
  ell[a,b]=z%2
 params={('A',a):z for a,z in A.items()}|{('L',a,b):z for (a,b),z in ell.items()}
 W={v:sum(a*params[k] for k,a in krow(n,v).items())%2 for v in all_views(n)}
 assert all(W[v]==w5(v) for v in all_views(5))
 for p in permutations(range(5)):
  q=p+tuple(range(5,n));assert sum(W[v] for v in views(q))==2*h5(p)
 if n<=8:
  H=[]
  for p in permutations(range(n)):
   z=sum(W[v] for v in views(p));assert z%2==0;H.append(z//2)
  print('extension',n,'support',sum(W.values()),'histogram range',min(H),max(H),'seats',len(H),flush=True)
 return W

def check_base():
 P=list(permutations(range(5)));V=all_views(5);Z={v for p in P if not h5(p) for v in views(p)}
 for p in P:assert sum(w5(v) for v in views(p))==2*h5(p)
 assert sum(h5(p) for p in P)==96 and sum(map(w5,V))==32
 triangle=[('03241',{(3,2,4),(4,1,-1)}),('32041',{(-1,3,2),(4,1,-1)}),('32401',{(-1,3,2),(3,2,4)})]
 for p,e in triangle:
  q=tuple(map(int,p));assert h5(q)==1 and set(views(q))-Z==e
 print('base: 96 positive seats, 32 half-valued views, literal triangle obstruction',flush=True)

def census(log):
 P=list(permutations(range(5)));V=all_views(5);pi={p:i for i,p in enumerate(P)};vi={v:i for i,v in enumerate(V)};S=[{vi[v] for v in views(p)} for p in P];params=[('L',a,b) for a,b in permutations(range(5),2)]+[('A',a) for a in range(5)];idx={k:i for i,k in enumerate(params)};vm=[sum(1<<idx[k] for k in krow(5,v)) for v in V]
 acts=[[pi[tuple(a[x] for x in (p[::-1] if rev else p))] for p in P] for a in P for rev in range(2)]
 def geth(word):
  w=[(word&m).bit_count()%2 for m in vm];h=[sum(w[v] for v in s) for s in S];assert all(z in (0,2) for z in h);return tuple(z//2 for z in h)
 hs=defaultdict(list);counts=Counter()
 for l in open(log):
  if not l.startswith('gap support'):continue
  _,_,s,_,word=l.split();s=int(s);word=int(word);counts[s]+=1;h=geth(word);assert sum(h)==3*s;hs[h].append(word)
 assert counts=={32:310};assert len(hs)==270;assert sum(map(len,hs.values()))==310
 orb=defaultdict(list)
 for h,ww in hs.items():orb[min(tuple(h[i] for i in a) for a in acts)].append((h,ww))
 assert len(orb)==5
 # Four representatives have an explicit odd triangle after removing all
 # views that appear in a zero seating. The remaining representative has
 # two paths and two 3-term equations forcing a half-valued view.
 triangles={8385331:['03241','32041','32401'],15779978:['02143','02431','10243'],15731916:['01423','04231','04123'],15779976:['01432','04132','04321']}
 hard=15925486;expected={15925486:(30,30),8385331:(20,20),15779978:(120,120),15731916:(40,80),15779976:(60,60)}
 for word,(numh,numw) in expected.items():
  h=geth(word);key=min(tuple(h[i] for i in a) for a in acts);hh=orb[key];assert len(hh)==numh and sum(len(w) for _,w in hh)==numw
  C=set(range(len(V)))-set().union(*(s for s,z in zip(S,h) if not z))
  # No integral view column can be added to a reduced hole.
  assert all(any(v in s and z for s,z in zip(S,h)) for v in range(len(V)))
  def row(s):
   i=pi[tuple(map(int,s))];assert h[i]==1;return {V[v] for v in C&S[i]}
  if word in triangles:
   e=[row(s) for s in triangles[word]];assert all(len(x)==2 for x in e) and len(set().union(*e))==3 and len(set(map(frozenset,e)))==3
  else:
   assert word==hard
   a,b,c=(2,4,3),(-1,0,2),(4,3,-1);t=(0,1,2)
   assert row('02431')=={a,b} and row('02143')=={b,c} and row('01243')=={a,c,t}
   d,e,f,g=(2,4,-1),(-1,0,3),(4,2,-1),(3,0,1)
   assert row('03124')=={d,e} and row('03142')=={e,f} and row('30142')=={f,g} and row('30124')=={d,g,t}
   # d+g=1 via an odd path; hence t=0. a=c via an even path;
   # a+c+t=1 now forces 2a=1.
  print('gap orbit',word,'tables',numh,'parity patterns',numw,'allowed views',len(C),'short proof checked',flush=True)
 print('half-indicator classification: 310 patterns, 270 seating tables, 5 orbits',flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('n',nargs='*',type=int);p.add_argument('--census');a=p.parse_args();check_base()
 for n in a.n:extended(n)
 if a.census:census(a.census)
