#!/usr/bin/env python3
import argparse,itertools as I
P=argparse.ArgumentParser();P.add_argument('m',type=int);P.add_argument('starts');P.add_argument('out');P.add_argument('--cuts',type=int,default=2);a=P.parse_args();q=8;Q=range(q);starts=list(map(int,a.starts.split(',')));C=[];V={}
assert a.m>=5 and starts and len(set(starts))==len(starts) and all(0<=i<a.m for i in starts)
def var(*t):
 if t not in V:V[t]=len(V)+1
 return V[t]
def g(i,h,l,r,x):return var('g',i%a.m,h,l,r,x)
def assign(i,h,k):return var('x',i,min(h,k),max(h,k))
def u(i,h,k,s,b,x):return var('u',i,h,k,s,b,x)
for h,k in I.combinations(Q,2):
 zs=[assign(i,h,k) for i in starts];C.append(zs);C.extend([-z,-zz] for z,zz in I.combinations(zs,2))
for i in starts:
 for h,k,l in I.combinations(Q,3):C.append([-assign(i,h,k),-assign(i,h,l),-assign(i,k,l)])
 for h,k in I.combinations(Q,2):
  z=assign(i,h,k);D=[x for x in Q if x not in (h,k)]
  for side in (0,2):
   for b in D:
    U=[]
    for x in D:
     if x==b:continue
     zz=u(i,h,k,side,b,x);U.append(zz)
     C.append([-zz,z])
     for t in D:
      if t==x:continue
      l,r=(t,b) if side==0 else (b,t)
      C.append([-zz,g(i+side,h,l,r,x),g(i+side,k,l,r,x)])
    if a.cuts>=1:C.extend([-v,-w,-y] for v,w,y in I.combinations(U,3))
   if a.cuts>=1:
    for x in D:C.append([-z]+[u(i,h,k,side,b,x) for b in D if b!=x])
  for l,b,r in I.product(D,repeat=3):
   if b in (l,r):continue
   C.append([-z,u(i,h,k,0,b,l),g(i+1,h,l,r,b),g(i+1,k,l,r,b),u(i,h,k,2,b,r)])
  # At least 18 effective universal endpoint memberships over the two ends.
  # For each middle b, both endpoint lists have size <=2; at most 72 middle
  # slots cover (5-|L_b|)(5-|R_b|) demanded words. Thus combined >=18.
  if a.cuts>=2:
   # One-way encoding of at-most 6 deficits in the 24 slots:
   # encode lower bounds on each list size (0,1,2), then sum >=18 using
   # cardinality over the 24 size indicators.
   ss=[]
   for side,b in I.product((0,2),D):
    U=[u(i,h,k,side,b,x) for x in D if x!=b]
    p=var('ge1',i,h,k,side,b);r=var('ge2',i,h,k,side,b);ss.extend([p,r]);C.append([-p]+U);C.append([-r,p])
    for x in U:C.append([-r]+[v for v in U if v!=x])
   # At most 6 negative size indicators (Sinz counter), conditional on z.
   L=[-v for v in ss];n=len(L);kmax=6
   def counter(j,t):return var('ctr',i,h,k,j,t)
   for j,l in enumerate(L):
    C.append([-z,-l,counter(j,1)])
    if j>0:
     for t in range(1,kmax+1):C.append([-z,-counter(j-1,t),counter(j,t)])
     for t in range(2,kmax+1):C.append([-z,-l,-counter(j-1,t-1),counter(j,t)])
     C.append([-z,-l,-counter(j-1,kmax)])
views={}
for t,v in V.items():
 if t[0]=='g':views.setdefault(t[:-1],[]).append(v)
for ls in views.values():C.extend([-u,-v] for u,v in I.combinations(ls,2))
# With exactly three candidate arcs, each must be used by R(3,3)=6.
if len(starts)==3:C.append([assign(starts[1],0,1)])
with open(a.out,'w') as f:
 f.write(f'p cnf {len(V)} {len(C)}\n');f.writelines(' '.join(map(str,L))+' 0\n' for L in C)
print(a.m,starts,len(V),len(C))
import json
with open(a.out+'.map','w') as f:json.dump([[*t,v] for t,v in V.items() if t[0] in ('g','x')],f)
