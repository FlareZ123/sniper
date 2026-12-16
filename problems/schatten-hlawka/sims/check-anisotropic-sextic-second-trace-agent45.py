#!/usr/bin/env python3
"""Exact verification of the anisotropic sextic trace certificate."""
from fractions import Fraction as F
from itertools import product
from math import lcm
from pathlib import Path
import json
DATA=Path(__file__).with_name('anisotropic-sextic-second-trace-certificate-agent45.json')
def canon(w):return min(v[i:]+v[:i] for v in (w,w[::-1]) for i in range(len(w)))
def positive_definite(matrix):
 a=[r[:] for r in matrix];n=len(a);prev=1
 for k in range(n):
  pivot=a[k][k];assert pivot>0,('Nonpositive leading minor',k)
  for i in range(k+1,n):
   for j in range(i,n):
    q,r=divmod(pivot*a[i][j]-a[i][k]*a[j][k],prev)
    assert r==0
    a[i][j]=a[j][i]=q
  prev=pivot

def verify():
 d=json.loads(DATA.read_text());alpha=tuple(map(F,d['alpha']));beta=tuple(map(F,d['beta']));g=tuple(map(F,d['gram_upper']))
 assert len(alpha)==4 and len(beta)==3 and len(g)==378
 assert all(v>0 for v in alpha+beta)
 W=list(product(range(3),repeat=3));words=list(product(range(3),repeat=6));classes=sorted({canon(w) for w in words});assert len(classes)==92
 cid={w:i for i,w in enumerate(classes)};lhs=[F(0)]*92;rhs=[F(0)]*92;G=[[F(0)]*27 for _ in range(27)]
 k=0
 for i in range(27):
  for j in range(i,27):
   G[i][j]=G[j][i]=g[k]
   lhs[cid[canon(W[i][::-1]+W[j])]]+=(1 if i==j else 2)*g[k];k+=1
 pairsets=({0,1},{0,2},{1,2})
 for w in words:
  letters=set(w);coef=alpha[3]
  if len(letters)==1:coef+=alpha[next(iter(letters))]
  coef-=sum(beta[j] for j in range(3) if letters<=pairsets[j])
  rhs[cid[canon(w)]]+=coef
 assert lhs==rhs
 den=lcm(*(x.denominator for x in g))
 positive_definite([[int(x*den) for x in row] for row in G])
 return alpha,beta
if __name__=='__main__':
 verify();print('PASS: second anisotropic trace identity, 92 cyclic classes, 27 positive Bareiss pivots')
