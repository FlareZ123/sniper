#!/usr/bin/env python3
"""Exact profile-conditioned full five-sage histogram CNF."""
import itertools as it, collections, json, argparse, pathlib
T=[(a,b,5-a-b) for a in range(6) for b in range(6-a)]
P=list(it.permutations(range(5)))
# ordered triples (left, own, right), sentinel -1 for absence
views=[tuple(((-1,)+p+( -1,))[i:i+3]) for p in P for i in range(5)]
V=sorted(set(views)); assert len(V)==100
vid={v:i for i,v in enumerate(V)}
SV=[[vid[v] for v in views[5*s:5*s+5]] for s in range(120)]
VS=[[s for s in range(120) if v in SV[s]] for v in range(100)];assert set(map(len,VS))=={6}
class CNF:
 def __init__(self):self.n=0;self.cl=[]
 def var(self):self.n+=1;return self.n
 def vars(self,k):return [self.var() for _ in range(k)]
 def add(self,*a):
  # True/False literal support
  if any(x is True for x in a):return
  self.cl.append(tuple(x for x in a if x is not False))
 def amo(self,x):
  for a,b in it.combinations(x,2):self.add(-a,-b)
 def one(self,x):self.add(*x);self.amo(x)
 def total(self,x,k):
  # output j-1 iff >= j inputs true, through k, with exact merge
  if not x or k<=0:return []
  if len(x)==1:return x[:k]
  A=self.total(x[:len(x)//2],k);B=self.total(x[len(x)//2:],k)
  C=self.vars(min(k,len(A)+len(B)))
  for i in range(len(A)+1):
   for j in range(len(B)+1):
    z=i+j
    if 1<=z<=len(C):self.add(-A[i-1] if i else False,-B[j-1] if j else False,C[z-1])
    if z+1<=len(C):self.add(A[i] if i<len(A) else False,B[j] if j<len(B) else False,-C[z])
  return C
 def range(self,x,l,h,guard=None):
  assert 0<=l<=h<=len(x)
  # x here already a unary exact threshold list, h can equal len(x)
  g=[] if guard is None else [-guard]
  if l:self.add(*g,x[l-1])
  if h<len(x):self.add(*g,-x[h])
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n')
   for a in self.cl:f.write(' '.join(map(str,a))+' 0\n')
def make(m,S,N,path,anchor=True,miss=True):
 F=CNF();X=[F.vars(3) for _ in V];Y=[F.vars(len(S)) for _ in P]
 for x in X:F.one(x)
 for y in Y:F.one(y)
 for c in range(3):
  A=F.total([x[c] for x in X],m[c]+1);F.range(A,m[c],m[c])
 for s,vs in enumerate(SV):
  for j,t in enumerate(S):
   z=Y[s][j]
   for c,k in enumerate(T[t]):
    for vs1 in it.combinations(vs,k+1):F.add(-z,*[-X[v][c] for v in vs1])
    for vs1 in it.combinations(vs,6-k):F.add(-z,*[X[v][c] for v in vs1])
 Z=F.vars(len(N));F.one(Z)
 for j,t in enumerate(S):
  ns=[n[j] for n in N];a,b=min(ns),max(ns)
  B=F.total([y[j] for y in Y],b+1);F.range(B,a,b)
  for q,n in enumerate(ns):F.range(B,n,n,Z[q])
  for ss in VS:F.amo([Y[s][j] for s in ss])
  # exact missing color-view coverage (only cheap near-saturation constraints)
  if miss:
   for c,k in enumerate(T[t]):
    if not k:continue
    ds=[m[c]-k*n for n in ns];assert min(ds)>=0
    if min(ds)>3:continue
    if max(ds)==0:
     for v,ss in enumerate(VS):F.add(-X[v][c],*[Y[s][j] for s in ss])
    else:
     U=[]
     for v,ss in enumerate(VS):
      u=F.var();U.append(u)
      F.add(-u,X[v][c]);F.add(u,-X[v][c],*[Y[s][j] for s in ss])
      for s in ss:F.add(-u,-Y[s][j])
     D=F.total(U,min(max(ds),3)+1)
     for q,d in enumerate(ds):
      if d<=3:F.range(D,d,d,Z[q])
 if anchor:
  # all active types occur; choose one that has a zero component, smallest maximum multiplicity
  j=min(range(len(S)),key=lambda j:(sum(k>0 for k in T[S[j]]),max(n[j] for n in N),S[j]))
  F.add(Y[0][j])
 F.write(path);return F.n,len(F.cl)
def load():
 from histogram_frontier30 import frontier
 return frontier()
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('case',type=int);p.add_argument('path');p.add_argument('--no-miss',action='store_true');args=p.parse_args();(m,S),N=load()[args.case];print(args.case,m,S,len(N),make(m,S,N,args.path,miss=not args.no_miss))
