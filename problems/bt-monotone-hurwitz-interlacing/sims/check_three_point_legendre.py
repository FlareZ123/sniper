"""Independent exact regression for the genus-zero three-point formula.
Proof for all sizes is analytic, not inferred from this finite test.
Usage: python check_three_point_legendre.py [max size, default 24].
"""
from functools import lru_cache
from math import comb, prod
import sys

def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 while len(c)>1 and not c[-1]:c.pop()
 return tuple(c)
def scale(a,s):return tuple(v*s for v in a)
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  for j,w in enumerate(b):c[i+j]+=v*w
 return tuple(c)

@lru_cache(None)
def F(mu):
 if mu==(1,):return (1,)
 m=mu[-1];rest=mu[:-1];ans=(0,)
 for i,s in enumerate(rest):ans=add(ans,scale(F(tuple(sorted((m+s,)+rest[:i]+rest[i+1:]))),s))
 for a in range(1,m):
  b=m-a
  for mask in range(1<<len(rest)):
   I=tuple(s for i,s in enumerate(rest) if mask>>i&1)
   J=tuple(s for i,s in enumerate(rest) if not(mask>>i&1))
   ans=add(ans,mul(F(tuple(sorted((a,)+I))),F(tuple(sorted((b,)+J)))))
 if m>1:ans=add(ans,mul((-1,1),F(tuple(sorted((m-1,)+rest)))))
 return ans

@lru_cache(None)
def stable_factor(n):
 c=[0]*(2*n+1)
 for j in range(n+1):c[2*j]=comb(n,j)**2
 for j in range(n):c[2*j+1]=comb(n,j)*comb(n,j+1)
 return tuple(c)

def formula(mu):
 p=(1,4,6,4,1)
 for k in mu:p=mul(p,stable_factor(k-1))
 return (0,)+scale(p[1::2],prod(mu))

if __name__=='__main__':
 M=int(sys.argv[1]) if len(sys.argv)>1 else 24
 count=0
 for d in range(3,M+1):
  for a in range(1,d//3+1):
   for b in range(a,(d-a)//2+1):
    mu=(a,b,d-a-b)
    assert F(mu)==formula(mu),(mu,F(mu),formula(mu))
    count+=1
 print('PASS genus-zero three-point residue/Legendre formula:',count,'profiles through size',M)
