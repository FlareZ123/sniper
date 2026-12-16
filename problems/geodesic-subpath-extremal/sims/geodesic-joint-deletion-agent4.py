#!/usr/bin/env python3
"""Weighted first-two-layer deletion certificate, Agent 4, 2026-12-10.

Prefix/cut/suffix/feedback machinery and upper-bound seed are adapted from
Director's pinned fdf4cfcee8d56424879df344ca80e2037e30372e and
091a80fd1f1162cd74f982e114ce6e1aa65b5546 (commit e915ec9454e31ca97b6ad5ebc3141e47d19ca9ea).
New local inequality: weighted singleton-arm continuation plus disjoint column
pairs; exact row-or-column multisets and joint column-mass relaxation.
Run Python 3, assertions enabled. All arithmetic is integer.
"""
from math import prod
from itertools import combinations_with_replacement
from functools import lru_cache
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

def cut(n,K,T,mode=6):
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
      xx=min(e,X[s,a,x][b]); yy=min(f,X[t,b,y][a]);v=min(v,x*y+xx+yy)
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

def rootdp(n,m,forb=None,allowed_degree=None):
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
 return D,full,sums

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

SEED=[1860,2329,3136,4432,6323,8982,13056,18357,25995,36634,51530,72782,103049,146319,205453,288367,406253,570372,796855,1116031,1563846,2190120,3064005,4287799,6028735,8543486,12190748,17201626,24177572,34084437,48807224,70283278,101244511,144685041,210849439,302523023,434054682,632547889,907568618,1302163572,1897643206,2722705370,3906490209,5692929124,8168115593,11719470087]
def seeded(N):
 T=tables(N);U=T[3]
 for i,v in enumerate(SEED,15):
  if i<=N:U[i]=min(U[i],v)
 return T

from math import comb
@lru_cache(None)
def profile_cost(a,b):
 return min(comb((1<<a)+b-2,b),comb((1<<b)+a-1,a))
@lru_cache(None)
def profiles(a,b):
 out=set();pairs=[(i,j) for i in range(a) for j in range(i+1,a)]
 if comb((1<<a)+b-2,b) <= comb((1<<b)+a-1,a):
  patterns=([sum(((x>>i)&1)<<j for j,x in enumerate(pat)) for i in range(a)] for pat in combinations_with_replacement(range(1,1<<a),b))
 else:
  patterns=combinations_with_replacement(range(1<<b),a)
 for pat in patterns:
  allc=0
  for x in pat:allc|=x
  if allc!=(1<<b)-1:continue
  counts=[x.bit_count() for x in pat]
  pairdata=[];rows=False
  for i,j in pairs:
   c=(pat[i]&pat[j]).bit_count()
   u,v=sorted((counts[i]-c,counts[j]-c));pairdata.append((u,v,c));rows|=c==0
  colpat=[sum(((x>>j)&1)<<i for i,x in enumerate(pat)) for j in range(b)]
  cols=any(not (x&y) for i,x in enumerate(colpat) for y in colpat[i+1:])
  w=[x.bit_count() for x in colpat];disw=sum(w[i]*w[j] for i,x in enumerate(colpat) for j,y in enumerate(colpat) if i<j and not (x&y));out.add((sum(w),min(w),rows,cols,tuple(sorted(pairdata)),tuple(sorted(counts)),tuple(sorted(w)),disw))
 return tuple(out)

@lru_cache(None)
def conv(values,q):
 dp=[0];b=len(values)-1
 for _ in range(q):
  nd=[-1]*(len(dp)+b)
  for i,z in enumerate(dp):
   for j,h in enumerate(values):nd[i+j]=max(nd[i+j],z+h)
  dp=nd
 return dp

