#!/usr/bin/env python3
"""CNF for the near-full-rank, width 3, thickness 3 ball bound."""
from itertools import product, permutations
from collections import defaultdict
import sys

def diamond(w,R):
 if w==0:
  yield ();return
 for a in range(-R,R+1):
  for b in diamond(w-1,R-abs(a)):yield (a,)+b

def poly(a):
 if not a:return {0:1,3:1}
 a=sorted(a);cs=[sum(3-x for x in a)]
 for x in a:cs.append(cs[-1]+2*x-3)
 out=defaultdict(int)
 for i,c in enumerate(cs):
  out[c]+=1
  if i not in (0,len(a)):out[c+3]-=1
 return out

def profile(a,r):
 a=[x for x in a if x];best=0
 for s in product(range(3),repeat=len(a)):
  A=poly([x for x,y in zip(a,s) if y==1]);B=poly([x for x,y in zip(a,s) if y==2]);t=r-s.count(0)
  best=max(best,sum(u*v*((t-i-j)//3+1)*((t-i-j)//3+2)//2 for i,u in A.items() for j,v in B.items() if t>=i+j))
 return best

def band(r):return sum(-2<=x[0]-x[1]<=3 for x in diamond(3,r))

class CNF:
 def __init__(self,n):self.n=n;self.c=[]
 def new(self):self.n+=1;return self.n
 def add(self,*c):self.c.append(c)
 def totalizer(self,lits,limit=None,exact=True):
  if len(lits)<=1:return lits
  k=len(lits)//2
  a=self.totalizer(lits[:k],limit,exact);b=self.totalizer(lits[k:],limit,exact)
  m=len(a)+len(b)
  c=[self.new() for _ in range(m if limit is None else min(m,limit))]
  for i in range(len(a)+1):
   for j in range(len(b)+1):
    if i+j and i+j<=len(c): self.add(*([-a[i-1]] if i else []),*([-b[j-1]] if j else []),c[i+j-1])
    if exact and i+j<len(c):self.add(*([a[i]] if i<len(a) else []),*([b[j]] if j<len(b) else []),-c[i+j])
  return c
 def atmost(self,lits,k):
  if k<0:self.add();return
  if k>=len(lits):return
  if k==0:
   for a in lits:self.add(-a)
  else:self.add(-self.totalizer(lits,k+1,False)[k])
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.c)}\n')
   for c in self.c:f.write(' '.join(map(str,c))+' 0\n')

def generate(R,path,extra=True):
 pts=list(diamond(3,R));rad=[sum(map(abs,x)) for x in pts];N=len(pts);z=pts.index((0,)*3)+1;cnf=CNF(N);cnf.add(z)
 # positive point variable = present; positive wedge variable = entirely absent
 starts=range(1-R,R-1);mask={};wedges={}
 for i,j in permutations(range(3),2):
  for a,b in product(starts,repeat=2):mask[i,j,a,b]=tuple(p+1 for p,x in enumerate(pts) if x[i]<a and x[j]>=b+2)
 clauses=set()
 for a in product(starts,repeat=3):
  opts=set(mask[i,j,a[i],a[j]] for i,j in permutations(range(3),2))
  if () in opts:continue
  opts=[s for s in opts if z not in s];opts=[s for s in opts if not any(t!=s and set(t)<=set(s) for t in opts)]
  clauses.add(tuple(sorted(opts)))
 for C in sorted(clauses):
  c=[]
  for s in C:
   if s not in wedges:
    w=cnf.new();wedges[s]=w
    for p in s:cnf.add(-w,-p)
   c.append(wedges[s])
  cnf.add(*c)
 # permute the first forced comparison to x0<-1, x1>=1.
 for p in mask[0,1,-1,-1]:cnf.add(-p)
 deficits=[];caps=0
 for a in product(range(3),repeat=3):
  ix=[i+1 for i,p in enumerate(pts) if tuple(x%3 for x in p)==a]
  cap=min(len(ix),profile(a,R));caps+=cap
  out=cnf.totalizer(ix,exact=True)
  if cap<len(ix):cnf.add(-out[cap])
  deficits.extend(-v for v in out[:cap])
  # One fixed assignment of all mixed phases to the two chains works
  # simultaneously at every radius (virtual insertion if a mark is absent).
  marks=[b for b in a if b]
  vs=set()
  for assignment in product((1,2),repeat=len(marks)):
   A=poly([x for x,y in zip(marks,assignment) if y==1]);B=poly([x for x,y in zip(marks,assignment) if y==2])
   vs.add(tuple(sum(u*v*((r-i-j)//3+1)*((r-i-j)//3+2)//2 for i,u in A.items() for j,v in B.items() if r>=i+j) for r in range(R+1)))
  vs=sorted(v for v in vs if not any(w!=v and all(a<=b for a,b in zip(v,w)) for w in vs))
  sel=[cnf.new() for v in vs];cnf.add(*sel)
  for r in range(R+1):
   ix2=[i for i in ix if rad[i-1]<=r]
   if not ix2:continue
   caps_r=[min(len(ix2),v[r]) for v in vs]
   if min(caps_r)==len(ix2):continue
   out_r=out if r==R else cnf.totalizer(ix2,max(caps_r)+1,False)
   for q,c in zip(sel,caps_r):
    if c<len(ix2):cnf.add(-q,-out_r[c])
 target=band(R)+1;cnf.atmost(deficits,caps-target)
 if extra:
  for r in range(2,R):
   if r<=10 or r%3==1:cnf.atmost([i+1 for i,t in enumerate(rad) if t<=r],band(r))
  for q in range(1,R//3+1):
   for a,b in [(3*q-1,3*q),(3*q,3*q+2)]:
    if b>R or (a==3*q-1 and q<2):continue
    cnf.atmost([i+1 for i,t in enumerate(rad) if t<=a]+[i+1 for i,t in enumerate(rad) if t<=b],band(a)+band(b))
 print('R',R,'N',N,'clauses',len(clauses),'wedges',len(wedges),'caps',caps,'target',target,'CNF',cnf.n,len(cnf.c),flush=True)
 cnf.write(path)
if __name__=='__main__':generate(int(sys.argv[1]),sys.argv[2],len(sys.argv)<4 or sys.argv[3]!='simple')
