#!/usr/bin/env python3
"""Exact anchored endpoint-size-two decoding CNF; use roots.py for incidence/cubes."""
from endpoint_roots30 import *
import argparse
class CNF:
 def __init__(self):self.n=0;self.cl=[]
 def var(self):self.n+=1;return self.n
 def vars(self,n):return [self.var() for _ in range(n)]
 def add(self,*a):
  a=tuple(a)
  if True in [x is True for x in a]:return
  a=tuple(x for x in a if x is not False)
  if any(-x in a for x in a):return
  self.cl.append(a)
 def one(self,x):
  self.add(*x)
  for a,b in combinations(x,2):self.add(-a,-b)
 def eq(self,a,b):self.add(-a,b);self.add(a,-b)
 def threshold(self,x):
  n=len(x);y=self.vars(n)
  for k in range(1,n+1):
   for s in combinations(x,k):self.add(*(-v for v in s),y[k-1])
   for s in combinations(x,n-k+1):self.add(*s,-y[k-1])
  return y
 def merge(self,a,b):
  c=self.vars(len(a)+len(b));m,n=len(a),len(b)
  for i in range(m+1):
   for j in range(n+1):
    if i+j:self.add(*([-a[i-1]] if i else []),*([-b[j-1]] if j else []),c[i+j-1])
    if i+j<m+n:self.add(*([a[i]] if i<m else []),*([b[j]] if j<n else []),-c[i+j])
  return c
 def total(self,x):
  if len(x)==1:return x[0]
  i=len(x)//2;return self.merge(self.total(x[:i]),self.total(x[i:]))
 def dump(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n');f.writelines(' '.join(map(str,c))+' 0\n' if c else '0\n' for c in self.cl)

def gettrades():
 keys=[(e,A,tuple(i for i in range(5) if i not in (e,*A))) for e in range(5) for A in combinations([i for i in range(5) if i!=e],2)];ids={k:i for i,k in enumerate(keys)};tr=[[[],[]] for k in keys]
 for s,(a,b,c,d,e) in enumerate(P):
  u=ids[a,tuple(sorted((b,c))),tuple(sorted((d,e)))];v=ids[e,tuple(sorted((a,b))),tuple(sorted((c,d)))];par=sum(P[s][i]>P[s][j] for i in range(5) for j in range(i+1,5))%2
  if par:u,v=v,u
  tr[u][0].append(s);tr[v][1].append(s)
 for B in combinations(range(5),2):
  z=[[],[]]
  for s,p in enumerate(P):
   if set((p[1],p[3]))!=set(B):continue
   par=sum(p[i]>p[j] for i in range(5) for j in range(i+1,5))%2;z[par].append(s)
  tr.append(z)
 for a,b in tr:assert sorted(v for s in a for v in S[s])==sorted(v for s in b for v in S[s])
 return tr

def gen(rep,cube,path,flow=0,base=None,exact=True):
 a,b=[i for i in range(60) if masks[rep]>>i&1];qq=[Q[a],Q[b]];vv,cc,raw=cubes(a,b);w=cc[cube];fixed=dict(zip(vv,w));F=CNF();X=[F.vars(3) for _ in V];Y=[F.vars(21) for _ in P];E=[F.vars(6) for _ in P];H=[]
 for x in X:F.one(x)
 for v,c in fixed.items():F.add(X[v][c])
 for s,vs in enumerate(S):
  hs=[F.threshold([X[v][c] for v in vs]) for c in range(2)];H.append(hs)
  F.one(Y[s]);F.one(E[s]);
  for j,t in enumerate(D5):
   y=Y[s][j]
   for c in range(2):
    if t[c]:F.add(-y,hs[c][t[c]-1])
    if t[c]<5:F.add(-y,-hs[c][t[c]])
   for c in range(3):
    if not t[c]:
     for v in vs:F.add(-y,-X[v][c])
  for c,d in product(range(3),repeat=2):
   e=D2.index(tuple(int(c==i)+int(d==i) for i in range(3)));F.add(-X[vs[0]][c],-X[vs[4]][d],E[s][e])
  for j,t in enumerate(D2):
   for c in range(3):
    if t[c]==0:F.add(-E[s][j],-X[vs[0]][c]);F.add(-E[s][j],-X[vs[4]][c])
    if t[c]==2:F.add(-E[s][j],X[vs[0]][c]);F.add(-E[s][j],X[vs[4]][c])
 conf={tuple(sorted((a,b))) for ss in VS for a,b in combinations(ss,2)};assert len(conf)==1260
 for a,b in sorted(conf):
  for t in range(21):F.add(-Y[a][t],-Y[b][t])
 for v in Q:
  ss=VS[v]
  for t in range(6):
   if v in qq:
    for s in ss[1:]:F.eq(E[ss[0]][t],E[s][t])
   elif exact:F.add(*(-E[s][t] for s in ss))
 # Anchor base T = selected center color + common endpoint pair histogram.
 # Fixing a residual word gives each of six full histograms as T+known D2 term.
 A=[F.vars(10),F.vars(10)];ymaps=[]
 for i,v in enumerate(qq):
  F.one(A[i]);rmap={}
  for s,pair in zip(VS[v],pairs(v)):
   r=tuple(sum(fixed[u]==c for u in pair) for c in range(3));rmap[s]=[]
   for j,t in enumerate(D3):
    h=h5[tuple(x+y for x,y in zip(t,r))];F.add(-A[i][j],Y[s][h]);F.add(-Y[s][h],A[i][j]);rmap[s].append(h)
  ymaps.append(rmap)
 if base:
  for i,j in enumerate(base):F.add(A[i][j])
 # Strong direct offset compatibility and optional flow equalities.
 for l,r in product(range(10),repeat=2):
  if any(tuple(sorted((s,t))) in conf and hh[l]==kk[r] for s,hh in ymaps[0].items() for t,kk in ymaps[1].items()):F.add(-A[0][l],-A[1][r])
 if flow:
  for a,b in gettrades()[:30 if flow==1 else 40]:
   for c in range(2):
    x=F.total([H[s][c] for s in a]);y=F.total([H[s][c] for s in b]);assert len(x)==len(y)
    for u,v in zip(x,y):F.eq(u,v)
 F.dump(path);print(rep,cube,base,'flow',flow,'variables',F.n,'clauses',len(F.cl),'word',''.join(map(str,w)))
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('rep',type=int);p.add_argument('cube',type=int);p.add_argument('out');p.add_argument('--flow',type=int,default=0);p.add_argument('--base',nargs=2,type=int);p.add_argument('--atleast',action='store_true');a=p.parse_args();gen(a.rep,a.cube,a.out,a.flow,a.base,not a.atleast)
