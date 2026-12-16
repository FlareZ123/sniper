#!/usr/bin/env python3
"""Exact integer directional-cut feedback certificate, 15..114.
Extends the Critic's prefix/complete-cut/affine suffix certificate (22f587c027c5).
No graph enumeration, floating-point arithmetic, or external dependencies.
"""
from math import prod
import argparse

def choose2(x):return x*(x-1)//2
def prefix(w):
 f=1
 for a in reversed(w):f=1+a*f
 return f
def layered(w):
 score=0
 for i in range(len(w)):
  p=1
  for a in w[i:]:p*=a;score+=p
 return score+sum(a*b*(a+b-2)//2 for a,b in zip(w,w[1:]))
def canonical(n):
 r=n%3;k=(n-(6,10,8)[r])//3
 return (1,2)+(2,)*(r==1)+(3,)*k+(2,)+(2,)*(r!=0)+(1,)
def tables(N):
 F,G,W,count=[1],[0],[()],[1]
 for m in range(1,N+1):
  cand=sorted({1+a*v for a in range(1,m+1) for v in (F[m-a],G[m-a]) if v},reverse=True)
  F.append(cand[0]);G.append(cand[1] if len(cand)>1 else 0)
  first=[a for a in range(1,m+1) if 1+a*F[m-a]==F[m]]
  count.append(sum(count[m-a] for a in first));W.append((first[0],)+W[m-first[0]])
  assert prefix(W[m])==F[m] and F[m]>F[m-1]
 for m in range(5,N+1):
  w=W[m];assert count[m]==1 and max(w)<=3 and w[-1]==1
  for i,a in enumerate(w):
   if a>=2:assert (w[i-1] if i else 0)+(w[i+1] if i+1<len(w) else 0)>=2
 P=[max(F[s]*F[t-s] for s in range(t+1)) for t in range(N+1)]
 U=[0]
 for t in range(1,N+1):U.append(U[-1]+max(1+d*F[t-1-d]+choose2(d)*P[t-1-d] for d in range(t)))
 A=[tuple([0]+[a*F[m-a] for a in range(1,m+1)]) for m in range(N+1)]
 B=[() for _ in range(N+1)];H=[layered(w) for w in W]
 for m in range(5,N+1):
  w=W[m];lost=min(prod(w[:i])*prefix(w[i+2:]) for i in range(len(w)-1))
  B[m]=tuple([0]+[A[m][a] if a!=w[0] else max(a*G[m-a],A[m][a]-lost) for a in range(1,m+1)])
  assert all(0<=B[m][a]<=A[m][a] for a in range(1,m+1))
 return F,W,P,U,A,B,H

def cut_mask(n,L,T):
 F,W,P,U,A,B,H=T;masks=[[0]*(s+1) for s in range(n+1)];c=canonical(n)
 for s in range(5,n-4):
  w=W[s][::-1]+W[n-s];val=layered(w);assert val<L or (val==L and w in (c,c[::-1]))
 for s in range(5,n-4):
  t=n-s
  for a in range(1,s+1):
   aa,ba=A[s][a],B[s][a]
   for b in range(1,t+1):
    ab,bb=A[t][b],B[t][b];e1=U[s]+b*choose2(a)*P[s-a];e2=U[t]+a*choose2(b)*P[t-b]
    if ba*bb+e1+e2>=L:continue
    if a==W[s][0] and aa*bb+H[s]+b*choose2(a)+e2>=L:continue
    if b==W[t][0] and ba*ab+e1+H[t]+a*choose2(b)>=L:continue
    masks[s][a]|=1<<b
 return masks

def prune(pairs):
 best=-1;out=[]
 for c,d in sorted(set(pairs),key=lambda x:(-x[0],-sum(x))):
  if c+d>best:out.append((c,d));best=c+d
 return out

def root_bound(n,masks,forbidden=None):
 D=[[None]*(s+1) for s in range(n+1)];full=[[0]*(s+1) for s in range(n+1)];sums=[[0]*(s+1) for s in range(n+1)]
 for s in range(n,0,-1):
  for a in range(1,s+1):
   if s==n:fs=[(1,0)]
   else:
    cand=[]
    for b in range(1,n-s+1):
     nxt=D[s+b][b]
     if not nxt:continue
     rows=forbidden is not None and (forbidden[0][s][a]>>b)&1
     cols=forbidden is not None and (forbidden[1][s][a]>>b)&1
     if rows or cols:
      if a==1 or (cols and b==1):continue
      if rows and cols:
       cand.extend((1+(b-1)*c,(b-1)*d) for c,d in nxt)
      elif rows:cand.append((1,full[s+b][b]))
      else:cand.append((1+(b-1)*sums[s+b][b],0))
     elif (masks[s][a]>>b)&1:
      if a==1:continue
      cand.extend((1+(b-1)*(c+d),c) for c,d in nxt)
     else:cand.append((1+full[s+b][b],0))
    fs=prune(cand)
   D[s][a]=fs
   if fs:
    full[s][a]=max(a*c+(a-1)*d for c,d in fs);sums[s][a]=max(c+d for c,d in fs)
 return max((c for c,d in D[1][1]),default=0)

def forbidden_mask(n,L,U,P,d):
 rows=[[0]*(s+1) for s in range(n+1)];cols=[[0]*(s+1) for s in range(n+1)]
 for s in range(1,n):
  t=n-s
  for a in range(1,s+1):
   for b in range(1,t+1):
    ex=min(U[s+b],U[s]+b*choose2(a)*P[s-a])
    ey=min(U[t+a],U[t]+a*choose2(b)*P[t-b])
    if s*d-choose2(s)+ey<L:cols[s][a]|=1<<b
    if t*d-choose2(t)+ex<L:rows[s][a]|=1<<b
 return rows,cols

def certify(n,T,L=None):
 if L is None:L=layered(canonical(n))
 masks=cut_mask(n,L,T);target=2*L-n
 d=root_bound(n,masks);hist=[d]
 while n*d>=target:
  d1=root_bound(n,masks,forbidden_mask(n,L,T[3],T[2],d))
  if d1>=d:return False,hist,target
  d=d1;hist.append(d)
 return True,hist,target

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--last',type=int,default=114);a=p.parse_args();assert 15<=a.last<=114;T=tables(a.last)
 for n in range(15,a.last+1):
  F,W,P,U,A,B,H=T
  # Reapply the deletion recurrence using the improved preceding bound.
  U[n]=min(U[n],U[n-1]+max(1+d*F[n-1-d]+choose2(d)*P[n-1-d] for d in range(n)))
  L=layered(canonical(n));ok,h,target=certify(n,T)
  if ok:U[n]=L
  else:
   # The grid only chooses trials. Update the universal upper bound on PASS only.
   lo,hi=100,(100*U[n]+L-1)//L
   while hi-lo>1:
    q=(lo+hi)//2;K=(q*L+99)//100
    yes,hh,tt=certify(n,T,K)
    if yes:hi=q;U[n]=min(U[n],K-1)
    else:lo=q
  print(n,'PASS' if ok else 'OPEN',len(h),h[-1]*n,target,U[n],flush=True)
  if n>=65:assert ok, (n,h,target)
 print('PASS exact classification for every tested n>=65; columns: n status stages n*d 2*L-n universal_bound')
