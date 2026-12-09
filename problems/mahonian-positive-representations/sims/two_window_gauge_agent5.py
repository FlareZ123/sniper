#!/usr/bin/env python3
"""Exact context-free two-window gauge census (numpy + sympy).
Analytic signed-block recognition and telescoping justify the finite tests.
"""
import numpy as np
import sympy as sp
from collections import Counter
from itertools import product, permutations, combinations, combinations_with_replacement
from math import comb
A=((20,-10,10,0,10,-10,0),(-10,12,0,-2,-2,7,0),(10,0,12,-2,7,-2,0),(0,-2,-2,4,0,0,0),(10,-2,7,0,12,0,-2),(-10,7,-2,0,0,12,-2),(0,0,0,0,-2,-2,4))

def vectors():
 out=[]; n58=0
 for v in product(range(-4,5),*([range(-2,3)]*6)):
  if sum(v[i]*A[i][j]*v[j] for i in range(7) for j in range(7)) !=20:continue
  t,*z=v
  num=3-sum(z)
  if num%3:continue
  s=num//3
  if (s-t)%2:continue
  p0=(s-t)//2;p1=(s+t)//2
  d0,d1,e,g0,g1,f=z
  n58+=1
  a=(p0,p1+d1+g0)
  if any(x<0 or x>1 for x in a):continue
  if any(not 0<=a[i]+a[j]+2*(p0+d0*i+g1*j)<=4 or not 0<=a[i]+a[j]+2*(p1+d1*i+g0*j)<=4 for i,j in product(range(2),repeat=2)):continue
  out.append((p0,p1,*z))
 assert n58==58 and len(out)==34
 return sorted(out)

P4=tuple(permutations(range(4)))
def kbase(v,x,a,b,y):
 p0,p1,d0,d1,e,g0,g1,f=v
 return p0*(x<y)+p1*(x>y)+d0*(a<x<y)+d1*(y<a<x)+e*(a<y<x)+g0*(y<b<x)+g1*(x<y<b)+f*(y<x<b)

def rank4(a,b):
 p=(*a,*b);return tuple(sum(y<x for y in p) for x in p)

# Generate each homogeneous pair mediator witness with no anchors; fixed endpoints four slots.
# endpoint order arbitrary; two mediator rank gaps in 0..4; mediator internal order arbitrary;
# if same gap, choose any of six interleavings. If different gaps, choose orientations separately.
def patterns():
 seen=set()
 for ends in permutations(range(4)):
  for gaps in combinations_with_replacement(range(5),2):
   for signs in [(0,),(1,),(0,0),(0,1),(1,0),(1,1)]:
    if len(signs)==1 and gaps[0]!=gaps[1]:continue
    blocks=[(0,1)] if len(signs)==1 else [(0,),(1,)]
    order=[]
    for g in range(5):
     for block,sgn in zip(blocks,signs):
      if gaps[block[0]]!=g:continue
      for copy in (range(2) if sgn==0 else reversed(range(2))):
       for rank in block:order.append(4+2*copy+rank)
     if g<4:order.append(ends[g])
    assert len(order)==8
    ranks={x:i for i,x in enumerate(order)}
    E=(ranks[0],ranks[1]);F=(ranks[2],ranks[3]);M=(ranks[4],ranks[5]);N=(ranks[6],ranks[7])
    for rev in (0,1):
     if rev:M=M[::-1];N=N[::-1]
     witness=(rank4(E,F),rank4(E,M),rank4(M,F),rank4(M,N))
     assert rank4(E,M)==rank4(E,N) and rank4(M,F)==rank4(N,F)
     if witness not in seen:seen.add(witness);yield witness,(E,M,N,F)

PATS=tuple(patterns())

idx={p:i for i,p in enumerate(P4)}
def std(t):return tuple(sum(y<x for y in t) for x in t)
P3=list(permutations(range(3)))
def dr(p):
 a,x,b,c,y,d=p
 row=[0]*24
 for u,v,s in [(a,x,1),(x,b,1),(a,b,-1)]:
  for w,z,t in [(c,y,1),(y,d,1),(c,d,-1)]:row[idx[std((u,v,w,z))]]+=s*t
 return row
M=sp.Matrix(sorted({tuple(dr(p)) for p in permutations(range(6))}))
G=sp.Matrix([[int(std((x,b,y))==pat)-int(std((a,b,y))==pat) for pat in P3]+[int(std((x,a,b))==pat)-int(std((x,a,y))==pat) for pat in P3] for x,a,b,y in P4])
assert M.rank()==17 and G.rank()==7 and M*G==sp.zeros(M.rows,G.cols)
Nexact=sp.Matrix.hstack(*M.nullspace())
assert all(x.q==1 for x in Nexact) and M*Nexact==sp.zeros(M.rows,7)
N=np.array(Nexact).astype(np.int64)
free=[i for i in range(24) if i not in M.rref()[1]]
assert np.array_equal(N[free],np.eye(7,dtype=np.int64))
assert np.all(N.sum(axis=0)==0)
# all nonnegative seven-dimensional free entries with sum <=12

