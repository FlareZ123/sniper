#!/usr/bin/env python3
"""Exact omitted-index and rational Taylor replay for upper-connection bands."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb
from functools import lru_cache

@lru_cache(None)
def ratio(H,e,A,R=5):
 c=[F(1)]
 for m in range(1,R+1):
  c.append(F(comb(H-1,m),m+1)-sum(c[m-j]*F(comb(e-1,j),j+1) for j in range(1,m+1)))
 return tuple(sum(comb(A,j)*c[m-j] for j in range(min(A,m)+1)) for m in range(R+1))
def mul(a,b,R=5):
 return tuple(sum(a[i]*b[m-i] for i in range(m+1)) for m in range(R+1))
def check(D=6,N=6):
 count=0
 for d in range(3,D+1):
  L=d-1
  def ae(j):return j+(j-1)//L
  for n in range(1,N+1):
   M=L*n
   for k in range(n,d*n+1):
    t=d*n-k;m=k-n
    for ds in combinations_with_replacement(range(t//d+1),m):
     moves={M-j-d*delta for j,delta in enumerate(ds)}
     omit=[i for i in range(1,M+1) if i not in moves]
     assert len(omit)==t and all(1<=x<=M for x in moves)
     exps=[d*(n-delta)-ae(j+1+delta) for j,delta in enumerate(ds)]
     assert set(exps)=={ae(i) for i in moves}
     A=d*n*(n-1)//2-k*(k-1)//2+sum(ae(j+1+delta) for j,delta in enumerate(ds))
     assert A==sum((o-1)//L for o in omit)
     deg=A+sum(range(k+1,d*n+1))-sum(ae(o) for o in omit)
     assert deg==k*t-d*sum(ds)>=n*t
     c=(F(1),)+(F(0),)*5
     for j,o in enumerate(omit,1):
      H=k+j;e=ae(o);a=(o-1)//L
      assert H>=e
      c=mul(c,ratio(H,e,a))
     assert all(x>=0 for x in c),(d,n,k,omit,c)
     if t%d:assert not omit or omit[0]==1
     count+=1
 print('PASS omitted-index / six exact rational Taylor coefficients:',count)
if __name__=='__main__':check()
