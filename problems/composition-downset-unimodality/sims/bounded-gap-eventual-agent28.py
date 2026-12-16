#!/usr/bin/env python3
"""Exact polynomial regressions for bounded maximum-gap composition families."""
from collections import Counter
from fractions import Fraction
from itertools import product
import random, math, sys

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  if v:
   for j,w in enumerate(b):
    if w:c[i+j]+=v*w
 return c

def rank_poly(w):
 """Independent greedy first-embedding suffix DP."""
 n=len(w); f=[[1] for _ in range(n+1)]; nxt={}
 for i in range(n-1,-1,-1):
  for a in range(1,w[i]+1):nxt[a]=i
  a=[1]+[0]*sum(w[i:])
  for j,k in nxt.items():
   for t,v in enumerate(f[k+1]):a[j+t]+=v
  f[i]=a
 return f[0]

def defect(f,m):
 b=[0]*(len(f)+m);b[0]=1
 for n,v in enumerate(f):
  b[n]-=v
  for j in range(1,m+1):b[n+j]+=v
 lo=next(i for i,v in enumerate(b) if v)
 assert lo>=1 and all(v>0 for v in b[lo:]) and len(b)-lo>=2
 return b

def literal(w):
 s={()}
 for a in w:s|={u+(b,) for u in s for b in range(1,a+1)}
 c=Counter(map(sum,s));return [c[i] for i in range(sum(w)+1)]

def division(p,m):
 f=[];window=0
 for n,b in enumerate(p):
  v=(n==0)+window-b;f.append(v);window+=v
  if n>=m:window-=f[n-m]
 assert all(v>=0 for v in f) and all(v==0 for v in f[-m:])
 return f[:-m]

def uni(f):
 p=f.index(max(f));return all(a<=b for a,b in zip(f[:p],f[1:p+1])) and all(a>=b for a,b in zip(f[p:],f[p+1:]))

def stats(b):
 s=sum(b);mu=Fraction(sum(i*v for i,v in enumerate(b)),s)
 v=Fraction(sum(i*i*x for i,x in enumerate(b)),s)-mu*mu
 k3=Fraction(sum(i**3*x for i,x in enumerate(b)),s)-3*mu*(v+mu*mu)+2*mu**3
 return mu,v,k3

def check(m,blocks,small=False):
 types={w:defect(rank_poly(w),m) for w in set(blocks)}
 p=[1];g=[0];q=[1]
 for w in blocks:
  # F_N = sum_i F_i product_{j<i} B_j, checked independently of division.
  term=mul(q,rank_poly(w));g += [0]*max(0,len(term)-len(g))
  for i,t in enumerate(term):g[i]+=t
  q=mul(q,types[w])
 f=division(q,m);assert f==g
 if small:
  host=tuple(x for i,w in enumerate(blocks) for x in ((m,) if i else ())+w)
  assert f==rank_poly(host)
  if sum(host)<=13:assert f==literal(host)
 assert uni(f),(m,blocks,f)
 t=[stats(types[w]) for w in blocks];mu=sum(z[0] for z in t);v=sum(z[1] for z in t);k3=sum(z[2] for z in t)
 eta=-Fraction(m*(m+1),2*(m-1));centre=mu+eta-k3/(2*v)
 modes=[i for i,x in enumerate(f) if x==max(f)]
 return len(f),max(abs(float(i-centre)) for i in modes)

def main(seed=280612):
 rng=random.Random(seed);total=0;worst=0;smalln=0;large=0;coeffs=0
 for m in range(2,7):
  bs=[()]+[(a,) for a in range(1,m)]+[(a,b) for a,b in product(range(1,m),repeat=2)]
  # Enumerate unordered multisets of three blocks from the lower alphabet.
  from itertools import combinations_with_replacement
  for blocks in combinations_with_replacement(bs,3):
   n,w=check(m,blocks,True);total+=1;coeffs+=n;smalln+=1;worst=max(worst,w)
  for _ in range(35):
   N=rng.randrange(20,101);types=tuple(tuple(rng.randrange(1,m) for _ in range(rng.randrange(0,8))) for _ in range(rng.randrange(1,7)))
   blocks=tuple(rng.choice(types) for _ in range(N))
   n,w=check(m,blocks);total+=1;coeffs+=n;large+=1;worst=max(worst,w)
  print('m',m,'small',smalln,'large',large,'coefficients',coeffs,'largest mode error',round(worst,6),flush=True)
 print('PASS',total,'exact rank vectors',flush=True)

if __name__=='__main__':main()
