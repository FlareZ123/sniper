#!/usr/bin/env python3
from itertools import combinations, permutations,product
from pathlib import Path
import sys,json
sym=int(sys.argv[1]) if len(sys.argv)>1 else 0;maxsize=int(sys.argv[2]) if len(sys.argv)>2 else 10
Q=range(9);H=range(5);E=[(i,(i+1)%5) for i in H];D=[tuple(x for x in Q if x not in e) for e in E]
N=0;C=[];V={};units=set()
def var(*k):
 global N
 if k in V:return V[k]
 N+=1;V[k]=N;return N
def cl(*row):
 row=tuple(dict.fromkeys(row));assert 0 not in row
 if any(-v in row for v in row) or any(v in units for v in row):return
 row=tuple(v for v in row if -v not in units);C.append(row)
 if len(row)==1:units.add(row[0])
def exact(L,k):
 for X in combinations(L,k+1):cl(*[-x for x in X])
 for X in combinations(L,len(L)-k+1):cl(*X)
S=range(1 if sym else 2)
for s in S:
 for h in H:
  nei=((h-1)%5,(h+1)%5);allowed=[x for x in Q if x not in (h,*nei)]
  for b in Q:
   if h==b:continue
   opts=[x for x in allowed if x!=b]
   if b in nei:opts=[(h+3)%5 if b==(h+1)%5 else (h+2)%5]
   exact([var('F',s,h,b,x) for x in opts],1)
  for x in allowed:exact([v for k,v in V.items() if k[:3]==('F',s,h) and k[-1]==x],1 if x>=5 else 2)
 for e,(h,k) in enumerate(E):
  for b in D[e]:
   for x in D[e]:
    a=V.get(('F',s,h,b,x));z=V.get(('F',s,k,b,x));
    if a and z:cl(-a,-z)
allowed=(2,3,5,6,7,8);ps=[{**{x:x for x in range(5)},**dict(zip(range(5,9),p))} for p in permutations(range(5,9))];ncan=0
for v in permutations(allowed):
 if any(x==y for x,y in zip(allowed,v)):continue
 g=dict(zip(allowed,v))
 if any(tuple({p[x]:p[y] for x,y in g.items()}[x] for x in allowed)<v for p in ps):cl(*[-var('F',0,0,b,x) for b,x in g.items()])
 else:ncan+=1
print('canonical derangements',ncan,flush=True)
for e,d in enumerate(D):
 for b,c in product(d,d):
  if b!=c:var('B',e,b,c)
 if sym:
  for b,c in combinations(d,2):cl(var('B',e,b,c),var('B',e,c,b));cl(-var('B',e,b,c),-var('B',e,c,b))
 for b in d:
  exact([var('B',e,b,c) for c in d if c!=b],3)
  if not sym:exact([var('B',e,c,b) for c in d if c!=b],3)
print('base',N,len(C),flush=True)
for line in Path('c5-patterns.txt').read_text().splitlines():
 a,c,n,*p=map(int,line.split());
 if n>maxsize:continue
 P=list(zip(p[::2],p[1::2]));assert len(P)==n
 for s in S:
  row=[]
  for e,b in P:
   h,k=E[e];row.append(-var('B',e,b,c) if s==0 else var('B',e,c,b));row.extend(v for u in (h,k) if (v:=V.get(('F',s,u,b,a))))
  cl(*row)
C=list(dict.fromkeys(tuple(sorted(row)) for row in C if len(row)==1 or not any(v in units for v in row)));print('CNF',N,len(C),'units',len(units),flush=True)
path=f'p4-c5-elim-{sym}-{maxsize}.cnf'
with open(path,'w') as f:
 print('p cnf',N,len(C),file=f)
 for row in C:print(*row,0,file=f)
Path(path+'.vars').write_text(json.dumps([[list(k),v] for k,v in V.items()],separators=(',',':')))
