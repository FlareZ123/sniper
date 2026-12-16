#!/usr/bin/env python3
import argparse,itertools as I
P=argparse.ArgumentParser(); P.add_argument('d',type=int);P.add_argument('typ',type=int);P.add_argument('out');P.add_argument('--chain',action='store_true'); a=P.parse_args(); q=8; Q=range(q); C=[]; V={}
def var(*t):
 if t not in V:V[t]=len(V)+1
 return V[t]
def g(i,h,l,r,x):return var('g',i,h,l,r,x)
if not a.chain:
 pairs=[(0,0,1)]
 pairs+= {0:[(a.d,0,1)],1:[(a.d,0,1),(a.d,0,2)],2:[(a.d,0,2),(a.d,1,2)],3:[(a.d,0,2),(a.d,1,3)],4:[(a.d,0,2)]}[a.typ]
else:
 pairs=[(0,0,1),(1,0,2),(2,*[(0,1),(0,2),(0,3),(1,2),(1,3)][a.typ])]
for i,h,k in pairs:
 D=[x for x in Q if x not in (h,k)]
 for b in D:
  for x in D:
   if x==b:continue
   for side in (0,2):
    z=var('u',i,h,k,side,b,x)
    for t in D:
     if t==x:continue
     l,r=(t,b) if side==0 else (b,t)
     C.append([-z,g(i+side,h,l,r,x),g(i+side,k,l,r,x)])
 for l,b,r in I.product(D,repeat=3):
  if b in (l,r):continue
  C.append([var('u',i,h,k,0,b,l),g(i+1,h,l,r,b),g(i+1,k,l,r,b),var('u',i,h,k,2,b,r)])
views={}
for t,v in V.items():
 if t[0]=='g':views.setdefault(t[:-1],[]).append(v)
for ls in views.values():C.extend([-u,-v] for u,v in I.combinations(ls,2))
with open(a.out,'w') as f:
 f.write(f'p cnf {len(V)} {len(C)}\n');f.writelines(' '.join(map(str,L))+' 0\n' for L in C)
print(pairs,len(V),len(C))
import json
with open(a.out+'.map','w') as f:json.dump([[*t,v] for t,v in V.items() if t[0]=='g'],f)
