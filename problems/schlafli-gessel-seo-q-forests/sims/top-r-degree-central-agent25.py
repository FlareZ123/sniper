#!/usr/bin/env python3
"""Exact replay of the central K upper-r-degree band theorem.
Uses balanced integer coefficient packing; no floating point or symbolic CAS.
"""
from itertools import combinations, permutations
from math import factorial
from random import Random
import argparse

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b):
    if y:c[i+j]+=x*y
 return c

def entries(n,q):
 pw=[1]
 for _ in range(4*n*n+1):pw.append(pw[-1]*q)
 G=[[1]]
 for u in range(1,n+1):G.append([1]+[G[u-1][l-1]+pw[l]*G[u-1][l] for l in range(1,u)]+[1])
 g=[1]
 for h in range(1,n+1):g.append(g[-1]*pw[h-1]*(pw[h]-1))
 K=[[[0]*(u+1) for v in range(n+1)] for u in range(n+1)]
 for u in range(n+1):
  for l in range(u+1):
   cutoff=[1]
   for h in range(l,u):cutoff=mul(cutoff,[1,pw[h]-1])
   for h in range(min(l,u-l)+1):
    w=G[u][l]*pw[l*(l-1)//2]*G[l][h]*G[u-l][h]*g[h]
    for t in range(l+1):
     v=u-h+t
     if v>n:continue
     z=w*G[l][t]*pw[(u-h)*(l-t)]
     for j,c in enumerate(cutoff):K[u][v][l+j]+=z*c
 return K

def support(u,v,b):return max(u,v)<=2*min(u,v) and abs(u-v)<=b<=u

def degree(u,v,b):return (u+v)*b-b*(b+1)//2+u*v-v*v

def expected(U,V,b):
 if any(max(u,v)>2*min(u,v) for u,v in zip(U,V)):return None
 if b<sum(abs(u-v) for u,v in zip(U,V)) or b>sum(U):return None
 L=list(V);R=[2*min(u,v) for u,v in zip(U,V)];S=sum(U)+sum(V)-b
 for h in range(min(L)-1,max(R)+1):
  x=[max(l,min(h,r)) for l,r in zip(L,R)]
  y=[max(l,min(h+1,r)) for l,r in zip(L,R)]
  if sum(x)<=S<=sum(y):
   from math import comb
   d=S-sum(x);cnt=comb(sum(y)-sum(x),d)
   cost=sum(t*t for t in x)+d*(2*h+1)
   top=(sum(u*u+4*u*v-v*v for u,v in zip(U,V))-b-cost)//2
   return top,cnt
 raise AssertionError((U,V,b))

def coeffs(x,w):
 base=1<<w;mask=base-1;a=[]
 while x:
  d=x&mask
  if d>=base//2:d-=base
  a.append(d);x=(x-d)//base
 return a

def det(K,U,V):
 out=[0]*(sum(U)+1);m=len(U)
 for p in permutations(range(m)):
  z=[1];sgn=(-1)**sum(p[i]>p[j] for i in range(m) for j in range(i+1,m))
  for u,j in zip(U,p):
   z=mul(z,K[u][V[j]])
   if not any(z):break
  for d,x in enumerate(z):out[d]+=sgn*x
 return out

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--n',type=int,default=8);ap.add_argument('--order',type=int,default=4);ap.add_argument('--sample',type=int,default=160);args=ap.parse_args()
 n=args.n;mmax=args.order
 M=max(sum(c) for r in entries(n,2) for c in r)
 w=(factorial(mmax)*max(1,M)**mmax).bit_length()+2
 K=entries(n,1+(1<<w));entry_count=0
 for u in range(n+1):
  for v in range(n+1):
   for b,x in enumerate(K[u][v]):
    if not support(u,v,b):assert x==0,(u,v,b);continue
    d=degree(u,v,b)
    assert x>0 and (x.bit_length()-1)//w==d and x>>(w*d)==1,(u,v,b,d)
    entry_count+=1
 print('entry degrees and leading coefficients',entry_count,flush=True)
 rng=Random(20261202);count=nc=nt=0
 for m in range(1,mmax+1):
  lists=list(combinations(range(n+1),m));allpairs=[(U,V) for U in lists for V in lists]
  pairs=allpairs if m<=2 else rng.sample(allpairs,min(args.sample,len(allpairs)))
  for U,V in pairs:
   gamma=min((U[i+1]-U[i])*(V[j+1]-V[j]) for i in range(m-1) for j in range(m-1)) if m>1 else 0
   for b,x in enumerate(det(K,U,V)):
    exp=expected(U,V,b)
    if exp is None:assert x==0,(U,V,b,x);continue
    d,c=exp
    ds=coeffs(x,w)
    assert len(ds)==d+1 and ds[-1]==c,(U,V,b,exp,ds[-5:])
    assert all(t>=0 for t in ds[max(0,d-2*gamma):]),(U,V,b,ds[-2*gamma-1:])
    nc+=1;nt+=min(2*gamma+1,d+1)
   count+=1
  print('order',m,'minor count so far',count,'nonzero B slices',nc,'top coefficients',nt,flush=True)
 print('PASS',entry_count,count,nc,nt)
if __name__=='__main__':main()
