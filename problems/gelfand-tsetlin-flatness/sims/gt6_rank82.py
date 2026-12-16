"""Finite n rank of the six-prefix multiplication map, using only S6.
Exact marked-cycle equations; stop at ordinary upper bound, or exhaust all arcs.
"""
import itertools as it
import numpy as np
import sys,time
from functools import lru_cache
from gt6_badprime_edge82 import P,N,E,idx,swap,mul,local_basis,BitRows

@lru_cache(None)
def parts(n,k=1):
 if n==0:return ((),)
 return tuple((i,)+t for i in range(k,n+1) for t in parts(n-i,i))
@lru_cache(None)
def compositions(n,k):
 if k==1:return ((n,),) if n>=1 else ()
 return tuple((i,)+t for i in range(1,n-k+2) for t in compositions(n-i,k-1))
def cycles(g):
 seen=set();c=[]
 for i in range(6):
  if i not in seen:
   t=[];j=i
   while j not in seen:seen.add(j);t.append(j);j=g[j]
   c.append(tuple(sorted(t)))
 return tuple(c)
SUP={}
for g in P:SUP.setdefault(cycles(g),[]).append(g)
S=list(SUP);INV={g:tuple(g.index(i) for i in range(6)) for g in P}

def ordinary(n):
 # Omitted diagram counts for conjugate pairs and the self-conjugate (3,2,1).
 q=lambda k:sum(len(l)<=k for l in parts(n))
 K=2*q(5)+10*(q(4)+1)+18*(q(3)+n-3)+10*(n*n//4+1)+20*(q(3)+q(2)-(n==6))+16*(2*q(2)+n-4)
 return 76*len(parts(n))-K

class BinaryRank:
 def __init__(self):self.B={};self.tab={};self.w=7;self.mask=(1<<self.w)-1
 def table(self,b):
  lo=b*self.w;w=self.w;B=self.B;tab=[0]*(1<<w)
  # The correction for a pivot pattern is built from high bits to low bits.
  for i in range(w-1,-1,-1):
   if lo+i not in B:continue
   v=B[lo+i];q=(v>>lo)&self.mask
   # previous table contains only corrections using later pivots
   for z in range(1<<w):
    if z&(1<<i):tab[z]=v^tab[(z^q)&self.mask]
  self.tab[b]=tab
 def insert(self,x):
  while x:
   j=(x&-x).bit_length()-1;b=j//self.w
   if j not in self.B:self.B[j]=x;self.table(b);return
   v=self.tab[b][(x>>(b*self.w))&self.mask]
   assert v
   x^=v

class Engine:
 def __init__(self,p):
  self.p=p;A=local_basis(p);self.A=A
  B={g:A[:,[idx[mul(x,INV[g])] for x in P]].T.astype(np.int16) for g in P}
  self.M=[np.sum([B[g] for g in SUP[s]],axis=0,dtype=np.int16)%p for s in S]
  self.cache={}
 def local(self,key):
  if key not in self.cache:
   M=sum((self.M[i] for i in key),np.zeros((N,76),np.int16))%self.p
   if self.p==2:
    self.cache[key]=tuple(int.from_bytes(x.tobytes(),'little') for x in np.packbits(M,axis=1,bitorder='little'))
   else:
    self.cache[key]=tuple(tuple(int.from_bytes(x.tobytes(),'little') for x in row) for row in np.stack([np.packbits(M==j,axis=1,bitorder='little') for j in range(1,self.p)],axis=1))
  return self.cache[key]
 def rank(self,n,minlen=0,all_arcs=False):
  p=self.p;L=sorted((l for l in parts(n) if len(l)>=minlen),key=lambda l:(-len(l),l));I={l:i for i,l in enumerate(L)};nc=76*len(L);R=BinaryRank() if p==2 else BitRows(p,nc);target=ordinary(n) if minlen==0 else nc
  seen=set();count=0;start=time.time();best=0
  # First choose all ordered sorted arc partitions and every unmarked multiset.
  # Then all different relabelings; when all_arcs is true, exhaust even after the
  # target is attained (not needed for full rank, since the ordinary rank bounds).
  tuples=[]
  for m in range(6,n+1):
   for rho in parts(n-m):
    for a in parts(m):
     if len(a)==6:tuples.append((a,rho))
  tuples.sort(key=lambda t:(-len(t[1]),t[0],t[1]))
  def process(a,rho):
   nonlocal count
   G={}
   for i,s in enumerate(S):
    l=tuple(sorted([sum(a[j] for j in b) for b in s]+list(rho)))
    if l in I:G.setdefault(I[l],[]).append(i)
   signature=tuple((j,tuple(g)) for j,g in sorted(G.items()))
   if signature in seen:return
   seen.add(signature);count+=1
   if p==2:
    rows=[0]*N
    for j,key in signature:
     x=self.local(key);shift=76*j
     rows=[u|(v<<shift) for u,v in zip(rows,x)]
    for x in rows:R.insert(x)
   else:
    rows=[[0]*(p-1) for _ in range(N)]
    for j,key in signature:
     x=self.local(key);shift=76*j
     for r,v in zip(rows,x):
      for k in range(p-1):r[k]|=v[k]<<shift
    for x in rows:R.insert(tuple(x))
  for stage in range(3):
   for a,rho in (tuples if stage==0 else list(reversed(tuples))):
    if stage==0:aa=[a]
    elif stage==1:aa=sorted(set(tuple(a[t.index(i)] for i in range(6)) for t in (swap(*e) for e in E))-{a})
    else:aa=sorted(set(it.permutations(a))-{a})
    for b in aa:
     process(b,rho)
     r=len(R.B)
     if r>=target and not all_arcs:
      print('PASS n=%d p=%d rank=%d target=%d tuples=%d sec=%.1f'%(n,p,r,target,count,time.time()-start),flush=True);return r
    if count%10==0 or len(R.B)>best+1000:
     print('n',n,'p',p,'stage',stage,'count',count,'rank',len(R.B),'target',target,'sec',round(time.time()-start,1),flush=True);best=len(R.B)
  r=len(R.B);print('EXACT n=%d p=%d minlen=%d cols=%d rank=%d kernel=%d target=%d tuples=%d sec=%.1f'%(n,p,minlen,nc,r,nc-r,target,count,time.time()-start),flush=True)
  return r
if __name__=='__main__':
 p=int(sys.argv[1]);n=int(sys.argv[2]);minlen=int(sys.argv[3]) if len(sys.argv)>3 else 0;Engine(p).rank(n,minlen)
