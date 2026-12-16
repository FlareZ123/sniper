"""Exact dominant-cycle diagnostics (Python 3, standard library only)."""
from itertools import permutations
from random import Random
import sys

def partitions(n,mi=1):
 if n==0:yield ()
 for w in range(mi,n+1):
  for ls in partitions(n-w,w):yield (w,)+ls

def subset_sums(ls):
 s={0}
 for w in ls:s|={x+w for x in s}
 return s

def precompute(ls,b,deficiency=2):
 n=sum(ls);target=n-deficiency-1
 B=[];offset=0
 for L in ls:
  B.extend(offset+(i+1)%L for i in range(L));offset+=L
 E=[[0]*n for _ in range(n)]
 def rec(i,left,right,c,t):
  if t==target:
   if c!=b:return
   X=[j for j in range(n) if not (left>>j)&1]
   Y=[j for j in range(n) if not (right>>j)&1]
   for k in X:
    for h in Y:
     if deficiency==2:E[k][h] |= sum(1<<(x*n+y) for x in X if x!=k for y in Y if y!=h)
     else:E[k][h] |= sum(1<<x for x in X if x!=k)
   return
  if i==n or c>b or t-c>target-b or t+n-i<target:return
  rec(i+1,left,right,c,t)
  for h,cc in ((i,0),(B[i],1)):
   if not (right>>h)&1:rec(i+1,left|(1<<i),right|(1<<h),c+cc,t+1)
 rec(0,0,0,0,0)
 return E

def union(E,Q):
 z=0
 for k,h in enumerate(Q):z|=E[k][h]
 return z

def allowed(L,ls,b,x):
 n=L+sum(ls)
 wlist=[L]+list(ls)
 comp=[j for j,w in enumerate(wlist) for _ in range(w)]
 S=subset_sums(ls)
 T={b-s for s in S if 0<=b-s<=L-2}
 ext=[]
 for j,w in enumerate(ls):
  S0=subset_sums(ls[:j]+ls[j+1:]);E={s+t for s in S0 for t in range(w)}
  ext.append((S0,E))
 A=[[False]*n for _ in range(n)]
 for k in range(n):
  for h in range(n):
   i,j=comp[k],comp[h]
   if i==j==0:
    r=(h-k)%L;d=(x-h)%L
    A[k][h]=any(((1<=r<=L-t-1) and d<=t) or ((r==0 or r>=L-t) and d>t) for t in T)
   elif i>0 and j==0:
    d=(x-h)%L; A[k][h]=b-d in ext[i-1][1]
   elif i==j and i>0:
    w=wlist[i];delta=(k-h)%w
    A[k][h]=any(0<=b-delta-s<=L-1 for s in ext[i-1][0])
 return A

def hall_bad(L,ls,b,shift):
 A=allowed(L,ls,b,0);B=allowed(L,ls,b,shift);n=len(A)
 G=[[h for h in range(n) if not(A[k][h] or B[k][h])] for k in range(n)]
 mt=[-1]*n
 def dfs(k,vis):
  for h in G[k]:
   if h in vis:continue
   vis.add(h)
   if mt[h]<0 or dfs(mt[h],vis):mt[h]=k;return True
  return False
 for k in range(n):
  if not dfs(k,set()):return True
 return False

def check(ls,b,Q,E):
 n=sum(ls);L=ls[0];M=n-L;z=union(E,Q);mask=(1<<n)-1
 rows=[(z>>(x*n))&mask for x in range(n)]
 uc=sum(r==mask for r in rows);us=sum(all((r>>y)&1 for r in rows) for y in range(n))
 assert min(uc,us)>=(n+1)//2,(ls,b,Q,uc,us)
 off=[0]
 for w in ls:off.append(off[-1]+w)
 for i,w in enumerate(ls[1:],1):
  if w>1:
   for x in range(L):
    for y in range(off[i],off[i+1]):assert (rows[x]>>y)&1 and (rows[y]>>x)&1
 badK=[(x,y) for x in range(L) for y in range(L) if not ((rows[x]>>y)&1)]
 assert len(badK)<=1,(ls,b,Q,badK)
 if badK:
  x,y=badK[0]
  assert b<=L-3 and b<=M-2 and (x-y)%L==b+1
  assert {k for k in range(L) if Q[k]==k}=={(y+k)%L for k in range(b+2)}
  assert all(Q[off[i]]!=off[i] for i,w in enumerate(ls) if i and w==1)
 fixed=[off[i] for i,w in enumerate(ls) if i and w==1 and Q[off[i]]==off[i]]
 cross=[(x,y) for x in range(L) for y in range(L,n) if not ((rows[x]>>y)&1)]
 cross2=[(x,y) for x in range(L,n) for y in range(L) if not ((rows[x]>>y)&1)]
 assert len(cross)<=1 and len(cross2)<=1,(ls,b,Q,cross,cross2)
 if cross or cross2:assert len(fixed)==1 and not badK
 return bool(badK),bool(cross or cross2)

def main(max_exact=8,trials=1000):
 rng=Random(30);count=0;badk=badcross=0
 for n in range(5,max_exact+1):
  for ls0 in partitions(n):
   ls=ls0[::-1];L=ls[0];M=n-L
   if L<M or len(ls)<3 or ls[1]<2:continue
   for b in range(1,(n-3)//2+1):
    E=precompute(ls,b)
    for Q in permutations(range(n)):
     u,v=check(ls,b,Q,E);count+=1;badk+=u;badcross+=v
  print('exact',n,count,badk,badcross,flush=True)
 sc=sk=sx=0
 for ls in [(5,3,2),(5,2,2,1),(6,3,2,1),(6,4,1),(7,3,3,1),(8,4,3),(8,4,2,1,1),(7,6,1),(8,7,1),(9,4,4,1),(9,6,2,1)]:
  n=sum(ls)
  for b in range(1,(n-3)//2+1):
   E=precompute(ls,b)
   for i in range(trials):
    Q=rng.sample(range(n),n)
    if i%2==0 and ls[-1]==1:
     j=Q.index(n-1);Q[-1],Q[j]=Q[j],Q[-1]
    u,v=check(ls,b,Q,E);sc+=1;sk+=u;sx+=v
 print('sample',sc,sk,sx,flush=True)
 hc=0
 for L in range(3,14):
  for M in range(1,L):
   for ls in partitions(M):
    for b in range((L+1)//2,(L+M-2)//2+1):
     for shift in range(L-b,L//2+1):
      assert hall_bad(L,ls,b,shift),(L,ls,b,shift);hc+=1
 print('one-hole Hall checks',hc,'PASS',flush=True)
if __name__=='__main__':main(*(int(v) for v in sys.argv[1:]))