def rootbound(n,K,T,m,forb=None,degree_filter=False):
 F,W,P,U,A,B,H,inc=T;D,full,sums=rootdp(n,m,forb);gap=K-U[n-1];old=max((c for c,d in D[1][1]),default=0)
 allowed=set(a for a in range(1,n) if D[1+a][a] and 1+full[1+a][a]+C2(a)*P[n-1-a]>=gap)
 deg_caps={};keep={}
 for a in sorted(allowed):
  cap=1+full[1+a][a];ans=0;good=0
  if a==n-1 or a>15:
   deg_caps[a]=cap;continue
  for b in range(1,n-1-a+1):
   s=1+a+b;nxt=D[s][b]
   if not nxt:continue
   rows=forb is not None and (forb[0][1+a][a]>>b)&1
   cols=forb is not None and (forb[1][1+a][a]>>b)&1
   inc=(m[1+a][a]>>b)&1
   if (rows or cols or inc) and a==1:continue
   if cols and b==1:continue
   if rows or cols:hi=(b-1)*a if cols else b*(a-1)
   else:hi=b*a-int(inc)
   if rows:hi=min(hi,b*(a-1))
   if degree_filter:
    if not any(d<=b+1 for d in allowed):continue
    hi=min(hi,a*(max(d for d in allowed if d<=b+1)-1))
    if hi<b:continue
   if profile_cost(a,b)<=30000:
    pc={(u,v,c):min(P[n-1-a-c],max((1+u*F[i])*(1+v*F[n-s-i]) for i in range(n-s+1))) for u in range(b+1) for v in range(u,b+1-u) for c in range(b+1-u-v)}
    for S,low,rr,cc,pairdata,counts,weights,disw in profiles(a,b):
     if rows and not rr or cols and not cc or inc and S==a*b:continue
     if degree_filter and any(d+1 not in allowed for d in counts):continue
     rb=min(cap,1+a+max(c*S+d*(S-low) for c,d in nxt))
     I=sum(pc[u,v,c] for u,v,c in pairdata)
     qweights=[x*(a+1-x) for x in weights];sq=sum(qweights);lq=min(qweights)
     p2=P[n-s]
     joint=1+a+C2(a)+max(c*sq+d*(sq-lq) for c,d in nxt)+disw*p2
     if rb+I>=gap and joint>=gap:ans=max(ans,rb);good+=1;keep[(a,b)]=max(keep.get((a,b),0),rb)
    continue
   if b>12:
    val=min(cap,1+a+max(c*hi+d*(hi-max(1,hi-(b-1)*a)) for c,d in nxt))
    ans=max(ans,val);good+=1;keep[(a,b)]=max(keep.get((a,b),0),val);continue
   q=C2(a);budget=n-1-a
   dp=conv(tuple(P[budget-j] for j in range(b+1)),q)
   H=[]
   for e in range(b+1):
    hv=0
    for u in range(e+1):
     v=e-u
     val=max((1+u*F[i])*(1+v*F[n-s-i]) for i in range(n-s+1))
     hv=max(hv,val)
    H.append(hv)
   edp=conv(tuple(H),q)
   Z=[max((min(P[budget-c],H[z-2*c]) for c in range(b+1) if 0<=z-2*c<=b-c),default=0) for z in range(2*b+1)]
   zdp=conv(tuple(Z),q)
   p2=P[n-s]
   for S in range(b,hi+1):
    low=max(1,S-(b-1)*a)
    if rows:low=max(low,S-(b-1)*(a-1))
    if cols and 2*low>a:continue
    rb=min(cap,1+a+max(c*S+d*(S-low) for c,d in nxt))
    k,r=divmod(S,b);cmin=b*C2(k)+r*k
    emax=b*k*(a-k)+r*(a-2*k-1)
    I=min(dp[cmin],max(edp[:emax+1]),zdp[(a-1)*S])
    # sum d*(a+1-d) is concave, maximized at balanced column sizes.
    sq=(b-r)*k*(a+1-k)+r*(k+1)*(a-k)
    lq=a # d*(a+1-d)>=a for every 1<=d<=a
    disw=(a*a//4)*min(C2(b),(b-1)*(a*b-S)//a)
    if a*b-S<a:disw=0
    joint=1+a+C2(a)+max(c*sq+d*(sq-lq) for c,d in nxt)+disw*p2
    if rb+I>=gap and joint>=gap:ans=max(ans,rb);good+=1;keep[(a,b)]=max(keep.get((a,b),0),rb)
  if ans:deg_caps[a]=ans
 return min(max(deg_caps.values(),default=0),old),deg_caps

def cert(n,T,K,degree_filter=False):
 m=cut(n,K,T);target=2*K-n;d,dc=rootbound(n,K,T,m,degree_filter=degree_filter);hist=[d]
 while n*d>=target:
  d1,dc=rootbound(n,K,T,m,forbidden(n,K,T[3],T[2],d),degree_filter=degree_filter)
  if d1>=d:return False,hist,target
  d=d1;hist.append(d)
 return True,hist,target

if __name__=='__main__':
 import argparse
 p=argparse.ArgumentParser();p.add_argument('--first',type=int,default=47);p.add_argument('--last',type=int,default=47);p.add_argument('--bipartite',action='store_true');p.add_argument('--tighten',action='store_true');args=p.parse_args()
 assert 15<=args.first<=args.last<=60
 T=seeded(args.last);F,W,P,U,A,B,H,inc=T
 if args.bipartite:
  # A34 exact small-order bipartite maximum table (prior proof, not rederived).
  for n,v in enumerate([0,1,3,6,12,20,33,49,74,105,151,209,303,421,605]):U[n]=min(U[n],v)
 for n in range(args.first,args.last+1):
  U[n]=min(U[n],U[n-1]+inc[n]);L=score(canon(n));ok,h,target=cert(n,T,L,args.bipartite)
  if ok:U[n]=L
  elif args.tighten:
   # PASS is sufficient to lower U; no monotonicity assumption on cert.
   lo=L;hi=U[n]+1
   while hi-lo>1:
    K=(hi+lo)//2;yes,_,_=cert(n,T,K,args.bipartite)
    if yes:hi=K;U[n]=min(U[n],K-1)
    else:lo=K
  print(n,'PASS' if ok else 'OPEN','D='+str(h),'target='+str(target),'U='+str(U[n]),flush=True)
  if n==47:assert ok,(n,h,target)
