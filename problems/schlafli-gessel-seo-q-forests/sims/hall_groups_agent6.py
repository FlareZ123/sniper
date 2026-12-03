#!/usr/bin/env python3
from itertools import combinations
from functools import lru_cache
from math import factorial
from collections import Counter
import sys

def compositions(e,k):
 if k==1:
  yield (e,);return
 for j in range(e+1):
  for z in compositions(e-j,k-1):yield (j,)+z

def patterns(e):
 for k in range(1,2*e+2):
  for ds in compositions(e,k):
   def rec(a):
    if len(a)==k:
     bs=tuple(a[i]+1+ds[i] for i in range(k))
     if any(x>y for x,y in zip(bs,bs[1:])):return
     if bs[-1]+1<k:return
     if sum(t*(t-1)//2 for t in Counter(a).values())>e:return
     yield tuple(a),bs
    else:
     for d in range(ds[len(a)-1]+1):yield from rec(a+[a[-1]+d])
   yield from rec([0])

def allocs(a,b,e):
 k=len(a)
 counts=Counter(b)
 def rec(ls):
  i=len(ls)
  if i==k:yield tuple(ls);return
  for x in sorted(counts):
   l=x-a[i]
   if not counts[x] or not 1<=l<=e+1:continue
   if i and a[i]==a[i-1] and ls[-1]>=l:continue
   counts[x]-=1;yield from rec(ls+[l]);counts[x]+=1
 yield from rec([])

@lru_cache(None)
def qb(n,k,q):
 if k<0 or k>n:return 0
 if k==0 or k==n:return 1
 return qb(n-1,k,q)+q**(n-k)*qb(n-1,k-1,q)

def det(A):
 A=[list(row) for row in A];n=len(A);prev=1;sign=1
 for k in range(n-1):
  if A[k][k]==0:
   i=next((i for i in range(k+1,n) if A[i][k]),None)
   if i is None:return 0
   A[k],A[i]=A[i],A[k];sign=-sign
  pivot=A[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    x=A[i][j]*pivot-A[i][k]*A[k][j];assert x%prev==0
    A[i][j]=x//prev
  prev=pivot
 return sign*A[-1][-1]

def unpack(z,w):
 if z==0:return []
 sign=1 if z>0 else -1;z*=sign;base=1<<w;half=base>>1;mask=base-1;a=[]
 while z:
  x=z&mask;z>>=w
  if x>=half:x-=base;z+=1
  a.append(sign*x)
 return a

def positive(z,w):
 if z<0:return False
 a=unpack(z,w)
 def peel(a):
  a=a[:]
  for j in range(len(a)):
   if min(a[j:])>=0:return True
   for i in range(len(a)-1,j,-1):a[i-1]+=a[i]
   if a[j]<0:return False
  return True
 t=0
 while t<len(a) and not a[t]:t+=1
 if t and peel(a[t:]):return True
 return peel(a)

def check(a,b,e):
 k=len(a);ls=list(allocs(a,b,e));L=k+e
 if not ls:return 0,0,0
 if all(all(a[i]+l[i]<=a[i+1]+l[i+1] for i in range(k-1)) for l in ls):return 0,0,0
 rows=list(combinations(range(b[-1]+1),k))
 rows=[u for u in rows if all(a[i]<=u[i]<=b[i] for i in range(k))]
 N=e+1+L+max(a)
 bound=len(ls)*factorial(k)**2*2**(2*L+k*N+L+1)*3**(k*(e+1))
 w=((bound.bit_length()+2+63)//64)*64;q=1<<w
 D=[]
 for l in ls:
  D.append([det([[q**(d*(d-1)//2)*qb(l[i],d,q) if 0<=d<=l[i] else 0 for i,d in enumerate([v-a[i] for i in range(k)])] for v in u]) for u in rows])
 def weights(n):
  z=[];valid=[l for l in ls if all(l[i]<=n+a[i] for i in range(k))]
  M=[min(n+a[i],e+1) for i in range(k)]
  for l in ls:
   if l not in valid:z.append([]);continue
   f=1
   for i in range(k):f*=qb(n+a[i],l[i],q)
   z0=[f]
   for i in range(k):
    for h in range(l[i],M[i]):
     zz=[0]+z0[:]
     for j in range(len(z0)):zz[j+1]*=q**h-1;zz[j]+=z0[j]
     z0=zz
   z.append(z0)
  return z
 weights_all=[weights(n) for n in range(N-max(a)+1)]
 tests=0;bad=0;count=0
 for i,u in enumerate(rows):
  for j in range(i,len(rows)):
   v=rows[j];d=[D[t][i]*D[t][j] for t in range(len(ls))]
   if not any(d):continue
   count+=1
   vals=[]
   for n,W in enumerate(weights_all):
    P=[0]*(k*(e+1)-L+1)
    for t,wt in enumerate(W):
     if d[t]:
      for h,x in enumerate(wt):P[h]+=d[t]*x
    vals.append(P)
   for n in range(e+1):
    for h,x in enumerate(vals[n]):
     tests+=1
     if not positive(x,w):
      print('FAIL small',a,b,u,v,n,h,ls,flush=True);return count,tests,1
   for h in range(len(vals[-1])):
    x=[P[h] for P in vals[e+1:e+1+L+1]]
    assert len(x)==L+1
    for d0 in range(L+1):
     tests+=1
     if not positive(x[0],w):
      print('FAIL transform',a,b,u,v,d0,h,ls,flush=True);return count,tests,1
     x=[x[i+1]-(x[i]<<(w*d0)) for i in range(len(x)-1)]
 return count,tests,bad

if __name__=='__main__':
 e=int(sys.argv[1]) if len(sys.argv)>1 else 3
 num=rows=tests=bad=0;nonchain=0
 for a,b in patterns(e):
  num+=1
  c,t,f=check(a,b,e);rows+=c;tests+=t;bad+=f;nonchain+=bool(t)
  if f and len(sys.argv)>2 and sys.argv[2]=='stop':break
 print('excess',e,'patterns',num,'nonchain',nonchain,'row pairs',rows,'tests',tests,'failed',bad,flush=True)
 if bad:sys.exit(1)