def choices(m,s):
 if m==0:yield ()
 else:
  for a in range(s+1):
   for tail in choices(m-1,s-a):yield (a,*tail)
X=np.array(list(choices(7,12)),dtype=np.int64)
Y=X@N.T
bits=(1<<np.arange(24,dtype=np.int64))
obs={i:{} for i in range(24)}
for (ef,em,mf,mn),wit in PATS:
 a=idx[ef]; b=(1<<idx[em])|(1<<idx[mf])|(1<<idx[mn]);obs[a][b]=wit
# remove redundant conditions containing a smaller zero set
for a,d in obs.items():
 obs[a]={b:w for b,w in d.items() if not (b&(1<<a)) and not any(c!=b and c&b==c for c in d)}
assert len(PATS)==3360 and len(X)==50388 and sum(map(len,obs.values()))==1188
print('matrix ranks',M.rank(),G.rank(),'candidate assignments',len(X),'minimal support obstructions',sum(map(len,obs.values())))

def check(mask):
 for a,d in obs.items():
  if mask&(1<<a):
   for b,w in d.items():
    if not mask&b:return False,w
 return True,None


# Bareiss determinant exact for 7x7

def det(A):
 A=[list(map(int,r)) for r in A];n=len(A);d=1;sgn=1
 for i in range(n-1):
  if A[i][i]==0:
   j=next((j for j in range(i+1,n) if A[j][i]),None)
   if j is None:return 0
   A[i],A[j]=A[j],A[i];sgn=-sgn
  pivot=A[i][i]
  for j in range(i+1,n):
   for k in range(i+1,n):
    num=A[j][k]*pivot-A[j][i]*A[i][k]
    assert num%d==0
    A[j][k]=num//d
  d=pivot
  for j in range(i+1,n):A[j][i]=0
 return sgn*A[-1][-1]
rows=[i for i in range(24) if np.any(N[i])]
C=Counter(); mats=[]
for ids in combinations(rows,7):
 a=N[list(ids)]; d=det(a)
 C[d]+=1
 if d:mats.append((ids,d))
assert C==Counter({0:9136,1:1152,-1:1152})
print('nonzero rows',len(rows),'det counts',C,'nonsingular',len(mats))


# All real supports are unions of integral vertex supports, by unimodular
# full-rank active minors and boundedness (sum q=12).
if __name__=='__main__':
 nint=nintgood=nall=ngood=0
 intclasses=[];realclasses=[]
 for i,v in enumerate(vectors()):
  q0=np.array([kbase(v,*p) for p in P4],dtype=np.int64)
  assert q0.sum()==12
  Z=Y+q0-N@q0[free]
  Z=Z[(Z>=0).all(axis=1)]
  assert len(Z)>0 and np.all(Z.sum(axis=1)==12)
  masks=set(map(int,(Z>0)@bits))
  intgood=sum(check(int(m))[0] for m in ((Z>0)@bits))
  union={0}
  for m in masks:union.update([x|m for x in union])
  union.discard(0)
  good=sorted(m for m in union if check(m)[0])
  nint+=len(Z);nintgood+=intgood;nall+=len(union);ngood+=len(good)
  if intgood:intclasses.append(i)
  if good:realclasses.append(i)
  print(i,v,'integer reps',len(Z),'bounded integer reps',intgood,'all real supports',len(union),'bounded supports',len(good))
  if i in (29,30):
   # Direct formula (4 times q) in the two new classes.
   def inside(x,a,b):return min(a,b)<x<max(a,b)
   z4=np.array([4-(2 if i==29 else 1)*(inside(b,x,a)+inside(y,x,a))
                 -(1 if i==29 else 2)*(inside(x,b,y)+inside(a,b,y))
                 for x,a,b,y in P4],dtype=np.int64)
   assert np.all(z4>=0) and all(t==0 for t in M*sp.Matrix(list(map(int,z4-4*q0))))
   assert int((z4>0)@bits) in good
 assert (nint,nintgood,nall,ngood)==(1972,8,19598,66)
 assert intclasses==[2,11,14,19,22,31]
 assert realclasses==[2,11,14,19,22,29,30,31]
 print('TOTAL',nint,nintgood,nall,ngood,'integer classes',intclasses,'real classes',realclasses)
 print('PASS')
