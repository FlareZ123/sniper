#!/usr/bin/env python3
# Independent literal finite-subset checks of the compressed enumerators.
import itertools as it
import subprocess, random, sys
from collections import Counter
from math import comb
exe=sys.argv[1] if len(sys.argv)>1 else './witness98'
rng=random.Random(98)
for r in range(1,5):
 n=3*r+1;Q=min(n,6);T=1<<Q
 sets=[sum(1<<j for j in c) for c in it.combinations(range(n),r)]
 paths={m:tuple((m&((1<<t)-1)).bit_count() for t in range(n+1)) for m in sets}
 for trial in range(4):
  u=[min(r+1,t//3+1+rng.randrange(3)) for t in range(n+1)]
  def h(s):return bool(s is not None and all(2*a+b>t for t,(a,b) in enumerate(zip(u,s))) and any(b>=a for a,b in zip(u,s)))
  def f(s):return tuple(min(r,(t-v)//2) for t,v in enumerate(s)) if s is not None else None
  def g(s):
   if s is None:return None
   v=[t-2*k for t,k in enumerate(s)]
   if min(v)<0:return None
   return tuple(min(r,min(v[t:])) for t in range(n+1))
  def a(s):return s is not None and any(3*v>t for t,v in enumerate(s))
  def typ(s):return sum((s[t+1]-s[t])<<t for t in range(Q))+T*(h(s)+2*(not h(f(s)))+4*(not h(g(s))))
  def pair(s,c):return all(2*v+w<=t for t,(v,w) in enumerate(zip(s,c)))
  good=[m for m in sets if a(paths[m])];goodset=set(good)
  types={m:typ(paths[m]) for m in good};hist=Counter(types.values());edges=set();tri=set()
  for m in good:
   s=paths[m]
   for z in [f(s),g(s)]:
    if a(z):
     assert z in paths.values()
     edges.add(tuple(sorted((types[m],typ(z)))))
   fs,gs=f(s),g(s)
   for c in sets:
    p=paths[c]
    assert pair(p,s)==all(v<=w for v,w in zip(p,fs))
    assert pair(s,p)==(gs is not None and all(v<=w for v,w in zip(p,gs)))
  full=(1<<n)-1
  for i,m in enumerate(good):
   for b in good[i:]:
    if m&b:continue
    rest=full^m^b;z=rest
    while z:
     c=rest^(z&-z);z&=z-1
     if c in goodset:tri.add(tuple(sorted((types[m]%(2*T),types[b]%(2*T),types[c]%(2*T)))))
  out=subprocess.check_output([exe,'data'],input=(f'{r} {Q}\n'+' '.join(map(str,u))+'\n').encode()).decode().splitlines();base=tuple(map(int,out[0].split()[1:]));assert base==(comb(n,r),len(good))
  hh={};ee=set();tt=set()
  for line in out[1:]:
   k,*z=line.split();z=tuple(map(int,z))
   if k=='w':hh[z[0]]=z[1]
   elif k=='e':ee.add(z)
   else:tt.add(z)
  assert hist==hh and edges==ee and tri==tt,(r,trial,len(tri),len(tt))
  print('PASS',r,trial,len(hist),len(edges),len(tri),flush=True)
