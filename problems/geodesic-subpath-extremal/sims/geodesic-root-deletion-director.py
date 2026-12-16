#!/usr/bin/env python3
"""Exact geodesic extremal certificate: retained twins and local root deletion.
Run Python 3 (assertions enabled); no external dependencies.
"""
from math import prod
from itertools import combinations_with_replacement
from functools import lru_cache
import argparse
C2=lambda n:n*(n-1)//2
def pre(w):
 f=1
 for a in w[::-1]:f=1+a*f
 return f
def score(w):
 s=0
 for i in range(len(w)):
  p=1
  for a in w[i:]:p*=a;s+=p
 return s+sum(a*b*(a+b-2)//2 for a,b in zip(w,w[1:]))
def canon(n):
 r=n%3;k=(n-(6,10,8)[r])//3
 return (1,2)+(2,)*(r==1)+(3,)*k+(2,)+(2,)*(r!=0)+(1,)
def tables(N):
 F,G,W,M=[1],[0],[()],[1]
 for n in range(1,N+1):
  vals=sorted({1+a*v for a in range(1,n+1) for v in (F[n-a],G[n-a]) if v},reverse=True)
  F.append(vals[0]);G.append(vals[1] if len(vals)>1 else 0)
  first=[a for a in range(1,n+1) if 1+a*F[n-a]==F[n]]
  M.append(sum(M[n-a] for a in first));W.append((first[0],)+W[n-first[0]])
  assert F[n]>F[n-1] and pre(W[n])==F[n]
 for n in range(5,N+1):
  w=W[n];assert M[n]==1 and max(w)<=3 and w[-1]==1
  assert all(a<2 or (w[i-1] if i else 0)+(w[i+1] if i+1<len(w) else 0)>=2 for i,a in enumerate(w))
 P=[max(F[i]*F[n-i] for i in range(n+1)) for n in range(N+1)]
 inc=[0]+[max(1+d*F[n-1-d]+C2(d)*P[n-1-d] for d in range(n)) for n in range(1,N+1)]
 U=[0]
 for n in range(1,N+1):U.append(U[-1]+inc[n])
 A=[[0]+[a*F[n-a] for a in range(1,n+1)] for n in range(N+1)];B=[[] for _ in range(N+1)];H=[score(w) for w in W]
 for n in range(5,N+1):
  w=W[n];lost=min(prod(w[:i])*pre(w[i+2:]) for i in range(len(w)-1))
  B[n]=[0]+[A[n][a] if a!=w[0] else max(a*G[n-a],A[n][a]-lost) for a in range(1,n+1)]
  assert all(0<=B[n][a]<=A[n][a] for a in range(1,n+1))
 return F,W,P,U,A,B,H,inc

def cut(n,K,T,mode):
 F,W,P,U,A,B,H,inc=T;m=[[0]*(s+1) for s in range(n+1)];c=canon(n)
 for s in range(5,n-4):
  w=W[s][::-1]+W[n-s];v=score(w);assert v<K or (v==K and w in (c,c[::-1]))
 X={}
 if mode>=3:
  for s in range(5,n-4):
   for a in range(1,s+1):
    q=C2(a)*P[s-a]
    for x in {A[s][a],B[s][a]}:
     v=U[s];vals=[v]
     for r in range(1,n-s+1):
      v=min(v,U[s+r]-r*x-r-a*C2(r)-r*q)
      vals.append(v+r*q)
     X[s,a,x]=vals
 for s in range(5,n-4):
  t=n-s
  for a in range(1,s+1):
   aa,ba=A[s][a],B[s][a]
   for b in range(1,t+1):
    ab,bb=A[t][b],B[t][b];ex=U[s]+b*C2(a)*P[s-a];ey=U[t]+a*C2(b)*P[t-b]
    if mode>=1:ex=min(ex,U[s+b]);ey=min(ey,U[t+a])
    ux=U[s+b]-b-C2(b);uy=U[t+a]-a-C2(a)
    def bound(x,y,e,f):
     v=x*y+e+f
     if mode>=2:v=min(v,x*(y-b)+ux+f,(x-a)*y+e+uy,(x-a)*(y-b)+ux+uy-a*b)
     if mode>=3:
      xx=min(e,X[s,a,x][b])
      yy=min(f,X[t,b,y][a])
      v=min(v,x*y+xx+yy)
     return v
    if bound(ba,bb,ex,ey)>=K:continue
    if a==W[s][0] and bound(aa,bb,H[s]+b*C2(a),ey)>=K:continue
    if b==W[t][0] and bound(ba,ab,ex,H[t]+a*C2(b))>=K:continue
    m[s][a]|=1<<b
 return m

def prune(p):
 best=-1;out=[]
 for c,d in sorted(set(p),key=lambda x:(-x[0],-sum(x))):
  if c+d>best:out.append((c,d));best=c+d
 return out

CODEGREE = {}
@lru_cache(None)
def profiles(a,b):
 out=set();pairs=[(i,j) for i in range(a) for j in range(i+1,a)]
 for pat in combinations_with_replacement(range(1,1<<a),b):
  counts=[sum(x>>i&1 for x in pat) for i in range(a)]
  pairdata=[];rows=False
  for i,j in pairs:
   c=sum((x>>i&1) and (x>>j&1) for x in pat)
   u,v=sorted((counts[i]-c,counts[j]-c));pairdata.append((u,v,c));rows|=c==0
  cols=any(not (x&y) for i,x in enumerate(pat) for y in pat[i+1:])
  w=[x.bit_count() for x in pat];out.add((sum(w),min(w),rows,cols,tuple(sorted(pairdata))))
 return tuple(out)
EXCLUSIVE={}
EXREL={}
def exclusive_relax(n,a,b,F,P):
 key=(n,a,b)
 if key not in EXREL:
  m=n-1-a-b
  H=[max((1+u*F[i])*(1+(e-u)*F[m-i]) for u in range(e+1) for i in range(m+1)) for e in range(b+1)]
  dp=[0]
  for _ in range(C2(a)):
   nd=[-1]*(len(dp)+b)
   for i,z in enumerate(dp):
    for e,h in enumerate(H):nd[i+e]=max(nd[i+e],z+h)
   dp=nd
  for i in range(1,len(dp)):dp[i]=max(dp[i],dp[i-1])
  EXREL[key]=dp
 return EXREL[key]
def exclusive_profiles(n,a,b,F,P):
 key=(n,a,b)
 if key not in EXCLUSIVE:
  m=n-1-a-b
  pc={}
  for u in range(b+1):
   for v in range(u,b+1):
    pc[u,v]=max((1+u*F[i])*(1+v*F[m-i]) for i in range(m+1))
  vals={}
  for S,low,rows,cols,pairdata in profiles(a,b):
   I=sum(min(P[n-1-a-c],pc[u,v]) for u,v,c in pairdata)
   k=(S,low,rows,cols);vals[k]=max(vals.get(k,-1),I)
  EXCLUSIVE[key]=vals
 return EXCLUSIVE[key]

def root(n,m,forb=None,extra=None):
 D=[[None]*(s+1) for s in range(n+1)];full=[[0]*(s+1) for s in range(n+1)];sums=[[0]*(s+1) for s in range(n+1)]
 for s in range(n,0,-1):
  for a in range(1,s+1):
   if s==n:fs=[(1,0)]
   else:
    cand=[]
    for b in range(1,n-s+1):
     nxt=D[s+b][b]
     if not nxt:continue
     rows=forb is not None and (forb[0][s][a]>>b)&1;cols=forb is not None and (forb[1][s][a]>>b)&1
     if rows or cols:
      if a==1 or (cols and b==1):continue
      if rows and cols:cand.extend((1+(b-1)*c,(b-1)*d) for c,d in nxt)
      elif rows:cand.append((1,full[s+b][b]))
      else:cand.append((1+(b-1)*sums[s+b][b],0))
     elif (m[s][a]>>b)&1:
      if a==1:continue
      cand.extend((1+(b-1)*(c+d),c) for c,d in nxt)
     else:cand.append((1+full[s+b][b],0))
    fs=prune(cand)
   D[s][a]=fs
   if fs:full[s][a]=max(a*c+(a-1)*d for c,d in fs);sums[s][a]=max(c+d for c,d in fs)
 old=max((c for c,d in D[1][1]),default=0)
 if extra is None:return old
 K,U,P,F,mode=extra;gap=K-U[n-1];ans=0
 for a in range(1,n):
  if not D[1+a][a]:continue
  cap=1+full[1+a][a]
  if cap+C2(a)*P[n-1-a]<gap:continue
  if a==n-1 or a>(8 if mode>=6 else 6):
   ans=max(ans,cap);continue
  for b in range(1,n-1-a+1):
   nxt=D[1+a+b][b]
   if not nxt:continue
   s=1+a
   rows=forb is not None and (forb[0][s][a]>>b)&1;cols=forb is not None and (forb[1][s][a]>>b)&1
   inc=bool((m[s][a]>>b)&1)
   if (rows or cols or inc) and a==1:continue
   if cols and b==1:continue
   if rows or cols:hi=(b-1)*a if cols else b*(a-1)
   else:hi=b*a-int(inc)
   if rows:hi=min(hi,b*(a-1))
   if mode>=5 and ((a<=3 and b<=10) or (a==4 and b<=6)):
    for (S,low,rr,cc),I in exclusive_profiles(n,a,b,F,P).items():
     if rows and not rr or cols and not cc or inc and S==a*b:continue
     rb=min(cap,1+a+max(c*S+d*(S-low) for c,d in nxt))
     if rb+I>=gap:ans=max(ans,rb)
    continue
   if b>(12 if mode>=6 else 10):
    ans=max(ans,min(cap,1+a+max(c*hi+d*(hi-max(1,hi-(b-1)*a)) for c,d in nxt)));continue
   q=C2(a);budget=n-1-a
   # Relax actual pair codegrees to independent integers in [0,b].
   key=(n,a,b)
   if key not in CODEGREE:
    dp=[0]
    for _ in range(q):
     nd=[-1]*(len(dp)+b)
     for i,z in enumerate(dp):
      for j in range(b+1):nd[i+j]=max(nd[i+j],z+P[budget-j])
     dp=nd
    CODEGREE[key]=dp
   dp=CODEGREE[key]
   edp=exclusive_relax(n,a,b,F,P) if mode>=6 else None
   for S in range(b,hi+1):
    low=max(1,S-(b-1)*a)
    if rows:low=max(low,S-(b-1)*(a-1))
    if cols and 2*low>a:continue
    rb=min(cap,1+a+max(c*S+d*(S-low) for c,d in nxt))
    k,r=divmod(S,b);cmin=b*C2(k)+r*k
    I=dp[cmin]
    if edp is not None:
     emax=b*k*(a-k)+r*(a-2*k-1)
     I=min(I,edp[emax])
    if rb+I>=gap:ans=max(ans,rb)
 return min(ans,old)
def forbidden(n,K,U,P,d):
 rows=[[0]*(s+1) for s in range(n+1)];cols=[[0]*(s+1) for s in range(n+1)]
 for s in range(1,n):
  t=n-s
  for a in range(1,s+1):
   for b in range(1,t+1):
    ex=min(U[s+b],U[s]+b*C2(a)*P[s-a]);ey=min(U[t+a],U[t]+a*C2(b)*P[t-b])
    if s*d-C2(s)+ey<K:cols[s][a]|=1<<b
    if t*d-C2(t)+ex<K:rows[s][a]|=1<<b
 return rows,cols

def cert(n,T,K,mode):
 m=cut(n,K,T,mode);target=2*K-n;d=root(n,m,extra=(K,T[3],T[2],T[0],mode) if mode>=4 else None);hist=[d]
 while n*d>=target:
  d1=root(n,m,forbidden(n,K,T[3],T[2],d),extra=(K,T[3],T[2],T[0],mode) if mode>=4 else None)
  if d1>=d:return False,hist,target
  d=d1;hist.append(d)
 return True,hist,target
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--last',type=int,default=60);p.add_argument('--mode',type=int,default=6);args=p.parse_args();T=tables(args.last)
 for n in range(15,args.last+1):
  F,W,P,U,A,B,H,inc=T;U[n]=min(U[n],U[n-1]+inc[n]);L=score(canon(n));ok,h,target=cert(n,T,L,args.mode)
  if ok:U[n]=L
  else:
   scale=1000;lo,hi=scale,(scale*U[n]+L-1)//L
   while hi-lo>1:
    q=(lo+hi)//2;K=(q*L+scale-1)//scale;yes,hh,tt=cert(n,T,K,args.mode)
    if yes:hi=q;U[n]=min(U[n],K-1)
    else:lo=q
  print(n,'PASS' if ok else 'OPEN',len(h),h[-1]*n,target,U[n],flush=True)
  if args.mode==6 and (n==46 or n>=48):assert ok,(n,h,target)
 print('PASS requested certified orders; columns: n status stages n*d 2*L-n universal_bound')
