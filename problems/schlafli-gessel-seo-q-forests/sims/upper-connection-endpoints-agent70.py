#!/usr/bin/env python3
"""Exact polynomial replay for the upper q-Newton connection endpoint theorem."""
from itertools import combinations
from functools import lru_cache

def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 while c and not c[-1]:c.pop()
 return tuple(c)
def neg(a):return tuple(-x for x in a)
def shift(a,j):return (0,)*j+a if a else ()
def mul(a,b,cap=None):
 if not a or not b:return ()
 c=[0]*(len(a)+len(b)-1 if cap is None else min(cap+1,len(a)+len(b)-1))
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b[:max(0,len(c)-i)]):c[i+j]+=x*y
 while c and not c[-1]:c.pop()
 return tuple(c)
def xp(row):
 out=[()]*(len(row)+1)
 for i,v in enumerate(row):
  out[i]=add(out[i],shift(v,i));out[i+1]=add(out[i+1],v)
 return out
def build(d,N):
 rows=[[(1,)]]
 for n in range(N):
  prev=rows[-1];row=prev
  for _ in range(d):row=xp(row)
  for i,v in enumerate(prev):row[i]=add(row[i],neg(shift(v,d*n)))
  rows.append(row)
 return rows
def det(M):
 n=len(M);dp={0:(1,)}
 for i in range(n):
  nd={}
  for mask,a in dp.items():
   for j,b in enumerate(M[i]):
    if mask>>j&1 or not b:continue
    c=mul(a,b)
    if (mask>>(j+1)).bit_count()%2:c=neg(c)
    mask2=mask|1<<j;nd[mask2]=add(nd.get(mask2,()),c)
  dp=nd
 return dp.get((1<<n)-1,())
@lru_cache(None)
def gauss(n,k,cap):
 if not 0<=k<=n:return ()
 if k in (0,n):return (1,)
 return add(gauss(n-1,k,cap),shift(gauss(n-1,k-1,cap),n-k))[:cap+1]
def patterns(d,N):
 H=[[()] * n + [(1,)] for n in range(N+1)]
 for a in range(1,d):
  new=[]
  for n in range(N+1):
   row=[()] *((a+1)*n+1)
   for u in range(n+1):
    G=gauss(n,u,n*n)
    G=tuple(G[j//d] if j%d==0 else 0 for j in range((len(G)-1)*d+1))
    part=[mul(x,G) for x in H[u]]
    for h in range(u):
     nxt=part+[()]
     for k,x in enumerate(part):nxt[k+1]=add(nxt[k+1],shift(x,a+d*h))
     part=nxt
    for k,x in enumerate(part):row[k+n-u]=add(row[k+n-u],shift(x,a*(n-u)))
   new.append(row)
  H=new
 return H
def check(d,N,mmax):
 U=build(d,N);H=patterns(d,N)
 for n in range(N+1):
  for k in range(d*n+1):
   e=d*n*(n-1)//2-k*(k-1)//2
   x=H[n][k]
   if e<0:assert not any(x[:-e]);x=x[-e:]
   else:x=shift(x,e)
   assert U[n][k]==x,(d,n,k,U[n][k],x)
 for m in range(1,mmax+1):
  count=0
  for I in combinations(range(1,N+1),m):
   for J in combinations(range(1,d*N+1),m):
    if any(not (n<=k<=d*n) for n,k in zip(I,J)):continue
    p=det([[U[n][k] if k<len(U[n]) else () for k in J] for n in I])
    deg=sum(k*(d*n-k) for n,k in zip(I,J));val=sum(sum(j//(d-1) for j in range(d*n-k)) for n,k in zip(I,J))
    assert p and len(p)-1==deg and p[-1]==1 and p[val]==1 and not any(p[:val]),(d,I,J,p,deg,val)
    G=(1,)
    for n,k in zip(I,J):G=mul(G,gauss(d*n,k,d),d)
    for j in range(d):assert (p[deg-j] if deg>=j else 0)==(G[j] if j<len(G) else 0),(d,I,J,j)
    assert (p[deg-d] if deg>=d else 0)>=0,(d,I,J)
    count+=1
  print('PASS',d,N,m,count,flush=True)
if __name__=='__main__':
 import sys
 if len(sys.argv)>1:check(*map(int,sys.argv[1:]))
 else:
  for d,N,m in [(2,5,3),(3,5,3),(4,4,3),(5,3,3)]:check(d,N,m)
