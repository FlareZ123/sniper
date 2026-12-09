"""Exact checks for all-gap run model and leaf-run/Narayana formula."""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb
import argparse

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def leaf_formula(n,k):
 if n==0:return int(k==0)
 ans=0
 for d in range(n-k):
  inner=sum((C(d,j+1)*C(d,j)//d if d else int(j==0))*C(2*d-j,k-j) for j in range(min(k,d)+1))
  ans+=C(n-d-1,k)*inner
 return ans

@lru_cache(None)
def av132(n):
 if not n:return [()]
 return [tuple(x+n-1-i for x in a)+(n,)+b for i in range(n) for a in av132(i) for b in av132(n-1-i)]

def check(max_lc):
 for n in range(10):
  c=Counter(sum(x-y>1 for x,y in zip(p,p[1:])) for p in av132(n))
  assert all(c[k]==leaf_formula(n,k) for k in range(n+1)),(n,c)
 print('leaf formula: all 132-avoiders n=0..9')
 for n in range(1,14):
  words=list(product((0,1),repeat=n-1))
  for r in range(1,n+1):
   cc=Counter(sum(w[i-r:i]==(0,)*r and w[i]==1 for i in range(r,n)) for w in (v+(1,) for v in words))
   for k in range(n+1):
    lhs=sum(a*C(j,k) for j,a in cc.items())*2**((r+1)*k)
    rhs=2**(n-1)*(C(n-r*k,k)+C(n-r*k-1,k-1)) if k else 2**(n-1)
    assert lhs==rhs,(n,r,k,lhs,rhs)
  c=Counter(sum(w[i:i+2]==(1,0) for i in range(n-1))+sum(w[i:i+3]==(0,1,1) for i in range(n-2)) for w in (v+(1,) for v in words))
  assert all(c[k]==sum(C(r,k+2-r)*C(n-r,k) for r in range(1,n+1)) for k in range(n+1))
 print('run and exceptional formulas: all binary words ending 1 n<=13')
 def add(*ps):
  c=Counter()
  for p,s,m in ps:
   for i,a in p.items():c[i+s]+=m*a
  return {i:a for i,a in c.items() if a}
 P=[{0:1},{0:1},{0:2}]
 for n in range(3,max_lc+1):
  a=add((P[-1],0,2),(P[-2],0,-1),(P[-2],1,1),(P[-3],1,-1),(P[-3],2,1))
  if n==3:a=add((a,0,1),({0:-1,1:2,2:-1},0,1))
  vals=[a.get(k,0) for k in range(max(a)+1)]
  assert all(v>=0 for v in vals)
  assert all(vals[k]**2>=vals[k-1]*vals[k+1] for k in range(1,len(vals)-1)),n
  if n in [10,100,1000,2000,3000]:print('log-concavity passed n=',n,flush=True)
  P.append(a);P=P[-3:]
 print('exceptional exact log-concavity checked through',max_lc)

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--max-lc',type=int,default=3000);check(p.parse_args().max_lc)
