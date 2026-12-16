"""Exact uniform-partner reconstruction. Input: output of rank1-kernels C++.
Requires Python 3.8+ and numpy. All arithmetic is integral or Fraction.
"""
from collections import Counter
from itertools import product, combinations
from functools import lru_cache
from fractions import Fraction as F
import sys
import numpy as np

V=list(product(range(5),repeat=2)); cov=V[1:]; dirs=[(0,1)]+[(1,t) for t in range(5)]
I=(1,0,0,1)
def mm(a,b):
 return ((a[0]*b[0]+a[1]*b[2])%5,(a[0]*b[1]+a[1]*b[3])%5,(a[2]*b[0]+a[3]*b[2])%5,(a[2]*b[1]+a[3]*b[3])%5)
def inv(h):return (h[3],-h[1]%5,-h[2]%5,h[0])
Q={I}
for _ in range(8):Q|={mm(q,r) for q in Q for r in [(0,1,4,0),(0,2,2,0)]}
H=[I]+[h for h in product(range(5),repeat=4) if h!=I and (h[0]*h[3]-h[1]*h[2])%5==1 and all(mm(mm(h,q),inv(h)) in Q for q in Q)]
assert len(H)==24

def affine_perm(h,a,b):return tuple(((h[0]*x+h[1]*y+a)%5)*5+(h[2]*x+h[3]*y+b)%5 for x,y in V)
P=np.array([affine_perm(h,a,b) for h in H for a,b in V],dtype=np.int64)
normalizer={tuple(s*x%5 for x in h) for s in range(1,5) for h in H}
perms=[affine_perm(h,a,b) for h in normalizer for a,b in V]
U=Counter(); units=Counter()
for l in sys.stdin:
 pu,*u=map(int,l.split());u=tuple(u);assert len(u)==25 and sum(u)==0
 U[u]+=1;units[u]+=pu
C=Counter(); CU=Counter();mapping={}
for u,n in U.items():
 if u not in mapping:
  orb={tuple(s*u[i] for i in p) for p in perms for s in (1,-1)};c=min(orb)
  for v in orb:mapping[v]=c
 c=mapping[u];C[c]+=n;CU[c]+=units[u]
print('KERNEL ORBITS',len(C),sum(C.values()),sum(CU.values()))
assert (len(C),sum(C.values()),sum(CU.values()))==(347,9217,9095)

# Cyclotomic integers in basis 1,z,z^2,z^3 (z^4=-1-z-z^2-z^3).
def coeff(a):return tuple(a[i]-a[4] for i in range(4))
def mul(a,b):
 c=[0]*5
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[(i+j)%5]+=x*y
 return coeff(c)
C5={coeff((a,b,c,d,5-a-b-c-d)) for a,b,c,d in product(range(6),repeat=4) if a+b+c+d<=5}
assert len(C5)==126
C25={tuple(5*x for x in c) for c in C5}
@lru_cache(None)
def inverse_matrix(a):
 E=[tuple(int(i==j) for i in range(4)) for j in range(4)]
 cols=[mul(a,e) for e in E]
 A=[[F(cols[j][i]) for j in range(4)]+[F(i==j) for j in range(4)] for i in range(4)]
 for i in range(4):
  p=next(j for j in range(i,4) if A[j][i]);A[p],A[i]=A[i],A[p];q=A[i][i];A[i]=[x/q for x in A[i]]
  for j in range(4):
   if j!=i:
    q=A[j][i];A[j]=[x-q*y for x,y in zip(A[j],A[i])]
 return tuple(tuple(r[4:]) for r in A)
def div(a,b):
 m=inverse_matrix(b);q=tuple(sum(x*y for x,y in zip(row,a)) for row in m)
 return None if any(x.denominator!=1 for x in q) else tuple(int(x) for x in q)
