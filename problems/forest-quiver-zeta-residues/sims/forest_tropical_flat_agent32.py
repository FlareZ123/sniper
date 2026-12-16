# Exact tropical-flat recursion for weighted path and branching nonvanishing.
# Only integer arithmetic, rational RREF, and exact basic feasible solutions.
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations, product
from math import gcd,lcm,isqrt
from fractions import Fraction
import numpy as np
import sympy as sp
import networkx as nx
import sys,time

def poly(o,n=2):
 K=len(o)+1
 ideals=[]
 for i in range(K):
  for j in range(i,K):
   if i==0 and j==K-1:continue
   if i>0 and o[i-1]!=-1:continue
   if j<K-1 and o[j]!=1:continue
   c=(i>0)+(j<K-1);d=1-c
   a=tuple(-int(i<=v<=j)-(n-1)*d for v in range(K))
   ideals.append((i,j,a))
 ideals=[(l,r,a) for l,r,a in ideals if any(max(l,s)<=min(r,t) and not(l<=s<=t<=r or s<=l<=r<=t) for s,t,b in ideals)]
 L=len(ideals);assert L<=22
 bad=[]
 for i,(l,r,a) in enumerate(ideals):
  mask=0
  for j,(s,t,b) in enumerate(ideals):
   if i!=j and max(l,s)<=min(r,t) and not (l<=s<=t<=r or s<=l<=r<=t):mask|=1<<j
  bad.append(mask)
 return poly_general(K,[(0,a) for l,r,a in ideals],bad)

