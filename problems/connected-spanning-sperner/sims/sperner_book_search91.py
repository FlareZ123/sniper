from itertools import combinations_with_replacement
from math import prod
from collections import Counter
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import maximum_flow, breadth_first_order
import numpy as np


def mul1(P,s):
 return [P[0]]+[P[i]+s*P[i-1] for i in range(1,len(P))]+[s*P[-1]]
def polynomial(s):
 P=[1]
 for a in s:P=mul1(P,a)
 return P

def levels(pairs,c):
 r=len(pairs);s=[a+b for a,b in pairs];t=[a*b for a,b in pairs];P=polynomial(s);Q=P+[0]
 for i in range(r):
  H=polynomial(s[:i]+s[i+1:]);
  for j,h in enumerate(H):Q[j+2]+=t[i]*h
 for j,h in enumerate(P):Q[j+1]+=c*h
 return Q

def top_width(pairs,c):
 r=len(pairs);s=[a+b for a,b in pairs];t=[a*b for a,b in pairs];P=prod(s);S=sum(P//a for a in s)
 U=[t[i]*(P//s[i]) for i in range(r)]+[c*P]
 L=[t[i]*sum(P//(s[i]*s[j]) for j in range(r) if i!=j) for i in range(r)]+[c*S]
 # P//(s_i*s_j) is exact since i,j distinct
 C=sum(max(u-l,0) for u,l in zip(U,L));D=sum(max(l-u,0) for u,l in zip(U,L));
 width=P+sum(L)+max(C-P,0)
 return width,C,D

# Build sparse exact quotient network with reachable strict comparison via transit DAG.
class Flow:
 def __init__(self,r):
  self.r=r;full=(1<<r)-1
  S=[]
  for typ in range(-2,r):
   # -2=base, -1=closing edge, i>=0 double at page i
   for mask in range(1<<r):
    if typ>=0 and (mask>>typ)&1:continue
    S.append((typ,mask))
  self.S=S;n=len(S);idx={x:i for i,x in enumerate(S)};src=3*n;sink=src+1;self.src=src;self.sink=sink
  edges=[]
  for i,(typ,mask) in enumerate(S):
   comp=full^mask
   if typ>=0:comp&=~(1<<typ)
   while comp:
    p=comp&-comp;comp-=p
    j=idx[(typ,mask|p)];edges.append((i,2*n+j));edges.append((2*n+i,2*n+j))
   if typ==-2:
    j=idx[(-1,mask)];edges.append((i,2*n+j));edges.append((2*n+i,2*n+j))
    # immediate base -> double on an occupied page (if empty, use a singleton first)
    m=mask
    while m:
     p=m&-m;m-=p;j=idx[(p.bit_length()-1,mask^p)]
     edges.append((i,2*n+j));edges.append((2*n+i,2*n+j))
   edges.append((2*n+i,n+i))
  self.static=edges
  self.rows=np.array([i for i,j in edges]+[src]*n+list(range(n,2*n)),dtype=np.int32)
  self.cols=np.array([j for i,j in edges]+list(range(n))+[sink]*n,dtype=np.int32)
 def width(self,pairs,c):
  s=[a+b for a,b in pairs];t=[a*b for a,b in pairs]
  P=[1]*(1<<self.r)
  for m in range(1,len(P)):
   p=m&-m;P[m]=P[m^p]*s[p.bit_length()-1]
  w=[P[m]*(1 if typ==-2 else c if typ==-1 else t[typ]) for typ,m in self.S];N=sum(w)
  if N>=2**31:raise ValueError(('too large',N))
  cap=np.array([N]*len(self.static)+w+w,dtype=np.int64)
  mat=coo_matrix((cap,(self.rows,self.cols)),shape=(self.sink+1,self.sink+1)).tocsr()
  res=maximum_flow(mat,self.src,self.sink)
  # Independently certify the returned integral flow and an equal capacity cut.
  flow=res.flow.tocsr();value=int(res.flow_value)
  assert (flow+flow.T).nnz==0
  rem=(mat-flow).tocsr();rem.eliminate_zeros()
  assert np.all(rem.data>=0)
  balance=np.asarray(flow.sum(axis=1)).ravel()
  assert balance[self.src]==value and balance[self.sink]==-value
  assert not np.any(balance[:self.src])
  reach=breadth_first_order(rem,self.src,directed=True,return_predecessors=False)
  assert self.sink not in reach
  cut=np.ones(self.sink+1,dtype=bool);cut[reach]=False
  assert int(mat[reach][:,cut].sum())==value
  return N-value

def gen(r,budget,minpair=(1,2)):
 # sorted by total and then a
 start=sum(minpair)
 if r==0:
  yield ()
  return
 for s in range(start,budget//r+1):
  for a in range(1,s//2+1):
   b=s-a
   if s==start and (a,b)<minpair:continue
   for rem in gen(r-1,budget-s,(a,b)):
    yield ((a,b),)+rem

if __name__=='__main__':
 cnt=Counter();bad=[];best=100
 # r=1: terminal with 3 parallel paths? graphic dual triangle; full formula applies
 for r in range(1,11):
  F=None
  for pairs in gen(r,21+r-1):
   S=sum(a+b for a,b in pairs)
   for c in range(1,21+r-S+1):
    n=S+c-r
    L=levels(pairs,c);top,C,D=top_width(pairs,c)
    if 2*min(a+b for a,b in pairs)>=r:
     w=top;cnt['formula']+=1
    else:
     if F is None:F=Flow(r)
     w=F.width(pairs,c);cnt['flow']+=1
    if w<max(L):raise ValueError((pairs,c,w,L))
    if w>max(L):
     bad.append((n,pairs,c,w,max(L),C,D));cnt['bad']+=1
     if n<best:best=n;print('BEST',bad[-1],flush=True)
    cnt[r]+=1
  print('r',r,'counts',dict(cnt),'best',best,flush=True)
 assert sum(cnt[r] for r in range(1,11))==26630
 assert cnt['formula']==26210 and cnt['flow']==420
 assert len(bad)==19 and best==21 and all(row[2]==1 for row in bad)
 print('BAD',len(bad));print(sorted(bad)[:30])
