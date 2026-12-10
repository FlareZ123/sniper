#!/usr/bin/env python3
"""Necessary (full also sufficient) CNFs for shared saturated P5 blocks."""
import sys,json
from itertools import combinations
E=[tuple(map(int,e)) for e in sys.argv[1].split()];D0=range(10)
mode=sys.argv[3] if len(sys.argv)>3 else 'full'
assert mode in ('ends','center','coupled','full')
ends=mode!='center';center=mode!='ends';full=mode=='full'
active=sorted(set(sum((list(e) for e in E),[])));N={h:set() for h in active}
for h,k in E:N[h].add(k);N[k].add(h)
clauses=[];vars={}
def v(*key):
 if key not in vars:vars[key]=len(vars)+1
 return vars[key]
def add(*ls):
 if any(a is True for a in ls):return
 clauses.append([a for a in ls if a is not False])
def exact(ls,k):
 ls=[a for a in ls if a is not False]
 if len(ls)<k: add();return
 for t in combinations(ls,k+1):add(*[-a for a in t])
 for t in combinations(ls,len(ls)-k+1):add(*t)
def outputs(h,obs,restrict):return [a for a in D0 if a!=h and a not in obs and (not restrict or a not in N[h])]
def f(s,h,b,a):return v('F',s,h,b,a) if a in outputs(h,[b],True) else False
def m(h,b,d,a):return v('M',h,b,d,a) if a in outputs(h,[b,d],True) else False
def t(s,h,b,c,a):return v('T',s,h,b,c,a) if a in outputs(h,[b,c],False) else False
def neg(a):return -a if a is not False else True
for h in active:
 if ends:
  for s in range(2 if center else 1):
   for b in D0:
    if h==b:continue
    exact([f(s,h,b,a) for a in outputs(h,[b],True)],1)
    if full:
     for c in D0:
      if c==h:continue
      exact([t(s,h,b,c,a) for a in outputs(h,[b,c],False)],1)
 if center:
  for b in D0:
   if b==h:continue
   for d in D0:
    if d==h:continue
    exact([m(h,b,d,a) for a in outputs(h,[b,d],True)],1)
for i,(h,k) in enumerate(E):
 D=[a for a in D0 if a not in (h,k)]
 def p(s,c,b):return v('P',i,s,c,b) if c!=b else False
 for s in range(2 if center else 1):
  for a in D:
   if ends:
    exact([f(s,z,b,a) for z in (h,k) for b in D if b!=a],2)
    for b in D:
     if b!=a:add(neg(f(s,h,b,a)),neg(f(s,k,b,a)))
   if center:
    exact([p(s,a,b) for b in D if b!=a],4)
    exact([p(s,c,a) for c in D if c!=a],4)
  if center:
   for c,d in combinations(D,2):
    for B in combinations([b for b in D if b not in (c,d)],3):
     add(*[p(s,z,b) for z in (c,d) for b in B])
  if ends and center:
   for c in D:
    if full:
     for b in D:
      if b==c:continue
      for a in D:
       if a!=b:add(p(s,c,b),f(s,h,b,a),f(s,k,b,a),t(s,h,a,c,b),t(s,k,a,c,b))
    for B in combinations([b for b in D if b!=c],3):
     for a in D:
      if a not in B:add(*[p(s,c,b) for b in B],*[f(s,z,b,a) for z in (h,k) for b in B])
 if center:
  for a in D:
   for b in D:
    if a==b:continue
    for d in D:
     if a==d:continue
     x,y=m(h,b,d,a),m(k,b,d,a);l,r=p(0,a,b),p(1,a,d)
     add(neg(x),neg(y));add(neg(x),l);add(neg(x),r);add(neg(y),l);add(neg(y),r);add(-l,-r,x,y)
path=sys.argv[2];open(path+'.keys','w').write(json.dumps([[list(k),v] for k,v in vars.items()]))
with open(path+'.cnf','w') as out:
 print('p cnf',len(vars),len(clauses),file=out)
 for ls in clauses:print(*ls,0,file=out)
print(len(vars),len(clauses))
