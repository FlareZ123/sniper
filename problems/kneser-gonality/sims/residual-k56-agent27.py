import sys,time
from itertools import combinations, permutations,product
from collections import defaultdict,Counter
from functools import lru_cache
from math import comb,prod,factorial
from fractions import Fraction as Q
def C(n,k):return comb(n,k) if 0<=k<=n else 0

def posdef(A):
 A=[[Q(x) for x in row] for row in A]
 assert all(A[i][j]==A[j][i] for i in range(len(A)) for j in range(len(A)))
 for k in range(len(A)):
  d=A[k][k];assert d>0
  for i in range(k+1,len(A)):
   for j in range(k+1,len(A)):A[i][j]-=A[i][k]*A[k][j]/d
import numpy as np
from scipy.sparse import csr_matrix,eye
from scipy.sparse.linalg import cg

def vertices(n,k):return [sum(1<<i for i in s) for s in combinations(range(n),k)]
def cells(n,C):
 c=defaultdict(list)
 for i in range(n):c[sum(((x>>i)&1)<<j for j,x in enumerate(C))].append(i)
 return list(c.values())
def typ(x,cs):return tuple(sum((x>>i)&1 for i in cell) for cell in cs)

def canon(n,C,mark=True):
 # stable colors of component vertices via exact intersection matrix refinement
 m=len(C); B=[[int((x&y).bit_count()) for y in C] for x in C]
 colors=[int(mark and i==0) for i in range(m)]
 for _ in range(m):
  keys=[(colors[i],tuple(sorted((colors[j],B[i][j]) for j in range(m)))) for i in range(m)]
  d={x:i for i,x in enumerate(sorted(set(keys)))};new=[d[x] for x in keys]
  if new==colors:break
  colors=new
 groups=[[i for i in range(m) if colors[i]==c] for c in sorted(set(colors))]
 counts=Counter(sum(((x>>i)&1)<<j for j,x in enumerate(C)) for i in range(n))
 # only exact isomorphisms are merged, even if too much symmetry for full minimization
 if prod(factorial(len(g)) for g in groups)>10000:orders=[tuple(i for g in groups for i in g)]
 else:orders=(tuple(i for group in p for i in group) for p in product(*(permutations(g) for g in groups)))
 def code(order):
  return tuple(sorted((sum(((mask>>j)&1)<<i for i,j in enumerate(order)),c) for mask,c in counts.items()))
 return (tuple(len(g) for g in groups),min((p.index(0) if mark else -1,code(p)) for p in orders))

