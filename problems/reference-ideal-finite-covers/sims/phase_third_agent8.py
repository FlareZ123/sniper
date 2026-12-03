#!/usr/bin/env python3
"""Exact checks of the phase-collision third coefficient and rigidity."""
from fractions import Fraction
from functools import lru_cache
from itertools import product, combinations, combinations_with_replacement
from math import comb
from random import Random

def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 return c

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  for j,w in enumerate(b):c[i+j]+=v*w
 return c

def trim(a):
 while len(a)>1 and a[-1]==0:a.pop()
 return a

def K(N,a,b):return min(a,b)*(N-max(a,b))

def gp(N,A):
 A=sorted(x for x in A if x);c=sum(N-a for a in A);vals=[c]
 for a in A:c+=2*a-N;vals.append(c)
 p=[0]*(max(vals)+N+1)
 for c in vals:p[c]+=1;p[c+N]-=1
 for c in (vals[0],vals[-1]):p[c+N]+=1
 return trim(p)

@lru_cache(None)
def group_q(N,g,A):
 assert g>=1
 p=[0]
 for b in product(range(N),repeat=g):p=add(p,gp(N,A+b))
 p=trim(p);q=[0]*max(1,len(p)-N+1)
 for i in range(len(q)):
  q[i]=p[i]
  for j in range(N):p[i+j]-=q[i]
 assert not any(p)
 assert len(trim(q))-1<=(g+len(A))*(N-1)+1
 return tuple(q)

@lru_cache(None)
def numerator(N,n,fs):
 out=[0];k=len(n)
 for a in product(range(N),repeat=len(fs)):
  A=[[] for _ in range(k)]
  for x,f in zip(a,fs):
   if x:A[f[x-1]].append(x)
  p=[1]
  for j,g in enumerate(n):p=mul(p,group_q(N,g,tuple(sorted(A[j]))))
  out=add(out,p)
 return tuple(trim(out))

def collision(N,fs):
 return sum(K(N,a,b) for i,j in combinations(range(len(fs)),2) for a,b in product(range(1,N),repeat=2) if fs[i][a-1]==fs[j][b-1])

def check_case(N,n,fs,check_radii=False):
 k=len(n);w=sum(n)+len(fs);q,r=divmod(w,k);M=(k-r)*comb(q,2)+r*comb(q+1,2)
 allfs=tuple((j,)*(N-1) for j,g in enumerate(n) for _ in range(g))+tuple(fs)
 S=collision(N,allfs);S0=M*N*N*(N*N-1)//12
 assert S>=S0
 P=numerator(N,n,tuple(fs));L=2**k*N**(w-k)
 assert sum(P)==L
 assert -sum(i*x for i,x in enumerate(P))==Fraction(-L*k,2)
 third=Fraction(comb(k,2),4)-Fraction((w-k)*(N*N-1),12)-Fraction(S,N*N)
 assert sum(comb(i,2)*x for i,x in enumerate(P))==L*third
 bn=tuple(q+(j<r) for j in range(k));B=numerator(N,bn,())
 if S==S0:
  for f in product(*(sorted(set(f)) for f in allfs)):
   assert all(f.count(j) in (q,q+1) for j in range(k))
  assert P==B
 else:
  assert sum(comb(i,2)*x for i,x in enumerate(B))-sum(comb(i,2)*x for i,x in enumerate(P))==Fraction(L*(S-S0),N*N)>0
 D=w*(N-1)+k
 if check_radii:
  def coeff(p,R):return sum(x*comb(R-i+k,k) for i,x in enumerate(p) if i<=R)
  for R in range(D+5):
   if coeff(P,R)>coeff(B,R):return S==S0,False
 return S==S0,True

def check():
 nk=0
 for N in range(2,31):
  for a,b in product(range(N),repeat=2):
   assert K(N,a,b)==sum(Fraction(N*(N-a)*(N-b),(N-t)*(N-t+1)) for t in range(1,min(a,b)+1))
   nk+=1
 ncase=eq=allrad=0
 for N in range(2,6):
  for n,m in [((1,1),2),((1,2),1),((1,1),3),((1,2),2),((1,3),1),((1,1,1),2),((1,2,1),1)]:
   for fs in combinations_with_replacement(list(product(range(len(n)),repeat=N-1)),m):
    z,ok=check_case(N,n,fs,True);eq+=z;ncase+=1;allrad+=ok
 rng=Random(20261203)
 for _ in range(100):
  N=rng.randrange(2,9);k=rng.randrange(2,5);n=(1,)*k;m=rng.randrange(1,4)
  fs=tuple(tuple(rng.randrange(k) for _ in range(N-1)) for _ in range(m))
  z,ok=check_case(N,n,fs,True);eq+=z;ncase+=1;allrad+=ok
 print('PASS kernel',nk,'identities; phase models',ncase,'including',eq,'exact equality cases;',allrad,'passed additional finite-radius comparison')
if __name__=='__main__':check()
