#!/usr/bin/env python3
from itertools import combinations, permutations
from pathlib import Path
import sys
T=[(a,b,5-a-b) for a in range(6) for b in range(6-a)]
P=list(permutations(range(5)))
W=[tuple(((-1,)+p+(-1,))[i:i+3]) for p in P for i in range(5)]
V=sorted(set(W)); vi={v:i for i,v in enumerate(V)}
SV=[[vi[v] for v in W[5*s:5*s+5]] for s in range(120)]
VS=[[s for s in range(120) if v in SV[s]] for v in range(100)]
G=[[v for v,x in enumerate(V) if x[1]==a] for a in range(5)]+[[v for v,x in enumerate(V) if x[i]==-1] for i in (0,2)]
assert len(V)==100 and set(map(len,VS))=={6} and set(map(len,G))=={20}
class CNF:
 def __init__(self):self.n=0;self.cl=[]
 def var(self):self.n+=1;return self.n
 def vars(self,k):return [self.var() for _ in range(k)]
 def add(self,*a):
  if any(x is True for x in a):return
  self.cl.append(tuple(x for x in a if x is not False))
 def amo(self,x):
  for a,b in combinations(x,2):self.add(-a,-b)
 def one(self,x):self.add(*x);self.amo(x)
 def total(self,x,k):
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
 def exact(self,x,k):
  assert 0<=k<=len(x)
  if k==0:
   for a in x:self.add(-a)
  elif k==len(x):
   for a in x:self.add(a)
  else:
   if k>len(x)//2:x=[-a for a in x];k=len(x)-k
   A=self.total(x,k+1);self.add(A[k-1]);self.add(-A[k])
 def atmost(self,x,k):
  if k>=len(x):return
  assert k>=0
  if k==0:
   for a in x:self.add(-a)
  else:self.add(-self.total(x,k+1)[k])
 def conjunction(self,a,b):
  z=self.var();self.add(-z,a);self.add(-z,b);self.add(z,-a,-b);return z
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n');f.writelines(' '.join(map(str,a))+' 0\n' for a in self.cl)
def build(line, outfile, mode=0, roots=None):
 id,k,a=map(int,line[:3]);m=list(map(int,line[3:6]));S=list(map(int,line[6:16]));N=list(map(int,line[16:]));ts=[T[t] for t in S];J=range(10)
 F=CNF();X=[F.vars(3) for _ in V];Y=[F.vars(10) for _ in P];C=[F.vars(10) for _ in V]
 for x in X:F.one(x)
 for y in Y:F.one(y)
 for c in range(3):F.exact([x[c] for x in X],m[c])
 for s,vs in enumerate(SV):
  for j,t in enumerate(ts):
   z=Y[s][j]
   for c,h in enumerate(t):
    for sub in combinations(vs,h+1):F.add(-z,*[-X[v][c] for v in sub])
    for sub in combinations(vs,6-h):F.add(-z,*[X[v][c] for v in sub])
 for j,t in enumerate(ts):
  F.exact([y[j] for y in Y],N[j])
  for v,ss in enumerate(VS):
   F.amo([Y[s][j] for s in ss]);q=C[v][j];F.add(-q,*[Y[s][j] for s in ss])
   for s in ss:F.add(q,-Y[s][j])
   for c,h in enumerate(t):
    if h==0:F.add(-q,-X[v][c])
  for c,h in enumerate(t):
   d=m[c]-N[j]*h;assert d>=0
   if h==0:continue
   if d==0:
    for v in range(100):F.add(-X[v][c],C[v][j])
   elif d<=5 or mode>=2:
    U=[F.conjunction(X[v][c],-C[v][j]) for v in range(100)];F.exact(U,d)
  if mode>=1 and N[j]>=13:
   for g in G:F.exact([C[v][j] for v in g],N[j])
 # A view lies in six distinct histogram classes; its colour restricts the palette.
 for v in range(100):
  for c in range(3):
   allow=[j for j in J if ts[j][c]>0]
   if len(allow)<6:F.add(-X[v][c])
   elif len(allow)==6:
    for j in allow:F.add(-X[v][c],C[v][j])
   elif len(allow)<=8:
    for js in combinations(allow,len(allow)-5):F.add(-X[v][c],*[C[v][j] for j in js])
 # Pairwise hole intersections of large type classes.
 if mode>=1:
  for j,l in combinations([j for j in J if N[j]>=15],2):
   d=[m[c]-N[j]*ts[j][c] for c in range(3)];e=[m[c]-N[l]*ts[l][c] for c in range(3)]
   z=[F.conjunction(-C[v][j],-C[v][l]) for v in range(100)]
   F.atmost(z,sum(min(x,y) for x,y in zip(d,e)))
 # Every solution can be relabelled to contain the identity in its anchor packing.
 F.add(Y[0][a])
 if roots is not None:
  z=F.vars(len(roots));F.add(*z)
  for zz,pack in zip(z,roots):
   for s in pack:F.add(-zz,Y[s][a])
  # The fixed multiplicity forces all other seats not to have anchor type.
 F.write(outfile);print(id,F.n,len(F.cl),len(roots) if roots is not None else -1)
def main():
 id=int(sys.argv[1]);mode=int(sys.argv[2]);line=next(x.split() for x in open('profiles.txt') if int(x.split()[0])==id);k=int(line[1]);roots=None
 if len(sys.argv)>3:
  rr=[int(s.split()[2]) for s in open(sys.argv[3]) if s.startswith('ROOT ')];packs=[list(map(int,x.split())) for x in open('pack%d.txt'%k)];roots=[packs[i] for i in rr]
 build(line,f'case{id}-{mode}.cnf',mode,roots)
if __name__=='__main__':main()