@lru_cache(None)
def canonical(rows,K):
 if not rows:return (),tuple(range(K)),tuple(tuple(int(i==j) for j in range(K)) for i in range(K)),1
 R,p=sp.Matrix(rows).rref();r=len(p);R=R[:r,:]
 canon=[]
 for row in R.tolist():
  den=lcm(*(int(a.q) for a in row));z=tuple(int(a*den) for a in row);g=gcd(*z);canon.append(tuple(a//g for a in z))
 free=tuple(i for i in range(K) if i not in p)
 N=sp.zeros(K,len(free))
 for j,i in enumerate(free):N[i,j]=1
 for j,i in enumerate(p):
  for k,v in enumerate(free):N[i,k]=-R[j,v]
 den=lcm(*(int(a.q) for a in N)) if N.rows*N.cols else 1
 return tuple(canon),free,tuple(tuple(int(a*den) for a in row) for row in N.tolist()),den

def det(A):
 n=len(A)
 if not n:return 1
 A=[list(row) for row in A];sign=1;prev=1
 for k in range(n-1):
  i=next((i for i in range(k,n) if A[i][k]),None)
  if i is None:return 0
  if i!=k:A[k],A[i]=A[i],A[k];sign=-sign
  q=A[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    z=A[i][j]*q-A[i][k]*A[k][j];assert z%prev==0;A[i][j]=z//prev
   A[i][k]=0
  prev=q
 return sign*A[-1][-1]

@lru_cache(None)
def rays(rows,K):
 # Extreme ray support has 1-dimensional kernel. Extend its support to
 # r+1 columns of rank r, then use signed maximal minors.
 r=len(rows)
 if r>=K:return ()
 ans=set()
 for inds in combinations(range(K),r+1):
  v=[(-1)**j*det([[row[i] for i in inds if i!=ind] for row in rows]) for j,ind in enumerate(inds)]
  if not any(v) or (min(v)<0<max(v)):continue
  g=gcd(*v);v=[abs(a)//g for a in v];w=[0]*K
  for i,a in zip(inds,v):w[i]=a
  assert all(sum(a*b for a,b in zip(row,w))==0 for row in rows)
  ans.add(tuple(w))
 if not ans or any(not any(w[i] for w in ans) for i in range(K)):return ()
 return tuple(sorted(ans))

def normalize(z,p,B):
 d={};q=list(z.items())
 while q:
  a,c=q.pop()
  if not c:continue
  k=0
  while c%p==0:c//=p;k+=1
  if k:a=tuple(x+k*y for x,y in zip(a,B))
  if a in d:q.append((a,c+d.pop(a)))
  else:d[a]=c
 return d

def matmul_checked(A,B):
 amax=max((abs(int(x)) for x in A.flat),default=0)
 bmax=max((abs(int(x)) for x in B.flat),default=0)
 if amax*bmax*A.shape[1] < (1<<62):return A.astype(np.int64)@B.astype(np.int64)
 return A.astype(object)@B.astype(object)

def skyline(d,free,rs):
 # Distinct forms dominated on all rays are strictly dominated on all
 # strictly positive weights in the feasible null cone.
 keys=list(d);A=np.array(keys);B=np.array([[w[i] for w in rs] for i in free]);V=matmul_checked(A,B)
 if V.dtype!=object and max(abs(int(V.min())),abs(int(V.max())))*V.shape[1]<(1<<62):s=V.sum(axis=1)
 else:s=V.astype(object).sum(axis=1)
 inds=np.argsort(s,kind='stable');ans=[]
 keep=np.ones(len(keys),dtype=bool)
 for i in inds:
  if not keep[i]:continue
  ans.append(keys[i]);keep &= ~np.all(V>=V[i],axis=1)
 return ans

class Solver:
 def __init__(self,z,p,K,limit=100000,Bmult=1):self.z=z;self.p=p;self.K=K;self.seen=set();self.stats=Counter();self.limit=limit;self.maxsky=0;self.Bmult=Bmult;self.begin=time.time();self.A=np.array(list(z));self.C=np.array(list(z.values()))
 def run(self,rows=()):
  R,free,N,D=canonical(tuple(rows),self.K)
  if R in self.seen:return True
  self.seen.add(R);self.stats['flats']+=1
  if self.stats['flats']>self.limit:raise TimeoutError('node limit')
  rs=rays(R,self.K)
  if not rs:self.stats['infeasible']+=1;return True
  n=len(free)
  B=tuple(self.Bmult*sum(row[j] for row in N) for j in range(n));d=defaultdict(int)
  P=matmul_checked(self.A,np.array(N))
  for a,c in zip(P.tolist(),self.C.tolist()):d[tuple(a)]+=c
  d=normalize(d,self.p,B)
  if not d:print('ZERO ON FLAT',R,flush=True);return False
  S=skyline(d,free,rs);self.maxsky=max(self.maxsky,len(S));self.stats['skyline_sum']+=len(S)
  if len(S)==1:self.stats['unique']+=1;return True
  for a,b in combinations(S,2):
   delta=tuple(x-y for x,y in zip(a,b));g=gcd(*delta);delta=tuple(x//g for x in delta)
   row=[0]*self.K
   for i,x in zip(free,delta):row[i]=x
   self.stats['pairs']+=1
   if not self.run(R+(tuple(row),)):return False
  return True

def lead_flats(o,n=2):
 K=len(o)+1;B=[]
 for i in range(1,K-1):
  if o[i-1]==-1 and o[i]==1:
   a=[0]*K
   for j,s in enumerate(o):
    if s==1 and j<i:
     for v in range(j+1):a[v]+=1
    if s==-1 and j>=i:
     for v in range(j+1,K):a[v]+=1
   B.append(tuple(a))
 D=tuple(n-2+int(i==0 or i==K-1) for i in range(K));B.append(D)
 rows=[]
 for a,b in combinations(B,2):
  row=tuple(x-y for x,y in zip(a,b))
  if any(row):rows.append((row,))
 return rows

@lru_cache(None)
def divisors(n):return tuple(map(int,sp.divisors(n)))
@lru_cache(None)
def phi(n):return int(sp.totient(n))
@lru_cache(None)
def cycoeff(n):
 z=sp.Symbol('z');return tuple(map(int,sp.Poly(sp.cyclotomic_poly(n,z),z).all_coeffs()))
def cyc(n,q):
 ans=0
 for a in cycoeff(n):ans=ans*q+a
 return ans
def val(n,l):
 if n==0:raise ValueError('zero')
 v=0
 while n%l==0:n//=l;v+=1
 return v
def bounds(I):
 C=max(0,I-1);F=max(6,C//2);B=1
 for l in sp.primerange(2,(C+2)//2+1):
  l=int(l);b=((l-2)*(l-1)+C)//(l*(l-1));B*=l**b
 return C,F,B
def hull_sum(l,C):
 L=l;v=Fraction(0)
 while L-2<C:v+=Fraction(L-2,L);L*=l
 return v+Fraction(C*l,(l-1)*L)
@lru_cache(None)
def possible(I):
 C,F,B=bounds(I);ans=[]
 for f in range(1,F//2+1):
  for n in range(2,F//f+1):
   for g in divisors(f):
    for p in sp.primerange(2,isqrt(4*F*B)+1):
     p=int(p)
     if p**(n*phi(f))>=4*n*g*B:break
     Q=p**(f//g);cs=[(k,cyc(g*k,Q)) for k in divisors(n)];L=1
     for k,c in cs:L*=c
     if n*g*B%L:continue
     ok=True
     for k,c in cs:
      for l in sp.factorint(c):
       l=int(l);v=val(k,l);h=val(g,l)
       V=Fraction(val(Q**(g*k)-1,l)) if not h+v else (Fraction(val(Q+1,2)) if l==2 and h+v==1 else Fraction(1,phi(l**(h+v))))
       if V*l**v>hull_sum(l,C):ok=False;break
      if not ok:break
     if ok:ans.append((p,f,n,g))
 return tuple(sorted(ans))

def cores(K):
 for G in nx.nonisomorphic_trees(K):
  E=tuple(sorted(tuple(sorted(e)) for e in G.edges()));inside=[e for e in E if min(G.degree(e[0]),G.degree(e[1]))>1]
  I=sum(G.degree(v)>1 for v in G)
  if I<=4:continue
  seen=set()
  for dirs in product((0,1),repeat=len(inside)):
   di=dict(zip(inside,dirs));arcs=tuple((u,v) if (di[(u,v)] if (u,v) in di else G.degree(v)==1) else (v,u) for u,v in E)
   adj=[[] for v in range(K)];out=[0]*K;ind=[0]*K
   for u,v in arcs:adj[u].append((v,1));adj[v].append((u,0));out[u]+=1;ind[v]+=1
   def code(v,parent):return '('+''.join(sorted(str(d)+code(w,v) for w,d in adj[v] if w!=parent))+')'
   key=min(code(v,-1) for v in range(K))
   if key in seen:continue
   seen.add(key)
   yield I,arcs,out,ind

def ideals(K,arcs,n=2,f=1):
 out=[0]*K;adj=[0]*K
 for u,v in arcs:out[v]|=1<<u;adj[u]|=1<<v;adj[v]|=1<<u
 J=[]
 for m in range(1,(1<<K)-1):
  if any(m>>i&1 and out[i]&~m for i in range(K)):continue
  seen=m&-m;front=seen
  while front:
   i=(front&-front).bit_length()-1;front^=1<<i
   add=adj[i]&m&~seen;seen|=add;front|=add
  if seen!=m:continue
  c=sum(bool(m>>u&1)!=bool(m>>v&1) for u,v in arcs)
  a=tuple(-f*(int(m>>v&1)+(n-1)*(1-c)) for v in range(K));J.append((m,a))
 def incompatible(m,l):return bool(m&l and m&~l and l&~m)
 J=[(m,a) for m,a in J if any(incompatible(m,l) for l,b in J)]
 bad=[sum(1<<j for j,(l,b) in enumerate(J) if incompatible(m,l)) for m,a in J]
 return J,bad

def poly_general(K,J,bad):
 L=len(J)
 if L<=22:
  f=np.zeros(1<<L,dtype=np.int32);f[0]=1
  for i,b in enumerate(bad):
   k=1<<i;f[k:2*k]=f[:k]*(np.bitwise_and(np.arange(k,dtype=np.int32),b)==0)
  for i in range(L):
   k=1<<i;g=f.reshape((-1,2*k));g[:,k:]-=g[:,:k]
  a=np.zeros((1<<L,K),dtype=np.int16)
  assert sum(max(map(abs,v)) for _,v in J)<32768
  for i,(_,v) in enumerate(J):
   k=1<<i;a[k:2*k]=a[:k]+v
  z=defaultdict(int)
  for row,c in zip(a[f!=0],f[f!=0]):z[tuple(map(int,row))]+=int(c)
  return {a:c for a,c in z.items() if c}
 zero=(0,)*K
 def shift(z,a,s=1):return {tuple(x+y for x,y in zip(b,a)):s*c for b,c in z.items()}
 def add(z,v):
  for a,c in v.items():z[a]=z.get(a,0)+c
  return {a:c for a,c in z.items() if c}
 def times1(z,a):return add(z.copy(),shift(z,a,-1))
 @lru_cache(None)
 def rec(m):
  m=sum(1<<i for i in range(L) if m>>i&1 and bad[i]&m)
  if not m:return {zero:1}
  i=max((i for i in range(L) if m>>i&1),key=lambda i:(bad[i]&m).bit_count())
  nei=bad[i]&m;v=J[i][1]
  a=times1(rec(m^(1<<i)),v);b=shift(rec(m&~(nei|1<<i)),v)
  for j in range(L):
   if nei>>j&1:b=times1(b,J[j][1])
  return add(a,b)
 return rec((1<<L)-1)

def cases(K):
 for i,(I,arcs,out,ind) in enumerate(cores(K)):
  for p,f,n,g in possible(I):
   sources=[v for v in range(K) if ind[v]==0]
   if len(sources)==1 and (out[sources[0]]-1)%p:continue
   yield i,I,arcs,p,f,n

def flat9(K,arcs):
 # Equality at L=9 forces all five internal vertices into distinct good hull blocks.
 U=nx.Graph(arcs);V=[v for v in U if U.degree(v)>1];leaves=[v for v in U if U.degree(v)==1]
 assert len(V)==5
 ans=set()
 for state in product((0,1,2),repeat=len(leaves)):
  z=[v for v,s in zip(leaves,state) if s==2]
  if len(z)<2:continue
  h=set()
  for v in z[1:]:h.update(nx.shortest_path(U,z[0],v))
  if not set(V)<=h:continue
  blocks={v:{v} for v in V}
  for v,s in zip(leaves,state):
   if s==0:blocks[next(iter(U[v]))].add(v)
   if s==1:blocks[v]={v}
  B=list(blocks.values());d=[sum(u in b and v not in b for u,v in arcs) for b in B]
  def walk(i,left,m):
   if i==len(B):
    rows=tuple(tuple(9*int(v in b)-a for v in range(K)) for a,b in zip(m,B))
    R,_,_,_=canonical(rows,K)
    if rays(R,K):ans.add(R)
    return
   for a in range(1+(d[i]%2),left+1,2):walk(i+1,left-a,m+[a])
  walk(0,8,[])
 return tuple(sorted(ans))

def flat3(K,arcs):
 # Equality at L=3: exactly two good blocks, mass M/3 each, even outdegree.
 U=nx.Graph(arcs);A=[]
 for m in range(1,(1<<K)-1):
  B={v for v in range(K) if m>>v&1}
  if not nx.is_connected(U.subgraph(B)):continue
  if sum(u in B and v not in B for u,v in arcs)%2:continue
  A.append((m,B))
 ans=set()
 for (m,B),(n,C) in combinations(A,2):
  if m&n:continue
  Z=set(range(K))-(B|C)
  if any(u in Z and v not in Z for u,v in arcs):continue
  zs=list(nx.connected_components(U.subgraph(Z)))
  if len(zs)<2:continue
  G=nx.Graph();G.add_nodes_from(range(len(zs)+2));part={v:i for i,b in enumerate([B,C]+zs) for v in b}
  G.add_edges_from((part[u],part[v]) for u,v in U.edges() if part[u]!=part[v]);h=set()
  for j in range(3,len(zs)+2):h.update(nx.shortest_path(G,2,j))
  if not {0,1}<=h:continue
  R=tuple(tuple(3*int(v in b)-1 for v in range(K)) for b in (B,C));ans.add(R)
 return tuple(sorted(ans))

def candidates(K,a):
 A=flat9(K,a);B=flat3(K,a);ans=set()
 for R in A:
  for S in B:
   T,_,_,_=canonical(R+S,K)
   if rays(T,K):ans.add(T)
 return tuple(sorted(ans))

def solve_proj(K,J,bad,R,p):
 _,free,N,D=canonical(R,K);r=len(free)
 JJ=[(m,tuple(sum(a[i]*N[i][j] for i in range(K)) for j in range(r))) for m,a in J]
 z=poly_general(r,JJ,bad)
 def lift(a):
  b=[0]*K
  for i,v in zip(free,a):b[i]=v
  return tuple(b)
 zz={lift(a):c for a,c in z.items()}
 s=Solver(zz,p,K,Bmult=D)
 ok=s.run(R)
 return ok,len(z),s.stats

def path_certificate(K,p):
 count=Counter();mx=0;sup=0
 for o in product((-1,1),repeat=K-3):
  o=(-1,)+o+(1,)
  if o>tuple(-s for s in o[::-1]):continue
  if sum(a==-1 and b==1 for a,b in zip(o,o[1:]))<2:continue
  z=poly(o);s=Solver(z,p,K);assert all(s.run(R) for R in lead_flats(o));count.update(s.stats);count['orientations']+=1;mx=max(mx,s.maxsky);sup=max(sup,len(z))
 print('PATH PASS',K,p,dict(count),'maxsky',mx,'maxsupport',sup,flush=True)

def branching_certificate(K):
 count=Counter();mx=0
 for i,I,a,p,f,n in cases(K):
  if I==K-2:continue
  assert I==5 and (p,f,n)==(2,1,2), (I,p,f,n)
  C=candidates(K,a);J,bad=ideals(K,a,n,f);count['orientations']+=1;count['initial_flats']+=len(C)
  if not C:count['empty']+=1
  for R in C:
   ok,L,stats=solve_proj(K,J,bad,R,p);assert ok,(a,R);count.update(stats);mx=max(mx,L)
 print('BRANCH PASS',K,dict(count),'maxsupport',mx,flush=True)

if __name__=='__main__':
 print('versions',sys.version.split()[0], 'numpy',np.__version__,'sympy',sp.__version__,'networkx',nx.__version__,flush=True)
 assert all(not possible(I) for I in range(1,5))
 for I in range(5,9):print('FIELDS',I,possible(I),flush=True)
 assert possible(5)==possible(6)==((2,1,2,1),)
 assert possible(7)==((2,1,2,1),(5,1,2,1))
 mode=sys.argv[1] if len(sys.argv)>1 else 'all'
 if mode in ('all','small'):
  path_certificate(7,2);path_certificate(8,2);branching_certificate(8)
 if mode in ('all','path9'):
  path_certificate(9,2);path_certificate(9,5)
