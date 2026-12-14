"""Exact polynomial arithmetic in multivariate binomial basis."""
from math import comb,factorial
from collections import defaultdict,Counter
from itertools import product, permutations,combinations
from functools import lru_cache
import pickle,time,sys
from endpoint_symbolic112 import allfamilies

@lru_cache(None)
def uni(a,b):
 return tuple((c,comb(c,a)*comb(a,a+b-c)) for c in range(max(a,b),a+b+1))
@lru_cache(None)
def powbin(a):
 if a==0:return ((0,1),)
 R=defaultdict(int)
 for i,v in powbin(a-1):
  for j,w in uni(i,1):R[j]+=v*w
 return tuple(sorted(R.items()))
@lru_cache(100000)
def multi(a,b):
 opts=[uni(i,j) for i,j in zip(a,b)]
 return tuple((tuple(x[0] for x in t),prod(x[1] for x in t)) for t in product(*opts))
def prod(L):
 x=1
 for t in L:x*=t
 return x

class P:
 __slots__=('c','n')
 def __init__(self,c,n):self.c={k:v for k,v in c.items() if v};self.n=n
 def __add__(self,b):
  if isinstance(b,int):b=P.const(b,self.n)
  R=self.c.copy()
  for k,v in b.c.items():R[k]=R.get(k,0)+v
  return P(R,self.n)
 __radd__=__add__
 def __neg__(self):return P({k:-v for k,v in self.c.items()},self.n)
 def __sub__(self,b):return self+(-b)
 def __rsub__(self,b):return -self+b
 def __mul__(self,b):
  if isinstance(b,int):return P({k:b*v for k,v in self.c.items()},self.n)
  if not self.c or not b.c:return P({},self.n)
  if len(self.c)==1 and (0,)*self.n in self.c:return b*self.c[(0,)*self.n]
  if len(b.c)==1 and (0,)*self.n in b.c:return self*b.c[(0,)*self.n]
  R=defaultdict(int)
  for a,x in self.c.items():
   for bb,y in b.c.items():
    z=x*y
    for k,v in multi(a,bb):R[k]+=z*v
  return P(R,self.n)
 __rmul__=__mul__
 def __pow__(self,r):
  z=P.const(1,self.n)
  for i in range(r):z=z*self
  return z
 def nn(self):return all(v>=0 for v in self.c.values())
 def at0(self):return self.c.get((0,)*self.n,0)
 @staticmethod
 def const(v,n):return P({(0,)*n:v},n)
 def __repr__(self):return repr(self.c)

def coeffs(f):
 # discard variables absent from this endpoint family to reduce arithmetic
 e0,t0=next(iter(f))[1:];m=len(e0);n=len(t0)
 actE=[i for i in range(m) if any(e[i] for d,e,t in f)]
 actT=[i for i in range(n) if any(t[i] for d,e,t in f)]
 R=defaultdict(lambda:defaultdict(int))
 for (d,e,t),w in f.items():
  tail=tuple(t[i] for i in actT)
  for v in product(*(powbin(e[i]) for i in actE)):
   idx=tuple(x[0] for x in v)+tail
   R[d][idx]+=w*prod(x[1] for x in v)
 N=len(actE)+len(actT);lo=min(R);hi=max(R)
 return [P(R[i],N) for i in range(lo,hi+1)],actE,actT

def hermite(a):
 d=len(a)-1;N=a[0].n;b=[P.const(1,N)]+[a[d-i]*a[d]**(i-1) for i in range(1,d+1)];s=[P.const(d,N)]
 for j in range(1,2*d-1):
  z=P.const(0,N)
  for i in range(1,min(d,j-1)+1):z-=b[i]*s[j-i]
  if j<=d:z-=j*b[j]
  s.append(z)
 return [[s[i+j] for j in range(d)] for i in range(d)]

def det(M):
 n=len(M)
 if n==1:return M[0][0]
 if n==2:return M[0][0]*M[1][1]-M[0][1]*M[1][0]
 R=0
 for j in range(n):R+=(-1)**j*M[0][j]*det([[M[i][k] for k in range(n) if k!=j] for i in range(1,n)])
 return R

def criterion(a):
 d=len(a)-1
 if d<=1:return True,[],None
 H=hermite(a)
 leading=[]
 for k in range(2,d+1):
  p=det([row[:k] for row in H[:k]]);leading.append(p)
 if all(p.nn() and p.at0()>0 for p in leading[:-1]) and leading[-1].nn():return True,leading,'leading'
 # fallback all principal minors
 if all(det([[H[i][j] for j in S] for i in S]).nn() for k in range(1,d+1) for S in combinations(range(d),k)):return True,leading,'all'
 # alternatively characteristic coefficients of real symmetric H
 E=[]
 for k in range(1,d+1):E.append(sum(det([[H[i][j] for j in S] for i in S]) for S in combinations(range(d),k)))
 if all(p.nn() for p in E):return True,leading,'sums'
 return False,leading,E

