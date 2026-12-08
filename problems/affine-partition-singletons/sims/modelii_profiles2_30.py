#!/usr/bin/env python3
"""Exact necessary profile enumeration: graph incidence, parity moment and Fourier saturation."""
import sys,itertools,functools,collections
from modelii_profiles30 import opts

def compositions(m,weights):
 out=[]
 def rec(i,left,ls):
  if not left:out.append(tuple(ls));return
  if i==len(weights):return
  w=weights[i]
  for n in range(left//w+1):rec(i+1,left-n*w,ls+[w]*n)
 rec(0,m,[]);return out

def check_hist(m,hist):
 ws=tuple(i for i,v in enumerate(hist) if v)
 ps=compositions(m,ws)
 rows={w:[] for w in ws}
 for p in ps:
  c=collections.Counter(p)
  for w in c:rows[w].append(tuple(c.items()))
 @functools.lru_cache(None)
 def rec(h):
  if not any(h):return True
  w=max(i for i,v in enumerate(h) if v)
  for row in rows[w]:
   if all(h[w]>=n for w,n in row):
    g=list(h)
    for w,n in row:g[w]-=n
    if rec(tuple(g)):return True
  return False
 return rec(tuple(hist))

def solve(q,k,shear=False,allout=False):
 m=q//2;T=q*q-m-k;G=q*m
 if shear and k%2:return False
 tang,sec,spec=opts(q,k,shear)
 while True:
  wg={o[2] for o in tang if o[3]};wa=set(wg)
  for W,g,r,u,v in sec+spec:
   if u:wg.add(r);wa.add(r)
   if v:wa.add(r+1)
  def reachable(ws,N):
   a=[True]+[False]*N
   for n in range(1,N+1):a[n]=any(w<=n and a[n-w] for w in ws)
   return a
  ag=reachable(wg,m);aa=reachable(wa,q)
  nt=[o for o in tang if not o[3] or ag[m-o[2]] and aa[q-o[2]]]
  def ok(o):
   W,g,r,u,v=o
   return (not u or ag[m-r] and aa[q-r]) and (not v or aa[q-r-1])
  ns=[o for o in sec if ok(o)];nsp=[o for o in spec if ok(o)]
  if (nt,ns,nsp)==(tang,sec,spec):break
  tang,sec,spec=nt,ns,nsp
  if not tang or not sec or shear and not spec:return False
 w0=(m-k)%q;n=q-2 if shear else q-1
 steps=sorted(sec,key=lambda a:((a[0]-w0)//q,a[1]),reverse=True)
 maxu=(T-n*w0)//q
 if maxu<0:return False
 ds=[((a[0]-w0)//q,a[1],a) for a in steps]
 @functools.lru_cache(None)
 def reach(i,n,u,g):
  if n==0:return u==g==0
  if i==len(ds) or u<0 or g<0:return False
  a,b,_=ds[i]
  lim=min(n,u//a if a else n,g//b if b else n)
  if i==len(ds)-1:return u==n*a and g==n*b
  return any(reach(i+1,n-c,u-c*a,g-c*b) for c in range(lim+1))
 visited=0;surv=0;hist_cache={}
 def local_ok(h):
  ws=[i for i,v in enumerate(h) if v]
  for w in ws:
   if h[w]>(m//w)*q:return False
  ps=compositions(m,ws)
  if not ps:return False
  for w in ws:
   cap=max(p.count(w) for p in ps)
   if h[w]>cap*q:return False
  return True
 def pair_ok(p1,p2,allweights):
  for w,h,c in p1:
   for v,j,d in p2:
    if not c or not d:continue
    if w+v>q or not allweights[q-w-v]:
     if not h or not j or c>j or d>h:return False
     if w+v>m:return False
  return True
 def typ(a,tangent=False):
  if tangent:return [(a[2],1,a[3])] if a[3] else []
  W,g,r,u,v=a;return [(r,2,u),(r+1,0,v)]
 def final(h,ls,t1,t2,sp):
  nonlocal visited,surv
  visited+=1
  if not local_ok(h):return False
  ht=tuple(h)
  if ht not in hist_cache:hist_cache[ht]=check_hist(m,ht)
  if not hist_cache[ht]:return False
  C=collections.Counter({k:1})
  for c,p in ls:
   if c:C[p[0]-p[1]-m]+=c
  if shear:C[sp[0]-sp[1]-m]+=1
  if any(abs(x)>k for x in C):return False
  L=C[k]+C[-k]
  if L&(L-1):return False
  if C[-k]:
   if C[k]!=C[-k] or any(C[x]!=C[-x] or C[x]%(L//2) for x in C if x) or C[0]%L:return False
   maxsupport=q//L
  else:
   if any(v%L for v in C.values()):return False
   maxsupport=q//L-1
  if k>maxsupport*min(q-t1[3],q-t2[3]):return False
  if sum(x*x*v for x,v in C.items())%(q*(4 if shear else 1)):return False
  if shear and sp[0]-sp[1]-m!=(-k if sp[2]%2 else k):return False
  ps=[typ(t1,True),typ(t2,True)]+([typ(sp)] if shear else [])
  for c,a in ls:
   if c:ps.extend([typ(a)]*c)
  if sum(not any(c and w%2 for w,j,c in p) for p in ps[2:])>m:return False
  weights={w for p in ps for w,j,c in p if c}
  a=[True]+[False]*q
  for x in range(1,q+1):a[x]=any(w<=x and a[x-w] for w in weights)
  for i,p in enumerate(ps):
   for j in range(i):
    if not pair_ok(p,ps[j],a):return False
  surv+=1
  if allout or surv==1:print('survivor',q,k,shear,'tang',t1,t2,'special',sp,'profiles',[(c,a) for c,a in ls if c], 'hist',h,flush=True)
  return True
 def dfs(i,n,u,g,h,ls,t1,t2,sp):
  if not reach(i,n,u,g):return False
  if n==0:return final(h,ls,t1,t2,sp)
  a,b,p=ds[i];lim=min(n,u//a if a else n,g//b if b else n)
  r,paircount=p[2],p[3]*2
  ok=False
  for c in range(lim+1):
   if not reach(i+1,n-c,u-c*a,g-c*b):continue
   h[r]+=c*paircount
   if h[r]<=q*(m//r) if r else paircount==0:
    if dfs(i+1,n-c,u-c*a,g-c*b,h,ls+[(c,p)],t1,t2,sp):
     ok=True
     if not allout:h[r]-=c*paircount;return True
   h[r]-=c*paircount
  return ok
 ans=False
 for t1,t2 in itertools.combinations_with_replacement(tang,2):
  for sp in spec if shear else [(0,0,0,0,0)]:
   w=T-t1[0]-t2[0]-sp[0]-n*w0;g=G-t1[1]-t2[1]-sp[1]
   if w<0 or w%q or g<0:continue
   h=[0]*(m+1);h[t1[2] if t1[3] else 0]+=t1[3];h[t2[2] if t2[3] else 0]+=t2[3]
   if sp[3]:h[sp[2]]+=2*sp[3]
   if dfs(0,n,w//q,g,h,[],t1,t2,sp):
    ans=True
    if not allout:break
  if ans and not allout:break
 print('result',q,k,shear,ans,'visited',visited,'surv',surv,'memo',reach.cache_info(),flush=True)
 return ans

if __name__=='__main__':
 import argparse
 p=argparse.ArgumentParser()
 p.add_argument('q',type=int);p.add_argument('ks',type=int,nargs='+')
 p.add_argument('--shear',action='store_true');p.add_argument('--all',action='store_true')
 a=p.parse_args()
 for k in a.ks:solve(a.q,k,a.shear,a.all)
