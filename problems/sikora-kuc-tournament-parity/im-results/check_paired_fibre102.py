#!/usr/bin/env python3
"""Exact checks of the Eulerian symmetric-kernel realization."""
from itertools import combinations
import random


def rank(rows):
 p={}
 for x in rows:
  while x:
   i=x.bit_length()-1
   if i in p:x^=p[i]
   else:p[i]=x;break
 return len(p)

def diag(A,e):return [r^(((e>>i)&1)<<i) for i,r in enumerate(A)]
def mul(A,x):return sum(((r&x).bit_count()%2)<<i for i,r in enumerate(A))
def tournament(m,rng):
 A=[0]*m
 for i,j in combinations(range(m),2):
  if rng.randrange(2):A[i]|=1<<j
  else:A[j]|=1<<i
 return A

def equalize(A):
 m=len(A);full=(1<<m)-1;c=(m-1)//2%2;s=mul(A,full)^(full if c else 0)
 A=[r^(full^s if (s>>i)&1 else s) for i,r in enumerate(A)]
 assert mul(A,full)==(full if c else 0)
 return A

def eulerian(m,rng):
 # Arbitrary even-degree graph on odd m; last vertex completes degrees.
 S=[0]*m
 for i,j in combinations(range(m-1),2):
  if rng.randrange(2):S[i]|=1<<j;S[j]|=1<<i
 for i in range(m-1):
  if S[i].bit_count()%2:S[i]|=1<<(m-1);S[-1]|=1<<i
 assert all(r.bit_count()%2==0 for r in S)
 return S

def realization(A,S):
 m=len(A);full=(1<<m)-1;c=(m-1)//2%2
 H=[a^s for a,s in zip(A,S)]
 assert mul(H,full)==(full if c else 0)
 # Determinant squarefree top monomial ensures this search succeeds.
 q=next(q for q in range(1<<m) if rank(diag(H,q))==m)
 Q=diag(H,q);P=diag(H,full^q)
 T=[a|(p<<m) for a,p in zip(A,P)]+[q0|(h<<m) for q0,h in zip(Q,H)]
 for i,j in combinations(range(2*m),2):assert ((T[i]>>j)^(T[j]>>i))&1
 dg=mul(Q,full);assert dg==q^(full if c else 0)
 return T,q,dg

def symplectic(m,r,rng):
 a=[rng.randrange(1<<r) for _ in range(m-1)];last=0
 for x in a:last^=x
 a.append(last);half=r//2;mask=(1<<half)-1
 Ja=[(x>>half)|((x&mask)<<half) for x in a]
 S=[sum((((y&x).bit_count()%2)<<j) for j,x in enumerate(a)) for y in Ja]
 assert rank(S)<=r and all(s.bit_count()%2==0 and not(s>>i&1) for i,s in enumerate(S))
 return S

def main():
 rng=random.Random(102214);hosts=diagonals=sols=0
 for m in (1,3,5,7):
  full=(1<<m)-1;c=(m-1)//2%2
  for _ in range(40 if m<7 else 5):
   A=equalize(tournament(m,rng));S=eulerian(m,rng);T,q,dg=realization(A,S);hosts+=1
   ds=range(1<<m) if m<7 else rng.sample(range(1<<m),10)
   for da in ds:
    d=da|(dg<<m);B=diag(T,d^(((1<<(2*m))-1) if c else 0));e=full^q^da^(full if c else 0);C=diag(S,e)
    expected={ (full^v)|(v<<m) for v in range(1<<m) if mul(C,v)==0 }
    actual={x for x in range(1<<(2*m)) if mul(B,x)==d}
    assert actual==expected and all(x.bit_count()==m for x in actual)
    assert len(actual)==1<<(m-rank(C));diagonals+=1;sols+=len(actual)
 print('literal PASS',hosts,'hosts',diagonals,'diagonals',sols,'solutions')
 # A concrete high-distance (up to the certified threshold) low-rank graph.
 m=201;r=50;S=symplectic(m,r,rng);full=(1<<m)-1
 for k in (1,2):
  for U in combinations(range(m),k):
   v=sum(1<<i for i in U);assert mul(S,v)&(full^v)
 for _ in range(50):
  e=rng.randrange(1<<m);d=m-rank(diag(S,e));assert d>=m-e.bit_count()-r
 print('large certificate PASS',m,'vertices','rank',rank(S),'all supports <= 2 excluded','50 diagonal dimension checks')
if __name__=='__main__':main()