line=[[ (l[0]*x+l[1]*y)%5 for x,y in V] for l in cov]
L=[[(l[0]*x+l[1]*y)%5 for x,y in V] for l in dirs]
def getA(u):
 A=[]
 for levels in line:
  t=[0]*5
  for x,l in zip(u,levels):t[l]+=x
  a=coeff(t);assert all(x%5==0 for x in a);A.append(tuple(x//5 for x in a))
 return A
def opts(A):
 Aset=set(A);a0=next(a for a in A if any(a));out=[]
 for c in C25:
  b=div(c,a0)
  if b is None or any(mul(a,b) not in C25 for a in Aset) or sum(b)%5:continue
  t4=-sum(b)//5;raw=tuple(b[i]+t4 for i in range(4))+(t4,)
  t=(raw[0],raw[4],raw[3],raw[2],raw[1]);assert sum(t)==0
  out.append(t)
 return sorted(set(out))
def norm_reach(T,target):
 ns={sum(x*x for x in t) for t in T};possible=[{0}]
 for _ in range(6):possible.append({x+y for x in possible[-1] for y in ns if x+y<=target//5})
 return possible

def candidates(T,target,vals,possible):
 out=[];vals=set(vals)
 if target==100 and vals=={-4,1}:
  # Translate negative support to contain zero (a valid normalization).
  for S in combinations(range(1,25),4):
   k=[1]*25
   for x in (0,)+S:k[x]=-4
   out.append(k)
  return np.array(out,dtype=np.int64)
 norms={t:sum(x*x for x in t) for t in T}
 def dfs(i,r,active,k):
  if i==6:
   assert r==0
   if all(x in vals for x in k):out.append(k)
   return
  for t in T:
   q=norms[t]
   if r-q not in possible[5-i]:continue
   # Translations can independently rotate first two nonzero directions.
   if q and active<2 and t!=min(t[j:]+t[:j] for j in range(5)):continue
   dfs(i+1,r-q,active+bool(q),[x+t[y] for x,y in zip(k,L[i])])
 dfs(0,target//5,0,[0]*25)
 return np.array(out,dtype=np.int64).reshape(-1,25)
def add(a,b):return ((a//5+b//5)%5)*5+(a%5+b%5)%5
def act(h,a):return ((h[0]*(a//5)+h[1]*(a%5))%5)*5+(h[2]*(a//5)+h[3]*(a%5))%5

def classify(rows):
 for x0 in range(25):
  T={add(x,x0) for x in rows[0]}
  if all({add(x,act(h,x0)) for x in row}==T for h,row in zip(H,rows)):return 'TH'
 for l in dirs:
  L0=[5*x+y for x,y in V if (l[0]*x+l[1]*y)%5==0]
  if all(set(row)=={add(row[0],act(h,x)) for x in L0} for h,row in zip(H,rows)):return 'rightline'
 return 'other'

count=Counter()
for u,n in C.items():
 A=getA(u);T=opts(A);norm2=sum(x*x for x in u);assert 60000%norm2==0
 target=60000//norm2;assert target%5==0
 a=u[0]%5;c=pow(a,-1,5);assert all(x%5==a for x in u)
 vals=[z for z in range(-120,121) if z%5==c and all(-24<=z*x<=96 for x in u)]
 sums={0}
 for _ in range(5):sums={x+y for x in sums for y in vals}
 T=[t for t in T if all(5*x in sums for x in t) and 5*sum(x*x for x in t)<=target]
 possible=norm_reach(T,target)
 if target//5 not in possible[-1]:continue
 count['Radon-orbits']+=1;count['Radon-reps']+=n;count['Radon-units']+=CU[u]
 if not all(any(a) for a in A):continue # a zero Fourier direction permits left replacement
 count['full-orbits']+=1;count['full-reps']+=n;count['full-units']+=CU[u]
 K=candidates(T,target,vals,possible);N=len(K);count['candidates']+=N
 assert all(sum(k)==0 and sum(k*k)==target for k in K)
 Uperm=np.array(u,dtype=np.int64)[P]
 for h in range(24):
  if not len(K):break
  D=K@Uperm[h*25:(h+1)*25].T
  K=K[np.all((D==-25)|(D==100),axis=1)]
 if len(K):count['weighted-survivors']+=n;count['unit-survivors']+=CU[u]
 count['binary']+=len(K)
 for k in K:
  D=(Uperm@k).reshape(24,25);assert np.all(np.sum(D==100,axis=1)==5)
  rows=[tuple(np.where(row==100)[0].tolist()) for row in D]
  count[classify(rows)]+=1
print('TOTAL',dict(sorted(count.items())))
assert count==Counter({'Radon-orbits':39,'Radon-reps':4320,'Radon-units':4292,'full-orbits':30,'full-reps':78,'full-units':50,'candidates':127938,'weighted-survivors':74,'unit-survivors':48,'binary':66,'rightline':48,'TH':18})
