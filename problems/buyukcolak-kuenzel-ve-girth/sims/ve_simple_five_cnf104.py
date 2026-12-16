#!/usr/bin/env python3
"""Necessary simple-block WVC neighborhood conditions, girth >=6, degree 3..5.
All neighbors assumed cubic (justified separately by analytic capacity count).
Generates exact DIMACS CNF, with explicitly described Tseitin definitions.
"""
import itertools,sys,pathlib
class CNF:
 def __init__(self): self.n=0;self.cl=[];self.t=self.new();self.add(self.t)
 def new(self):self.n+=1;return self.n
 def add(self,*lits):self.cl.append(tuple(lits))
 def OR(self,ls):
  ls=tuple(dict.fromkeys(ls))
  if not ls:return -self.t
  if len(ls)==1:return ls[0]
  x=self.new();self.add(-x,*ls)
  for l in ls:self.add(x,-l)
  return x
 def AND(self,ls):return -self.OR(-x for x in ls)
 def atmost(self,ls,k):
  for comb in itertools.combinations(ls,k+1):self.add(*(-x for x in comb))
 def exactly1if(self,cond,ls):
  self.add(-cond,*ls)
  for a,b in itertools.combinations(ls,2):self.add(-cond,-a,-b)
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n')
   for cl in self.cl:f.write(' '.join(map(str,cl))+' 0\n')

def gen(ns,shortcycles=True,sym=True):
 G=[i for i,n in enumerate(ns) for _ in range(n)];N=len(G);F=CNF();X={};P={};E={};M={}
 for i,j in itertools.combinations(range(N),2):
  opts=[]
  for p,q in itertools.product(range(3),repeat=2):
   if p==q==0 or (G[i]==G[j] and (p==0 or q==0)):continue
   z=F.new();X[i,j,p,q]=z;X[j,i,q,p]=z;opts.append(z)
  F.atmost(opts,1);E[i,j]=E[j,i]=F.OR(opts)
 for i,j in itertools.permutations(range(N),2):
  for p in range(3):P[i,j,p]=F.OR(X[i,j,p,q] for q in range(3) if (i,j,p,q) in X)
 for i in range(N):
  for p in range(3):F.atmost([P[i,j,p] for j in range(N) if i!=j and P[i,j,p]!=-F.t],3 if p==0 else 4)
  if sym:
   # Relabel the two ports different from the one toward d so that the first
   # neighbor using either one (in numerical order) uses port 1.
   for j in range(N):
    if j!=i:F.add(-P[i,j,2],*(P[i,k,1] for k in range(j) if k!=i))
 def mark(i,j,k):
  key=i,min(j,k),max(j,k)
  if key not in M:M[key]=F.OR(F.AND([P[i,j,p],P[i,k,p]]) for p in range(3))
  return M[key]
 for i,j,k in itertools.combinations(range(N),3):
  marks=[mark(i,j,k),mark(j,i,k),mark(k,i,j)]
  for a,b in itertools.combinations(marks,2):F.add(-a,-b)
 for i,j in itertools.combinations(range(N),2):
  if G[i]==G[j]:continue
  hs=[h for h in range(N) if h not in [i,j] and G[h] in [G[i],G[j]]]
  for a,b in itertools.product([1,2],repeat=2):
   allowed=[-E[i,j]]
   for q,r in itertools.product(range(3),repeat=2):
    if (i,j,q,r) not in X:continue
    ok=(b!=r if q==0 else a!=q if r==0 else (a==q)!=(b==r))
    if ok:allowed.append(X[i,j,q,r])
   blockers=[]
   for h in hs:
    terms=[]
    for hp,hq in [(1,2),(2,1)]:
     if (i,h,a,hp) in X and (j,h,b,hq) in X:terms.append(F.AND([X[i,h,a,hp],X[j,h,b,hq]]))
    blockers.append(F.OR(terms))
   F.exactly1if(F.OR(allowed),blockers)
 if shortcycles:
  # A block-level cycle of length 4 or 5 with the same incident port at
  # every block is a forbidden cycle of leaves in the original graph.
  for k in (4,5):
   for vs in itertools.combinations(range(N),k):
    for tail in itertools.permutations(vs[1:]):
     if tail[0]>tail[-1]:continue
     cyc=(vs[0],)+tail
     F.add(*(-mark(cyc[i],cyc[(i-1)%k],cyc[(i+1)%k]) for i in range(k)))
  # Cycles through the central block d. Its repeated port means the
  # first and last neighbors belong to the same group.
  for k in (3,4):
   for path in itertools.permutations(range(N),k):
    if path[0]>path[-1] or G[path[0]]!=G[path[-1]]:continue
    F.add(-P[path[0],path[1],0],-P[path[-1],path[-2],0],*(-mark(path[i],path[i-1],path[i+1]) for i in range(1,k-1)))
 return F
if __name__=='__main__':
 out=pathlib.Path(sys.argv[1] if len(sys.argv)>1 else '/tmp/ve_simple5_cnf');out.mkdir(parents=True,exist_ok=True)
 for ns in itertools.combinations_with_replacement(range(2,5),3):
  f=gen(ns);name=''.join(map(str,ns));f.write(out/(name+'.cnf'));print(name,f.n,len(f.cl),flush=True)