class Graph:
 def __init__(self,n,k,D):
  self.n=n;self.k=k;self.D=D;self.vs=vertices(n,k);self.v=np.array(self.vs)
  self.A=csr_matrix((self.v[:,None]&self.v)==0,dtype=np.float64)
  self.P=self.A+D*eye(len(self.vs),format='csr');self.Pint=self.P.astype(np.int64);self.cache={};self.mu=Q(1,10)
 def inverse(self,C,key):
  if key in self.cache:return self.cache[key]
  mask=np.ones(len(self.vs),dtype=bool)
  for x in C:mask &= (self.v&x)!=0
  ix=np.flatnonzero(mask);P=self.P[ix][:,ix]
  if len(ix):
   y,info=cg(P,np.ones(len(ix)),rtol=1e-10);assert info==0
   K=10**7
   z=np.array([int(round(float(t)*K)) for t in y],dtype=np.int64)
   assert max(map(abs,map(int,z)))*(self.D+comb(self.n-self.k,self.k)) < 2**63
   pz=self.Pint[ix][:,ix]@z
   zz=list(map(int,z));pp=list(map(int,pz))
   out=Q(2*sum(zz),K)-Q(sum(a*b for a,b in zip(zz,pp)),K*K)+Q(sum((K-b)**2 for b in pp),K*K)/self.mu
  else:out=Q(0)
  self.cache[key]=out;return out
 def e(self,C):return sum(x&y==0 for x,y in combinations(C,2))
 def smax(self,C,m,r):
  ell=len(C);e=self.e(C);z=m-ell
  # exact upper bound based on max degree and Mantel remainder and prefix degree capacity.
  deg=[sum(x&y==0 for y in C) for x in C]
  if max(deg)>r:return -1
  cap=sum(min(r-d,z) for d in deg)
  # count possible new vertices by cross-degree, restricting center after star completed
  if z:
   mask=np.ones(len(self.vs),dtype=bool)
   if ell>=r+1:mask &= (self.v&C[0])!=0
   counts=np.zeros(len(self.vs),dtype=int)
   for i,x in enumerate(C):
    mask &= self.v!=x
    adj=(self.v&x)==0
    if deg[i]>=r:mask &= ~adj
    counts+=adj
   ar=sorted(counts[mask],reverse=True)[:z]
   if len(ar)<z:return -1
   cross=min(cap,int(sum(ar)),z*r)
  else:cross=0
  internal=min(z*z//4,z*r//2)
  return Q(2*min(m*m//4,m*r//2,e+cross+internal,r*(m-r) if r>=m-r-2 else m*m//4),m)
 def extend(self,pending,star,r):
  seen=set();out=[]
  for C in pending:
   cs=cells(self.n,C);types=set();degrees=[sum(x&y==0 for y in C) for x in C]
   for x in self.vs:
    if x in C:continue
    if star:
     if x&C[0]:continue
    else:
     if not x&C[0] or all(x&y for y in C):continue
     if sum(x&y==0 for y in C)>r or any(x&y==0 and d>=r for y,d in zip(C,degrees)):continue
    t=typ(x,cs)
    if t in types:continue
    types.add(t);new=C+(x,);key=canon(self.n,new)
    if key not in seen:seen.add(key);out.append((new,key))
  return out

def edge_psd(n,k,D,mu):
 ms=(k,k,n-2*k)
 ts=[p for p in product(*(range(min(m,k)+1) for m in ms)) if sum(p)==k and p[0] and p[1]]
 count=0
 for js in product(*(range(min(k,m//2)+1) for m in ms)):
  ps=[p for p in ts if all(j<=min(a,m-a) for j,a,m in zip(js,p,ms))]
  if not ps:continue
  w=[prod(C(m-2*j,a-j) for m,j,a in zip(ms,js,p)) for p in ps]
  B=[[w[i]*(prod((-1)**j*C(m-a-j,b-j) for m,a,b,j in zip(ms,p,q,js))+(D-mu if p==q else 0)) for q in ps] for i,p in enumerate(ps)]
  posdef(B);count+=1
 return count

def main(n,k,q,D,startm=2,start_r=1,endm=None,end_r=None):
 G=Graph(n,k,D);a=(1<<k)-1;b=a<<k;alpha=comb(n-1,k-1);tri=n<3*k
 assert tri
 print("PSD blocks",edge_psd(n,k,D,Q(1,10)),flush=True)
 for m in range(startm,q if endm is None else endm+1):
  target=alpha+1-m
  for r in range(start_r if m==startm else 1,min(m,end_r+1) if end_r is not None else m):
   if m>2 and r==1:continue
   pending=[((a,b),canon(n,(a,b)))];counts=[]
   for ell in range(2,m+1):
    bad=[]
    for C,key in pending:
     s=G.smax(C,m,r)
     if s>=0 and (D+s)*G.inverse(C,key)>=target:bad.append(C)
    counts.append((ell,len(pending),len(bad)))
    if m>=10 and r>=5: print('stage',m,r,counts[-1],flush=True)
    if not bad:break
    assert ell<m, ('failed',m,r,bad[0])
    pending=G.extend(bad,ell<r+1,r)
    assert len(pending)<=20000, ('large',m,r,len(pending))
   if len(counts)>1:print('m,r',m,r,counts,'cache',len(G.cache),flush=True)
def q_cut(n,k):
 N=C(n,k);M=C(n-1,k);d=C(n-k,k);g=d-C(n-k-2,k-2)
 q=next(q for q in range(2,N//2+1) if g*q*(N-q)>=M*N)
 while q>2 and d*(q-1)-2*((q-1)**2//4 if n<3*k else C(q-1,2))>=M:q-=1
 return q

def quotient_bound(n,k,T,D,mu):
 # The types below are the orbits of the stabilizer of the chosen sets T.
 cs=cells(n,T);ms=tuple(map(len,cs))
 ts=[p for p in product(*(range(min(m,k)+1) for m in ms)) if sum(p)==k and all(sum(p[i] for i,c in enumerate(cs) if T[j]>>c[0]&1)>0 for j in range(len(T)))]
 w=[prod(C(m,a) for m,a in zip(ms,p)) for p in ts]
 P=[[prod(C(m-a,b) for m,a,b in zip(ms,p,q))+(D if p==q else 0) for q in ts] for p in ts]
 if not w:return Q(0)
 assert all(w[i]*P[i][j]==w[j]*P[j][i] for i in range(len(w)) for j in range(len(w)))
 K=10**12;z=[int(round(float(t)*K)) for t in np.linalg.solve(np.array(P,dtype=float),np.ones(len(w)))];pz=[sum(a*b for a,b in zip(row,z)) for row in P]
 return Q(2*sum(a*b for a,b in zip(w,z)),K)-Q(sum(a*b*c for a,b,c in zip(w,z,pz)),K*K)+Q(sum(a*(K-b)**2 for a,b in zip(w,pz)),K*K)/mu

def tails():
 mu=Q(1,10)
 for k,lo,Ds in [(5,15,[114,183,276,398,552,743,974,1250,1574,1951]),(6,18,[436,732,1164,1770,2592,3678,5083,6862,9081,11806,15110,19072])]:
  for n,D in zip(range(lo,5*k),Ds):
   q=q_cut(n,k);target=C(n-1,k-1)-q+2;T=((1<<k)-1,((1<<k)-1)<<k)
   count=edge_psd(n,k,D,mu)
   s=Q(2*((q-1)**2//4),q-1) if n<3*k else q-2
   B=(D+s)*quotient_bound(n,k,T,D,mu)
   assert B<target,(n,k,q,B,target)
   print('tail',n,k,q,D,count, B.__ceil__(),target,flush=True)

def path17():
 n,k,D=17,6,242;mu=Q(1,10);q=q_cut(n,k);alpha=C(n-1,k-1);assert q==18
 count=edge_psd(n,k,D,mu);a=(1<<k)-1;b=a<<k
 B=(D+1)*quotient_bound(n,k,(a,b),D,mu);assert B<alpha-1
 print('edge-only',n,k,q,D,count,B.__ceil__(),alpha-1,flush=True)
 s=Q(2*((q-1)**2//4),q-1)
 for j in range(1,k):
  c=(1<<j)-1|((1<<(k-j))-1)<<(2*k)
  assert c.bit_count()==k and not c&b and (c&a).bit_count()==j and c<1<<n
  B=(D+s)*quotient_bound(n,k,(a,b,c),D,mu);assert B<alpha-q+2,(j,B)
  print('path',j,B.__ceil__(),alpha-q+2,flush=True)

if __name__=='__main__':
 if sys.argv[1:]==['tails']:tails()
 elif sys.argv[1:]==['path17']:path17()
 else:
  assert q_cut(14,5)==11
  main(*map(int,sys.argv[1:] or [14,5,11,66]))
 print('All specified exact component cases passed.')
