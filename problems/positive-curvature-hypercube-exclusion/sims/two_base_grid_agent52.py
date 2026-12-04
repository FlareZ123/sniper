from itertools import product, permutations
from collections import Counter, defaultdict
from math import gcd
from functools import reduce

# sparse exact polynomials in six x and six y coordinates, represented
# by ordered multisets of indices (x:0..5,y:6..11)
def add(a,b,sgn=1):
 c=a.copy()
 for k,v in b.items():
  c[k]=c.get(k,0)+sgn*v
  if not c[k]: del c[k]
 return c

def mul(a,b):
 c={}
 for k,v in a.items():
  for l,w in b.items():
   t=tuple(sorted(k+l));c[t]=c.get(t,0)+v*w
 return {k:v for k,v in c.items() if v}

def var(i):return {(i,):1}
def sub(a,b):return add(a,b,-1)
def line(a,b):
 i,j=a;k,l=b
 x,y,X,Y=var(i),var(j+6),var(k),var(l+6)
 return (sub(y,Y),sub(X,x),sub(mul(x,Y),mul(X,y)))
def det(a,b,c):
 return add(sub(mul(a[0],sub(mul(b[1],c[2]),mul(b[2],c[1]))),mul(a[1],sub(mul(b[0],c[2]),mul(b[2],c[0])))),mul(a[2],sub(mul(b[0],c[1]),mul(b[1],c[0]))))
def patterns(n=6):
 def rec(a):
  if len(a)==n:
   yield tuple(a);return
  for j in range(max(a,default=-1)+2):
   if len(a)%2 and j==a[-1]:continue
   yield from rec(a+[j])
 yield from rec([])
def canon(a):
 d={}
 return tuple(d.setdefault(x,len(d)) for x in a)
orders=[]
for p in permutations(range(3)):
 for s in product((0,1),repeat=3):
  orders.append(tuple(2*p[i]+(j^s[i]) for i in range(3) for j in range(2)))
def key(r,c):
 return min((canon(tuple(a[i] for i in p)),canon(tuple(b[i] for i in p))) for a,b in [(r,c),(c,r)] for p in orders)

if __name__=='__main__':
 ps=list(patterns()); print('row patterns',len(ps))
 reps=set();counts=Counter();exceptions=defaultdict(set)
 for r,c in product(ps,repeat=2):
  pts=list(zip(r,c)); pairs=[frozenset(pts[i:i+2]) for i in range(0,6,2)]
  if len(set(pairs))!=3:continue
  k=key(r,c)
  if k in reps:continue
  reps.add(k)
  d=det(*(line(*tuple(p)) for p in pairs))
  g=reduce(gcd,map(abs,d.values()),0)
  common=set.intersection(*(set(p) for p in pairs))
  counts[(g,bool(common))]+=1
  if not common and g!=1:exceptions[g].add(k)
 print('orbit counts',counts,'total',len(reps))
 for g,rs in exceptions.items():
  print('gcd',g,'types',len(rs))
  for r,c in sorted(rs):print(' ',list(zip(r,c)),r,c)

# Exact independent projective witnesses for all edge deletions, using GF(64)
# with modulus x^6+x+1. All inverses verified, so arithmetic is field arithmetic.
import random
class F64:
 q=64
 @staticmethod
 def add(a,b):return a^b
 @staticmethod
 def mul(a,b):
  c=0
  while b:
   if b&1:c^=a
   b>>=1;a<<=1
   if a&64:a^=67
  return c
 def __init__(self):
  self.inv={a:next(b for b in range(1,64) if self.mul(a,b)==1) for a in range(1,64)}
class Fprime:
 def __init__(self,q):
  self.q=q;self.inv={a:pow(a,-1,q) for a in range(1,q)}
 def add(self,a,b):return (a+b)%self.q
 def mul(self,a,b):return a*b%self.q

def witnesses(F,seed=521204):
 rng=random.Random(seed)
 neg=lambda x: x if F.q==64 else (-x)%F.q
 def cross(a,b):
  return tuple(F.add(F.mul(a[(i+1)%3],b[(i+2)%3]),neg(F.mul(a[(i+2)%3],b[(i+1)%3]))) for i in range(3))
 def dot(a,b):return F.add(F.add(F.mul(a[0],b[0]),F.mul(a[1],b[1])),F.mul(a[2],b[2]))
 def randvec():return tuple(rng.randrange(F.q) for _ in range(3))
 def norm(a):
  s=next((x for x in a if x),0)
  if not s:raise ValueError('zero')
  return tuple(F.mul(x,F.inv[s]) for x in a)
 I=range(3)
 C=[(i,j) for i in I for j in I if i!=j]
 D=[(i,j) for i in I for j in I if i<j]
 N=[(D[0],D[1]),(D[0],D[2])]
 A=lambda i:('A',i);B=lambda j:('B',j);X=lambda e:('X',e)
 L=lambda c:('C',c);M=lambda n:('N',n)
 edges=[]
 edges += [(A(i),'l') for i in I]+[(B(i),'m') for i in I]
 edges += [(P,L((i,j))) for i,j in C for P in [A(i),B(j)]]
 edges += [(X((i,j)),L(c)) for i,j in D for c in [(i,j),(j,i)]]
 edges += [(X(e),M(n)) for n in N for e in n]
 assert len(edges)==28 and len(set(edges))==28
 def placement(missing):
  xs=rng.sample(range(F.q),3);ys=rng.sample(range(F.q),3)
  P={A(i):(1,0,neg(xs[i])) for i in I};P.update({B(i):(0,1,neg(ys[i])) for i in I})
  Q={'l':(0,1,0),'m':(1,0,0)}
  p,q=missing
  if q in ('l','m'):P[p]=randvec()
  for i,j in C:
   a,b=A(i),B(j);l=L((i,j))
   Q[l]=cross(P[a],P[b]) if q!=l or p not in (a,b) else cross(P[b if p==a else a],randvec())
  for i,j in D:
   x=X((i,j));l,r=L((i,j)),L((j,i))
   P[x]=cross(Q[l],Q[r]) if p!=x or q not in (l,r) else cross(Q[r if q==l else l],randvec())
  for n in N:
   a,b=map(X,n);l=M(n)
   Q[l]=cross(P[a],P[b]) if q!=l or p not in (a,b) else cross(P[b if p==a else a],randvec())
  P={k:norm(v) for k,v in P.items()};Q={k:norm(v) for k,v in Q.items()}
  if len(set(P.values()))!=9 or len(set(Q.values()))!=10:raise ValueError('collision')
  assert all(dot(P[a],Q[b])==0 for a,b in edges if (a,b)!=missing)
  assert dot(P[p],Q[q])!=0, 'full forbidden Pappus instance'
  return P,Q
 attempts=[]
 for edge in edges:
  for i in range(1,2001):
   try: P,Q=placement(edge);break
   except ValueError:pass
  else:raise RuntimeError(('no witness',F.q,edge))
  attempts.append(i)
 print(f'GF({F.q}): {len(edges)} edge deletions, {len(edges)*(len(edges)-1)} retained incidences; max attempts {max(attempts)}, total {sum(attempts)}')

if __name__=='__main__':
 witnesses(F64());witnesses(Fprime(101))
