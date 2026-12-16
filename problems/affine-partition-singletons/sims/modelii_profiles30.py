#!/usr/bin/env python3
"""Necessary weighted-projection profiles for model-II singleton partitions.
No test here establishes a line partition.  All computations are integer-exact.
"""
from functools import lru_cache
from itertools import product
import argparse

def opts(q,k,shear=False):
 m=q//2
 tang=[]
 for w in range(1,q+1):
  if k%w: continue
  n=q-k//w
  if not 0<=n<=q or (n>0 and w>m) or (shear and n%2):continue
  tang.append((w*n,w*n,w,n))
 sec=[];special=[]
 for r in range(q+1):
  W=q*r+m-k
  if W<0 or W>q*q-m-k:continue
  for u in range(m+1):
   if u and not 1<=r<=m:continue
   v,res=divmod(W-r*u,r+1)
   if res or not 0<=v<=m or (v and r+1>q):continue
   # W is exact total of positive projected line multiplicities.
   G=2*r*u
   item=(W,G,r,u,v)
   if not shear or u%2==v%2==0: sec.append(item)
   if shear:
    # slope 1: nonempty intersections with B have even size, by g.
    # Each nonselected secant has b=r, each nonselected nonsecant b=r+1.
    # r=0 is allowed on a nonselected secant, since b=0.
    if (r%2 and u!=m) or ((r+1)%2 and v!=m):continue
    special.append(item)
 return tang,sec,special

def possible(q,k,shear=False,verbose=False):
 if k==0:return True
 if shear and k%2:return False
 m=q//2;T=q*q-m-k;G=q*m
 tang,sec,special=opts(q,k,shear)
 if not tang or not sec or (shear and not special):return False
 # local completion filter using all attainable weights, even if not compatible globally.
 while True:
  wg={o[2] for o in tang if o[3]>0}
  wa=set(wg)
  for _,_,r,u,v in sec+special:
   if u:wg.add(r);wa.add(r)
   if v:wa.add(r+1)
  def reachable(weights,N):
   a=[True]+[False]*N
   for n in range(1,N+1):a[n]=any(w<=n and a[n-w] for w in weights)
   return a
  ag=reachable(wg,m);aa=reachable(wa,q)
  nt=[o for o in tang if not o[3] or (ag[m-o[2]] and aa[q-o[2]])]
  def ok(o):
   _,_,r,u,v=o
   return (not u or (ag[m-r] and aa[q-r])) and (not v or aa[q-r-1])
  ns=[o for o in sec if ok(o)];nsp=[o for o in special if ok(o)]
  if not nt or not ns or (shear and not nsp):return False
  if len(nt)==len(tang) and len(ns)==len(sec) and len(nsp)==len(special):break
  tang,sec,special=nt,ns,nsp
 # Encode graph weighted incidences as bitsets, and W by its residue and q units.
 w0=(m-k)%q
 assert all((W-w0)%q==0 and Gs%2==0 for W,Gs,*_ in sec)
 # If all graph weights > m/3, a graph point contains at most two lines.
 # Track complementary-weight incidence counts as additional necessary conditions.
 min_g=min(wg,default=m)
 track=3*min_g>m
 pairs=[r for r in range(1,m//2) if r in wg or m-r in wg] if track else []
 # We first do the cheaper (W,G) DP. Then exact sparse balance DP for surviving cases.
 targets=[]
 sp_opts=special if shear else [(0,0,0,0,0)]
 n=q-2 if shear else q-1
 for t1,t2,sp in product(tang,tang,sp_opts):
  tw=t1[0]+t2[0]+sp[0];tg=t1[1]+t2[1]+sp[1]
  w=T-tw-n*w0;g=G-tg
  if w<0 or w%q or g<0 or g%2:continue
  targets.append((w//q,g//2,t1,t2,sp))
 if not targets:return False
 maxw=max(t[0] for t in targets);maxg=max(t[1] for t in targets)
 steps=sorted({((W-w0)//q,Gs//2) for W,Gs,*_ in sec if (W-w0)//q<=maxw and Gs//2<=maxg})
 if not steps:return False
 d=[0]*(maxw+1);d[0]=1;mask=(1<<(maxg+1))-1
 for _ in range(n):
  e=[0]*(maxw+1)
  for w,bits in enumerate(d):
   if bits:
    for dw,dg in steps:
     if w+dw>maxw:break
     e[w+dw]|=(bits<<dg)&mask
  d=e
  if not any(d):return False
 targets=[t for t in targets if (d[t[0]]>>t[1])&1]
 if not targets:return False
 if not track:return True
 # At a graph point, a weight r<m/2 must be paired with exactly m-r.
 # Therefore total incidences of complementary unequal weights must match.
 # Equal half weights must have even total incidence.  Our target G automatically
 # handles total capacity; add the balance vector exactly.
 def bal(w,c):return tuple(c if w==r else -c if w==m-r else 0 for r in pairs)
 def add(a,b):return tuple(x+y for x,y in zip(a,b))
 ss=sorted({((W-w0)//q,Gs//2,bal(r,2*u)) for W,Gs,r,u,v in sec if (W-w0)//q<=maxw and Gs//2<=maxg})
 tar=set()
 for w,g,t1,t2,sp in targets:
  v=add(add(bal(t1[2],t1[3]),bal(t2[2],t2[3])),bal(sp[2],2*sp[3]));tar.add((w,g,tuple(-x for x in v)))
 states={(0,0,(0,)*len(pairs))}
 for i in range(n):
  states={(w+dw,g+dg,add(v,dv)) for w,g,v in states for dw,dg,dv in ss if w+dw<=maxw and g+dg<=maxg}
  if not states:return False
  # No cutoff: exact finite necessary profile DP.
 ans=bool(states&tar)
 if verbose and ans:print('survivor',q,k,'shear',shear,'states',len(states),'targets',len(tar),flush=True)
 return ans

def main():
 p=argparse.ArgumentParser();p.add_argument('q',type=int);p.add_argument('--shear',action='store_true');p.add_argument('--low',type=int,default=1);p.add_argument('--high',type=int);p.add_argument('--all',action='store_true');a=p.parse_args();q=a.q
 hi=a.high if a.high is not None else q*q//4-3*q//4
 if a.shear:hi-=hi%2
 found=[]
 for k in range(hi,a.low-1,-1):
  if possible(q,k,a.shear,True):
   found.append(k)
   if not a.all:break
 print('q',q,'shear',a.shear,'range',a.low,hi,'feasible necessary profiles',found,flush=True)
if __name__=='__main__':main()
