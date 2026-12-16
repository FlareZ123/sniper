#!/usr/bin/env python3
"""Exact restricted and fixed-exterior-clique proofs using Agent12's order20 replay.
Run without -O: all assertions are part of the proof.
"""
from pathlib import Path
import importlib.util
src=Path(__file__).with_name('golden-ratio-order20-agent12.py')
spec=importlib.util.spec_from_file_location('order20_base',src)
O=importlib.util.module_from_spec(spec);spec.loader.exec_module(O)
from math import comb
from functools import lru_cache
C=O.C;kk=O.kk;colored_caps=O.colored_caps;oldmake=O.make
q=4
def strengthened(n,r,mode=1):
 sk,A,B=oldmake(n,r,mode);m=n-r;L=len(sk)
 def add(v,b):A.append(tuple(v));B.append(b)
 def cl(s,k=0):return [int(ss==s and j>=k)for ss,j in sk]
 def lin(*terms):return [sum(c*v[i]for c,v in terms)for i in range(L)]
 # Agent37 K4-free exterior obstruction at <=25.
 if n<=25:add(lin((-1,cl(4))),-1)
 # If all s vertices have core degree >= d, their common core has >= k.
 for s in range(2,min(m,r)+1):
  for k in range(1,r-s+1):
   d=(k+(s-1)*r+s-1)//s
   if d>r-1:continue
   for t in range(m):
    z=C(t,s-1);b=C(t,s)-z*t
    add(lin((z,cl(1,d)),(1,cl(s)),(-1,cl(s,k))),C(m,s)-b)
 # Asymmetric endpoint degree thresholds. Exact lower planes for
 # Q(x,y)=xy-y(y+1)/2 on 0<=y<=x<=m, all integer.
 for a in range(1,r):
  for b in range(a,r):
   k=a+b-r
   if not 1<=k<=r-2:continue
   for t in range(m):
    p=t*(t+1)//2;q=m*t-p;h=-m*t*(t+1)//2
    assert all(p*x+q*y+h<=m*(x*y-y*(y+1)//2)for x in range(m+1)for y in range(x+1))
    add(lin((p,cl(1,a)),(q,cl(1,b)),(m,cl(2)),(-m,cl(2,k))),m*C(m,2)-h)
 return sk,A,B

def restricted(n,r,mode=1):
 sk0,A0,B=strengthened(n,r,mode);m=n-r;inds=[i for i,(s,k) in enumerate(sk0)if s<=q];sk=[sk0[i]for i in inds];A=[[row[i]for i in inds]for row in A0]
 def add(v,b):A.append(v);B.append(b)
 def cl(s,k=0):return [int(ss==s and j>=k)for ss,j in sk]
 # Local common core graph has clique cap min(q,r-j).
 for j in range(0,r):
  a=min(q,r-j)
  for s in range(1,min(m,a)):
   p=a*(s+1);z=m*(a-s)
   add([C(k,j)*(p*(ss==s+1)-z*(ss==s))for ss,k in sk],0)
  z=[1]+[0]*a
  for i in range(a):
   for t in range(i+1,0,-1):z[t]+=(m//a+(i<m%a))*z[t-1]
  for s in range(2,min(m,a)+1):add([C(k,j)*(m*(ss==s)-z[s]*(ss==1))for ss,k in sk],0)
 # Threshold graph has clique cap q; use linear Turan bounds on A1k.
 for k in range(r-1):
  for s in range(2,min(q,m,r-k)+1):
   z=[1]+[0]*q
   for i in range(q):
    for t in range(i+1,0,-1):z[t]+=(m//q+(i<m%q))*z[t-1]
   add([m*v-z[s]*u for u,v in zip(cl(1,k),cl(s,k))],0)
 return sk,A,B

@lru_cache(None)
def turan(t,a,s):
 z=[1]+[0]*a
 for i in range(a):
  for j in range(i+1,0,-1):z[j]+=(t//a+(i<t%a))*z[j-1]
 return z[s]if s<=a else 0

def rules_for(n,r,sk,global_vector=None):
 m=n-r;rules=[];cl=lambda s,k=0:[int(ss==s and j>=k)for ss,j in sk]
 for s in range(1,min(m,r,q)):
  for k in range(r-s):
   u=cl(s,k);v=cl(s+1,k)
   rules.append((u,0,v,0,lambda a,s=s:kk(s,a)))
 ext=colored_caps(m,min(m,r,q))
 for s,T in enumerate(ext,1):rules.append((cl(s),0,cl(s+1),0,lambda a,T=T:T[min(max(0,a),len(T)-1)]))
 if global_vector is None:
  tabs=colored_caps(n,r)
  for k in range(2,r):
   u=[C(j,k-s)for s,j in sk];v=[C(j,k+1-s)for s,j in sk];T=tabs[k-1]
   rules.append((u,C(r,k),v,C(r,k+1),lambda a,T=T:T[min(max(0,a),len(T)-1)]))
 for s in range(2,min(m,r,q)+1):
  for k in range(0,r-s+1):
   rules.append((cl(1,k),0,cl(s,k),0,lambda a,s=s:turan(a,q,s)))
   if s>=3:
    def cap(a,s=s):
     for t in range(2,s):
      T=ext[t-1];a=T[min(max(0,a),len(T)-1)]
     return a
    rules.append((cl(2,k),0,cl(s,k),0,cap))
 return rules

def fixedq(n,r,mode=1):
 sk,A,B=restricted(n,r,mode);m=n-r;t=m-q;L=len(sk)
 def add(v,b):A.append(v);B.append(b)
 def cl(s,k=0):return [int(ss==s and j>=k)for ss,j in sk]
 def lin(*terms):return [sum(c*v[i]for c,v in terms)for i in range(L)]
 # Exactly q is the exterior clique number. Every q-clique contributes all its subsets.
 for s in range(2,q+1):add(lin((-1,cl(s))),-C(q,s))
 # Lower bound on exterior s-clique counts from a fixed q-clique L0 and total exterior edge count.
 for s in range(3,q+1):
  for a in range(s-2,q):
   z=C(a,s-2);const=C(q,s)+t*(C(a,s-1)-a*z)-z*(C(q,2)+C(t,2))
   add(lin((z,cl(2)),(-1,cl(s))),-const)
 # For a j-subset J of core, t_J=|N(J) intersect L0|.
 # Sum_J t_J >= q*b-sum_v max(0,b-C(d_core(v),j)).
 # F_s(j) >= sum_J binom(t_J,s), with integer convexity tangents.
 for j in range(1,r):
  N=C(r,j);maxmean=q*C(r-1,j)//N
  levels=sorted({C(k,j)for k in range(r)})
  for s in range(2,min(q,r-j)+1):
   f=[C(k,j)*(ss==s)for ss,k in sk]
   for a in range(s-1,min(q-1,maxmean)+1):
    z=C(a,s-1)
    for b in levels:
     if z*q*b+N*(C(a,s)-a*z)<=0:continue
     v=[max(0,b-C(k,j))*(ss==1)for ss,k in sk]
     add(lin((-z,v),(-1,f)),-z*q*b-N*(C(a,s)-a*z))
 return sk,A,B

def main():
 global q
 import argparse
 ap=argparse.ArgumentParser()
 ap.add_argument('--n',type=int,required=True)
 ap.add_argument('--q',type=int,required=True)
 ap.add_argument('--r',type=int)
 ap.add_argument('--exact',action='store_true')
 args=ap.parse_args();n=args.n;q=args.q
 O.make=fixedq if args.exact else restricted
 O.rules_for=rules_for
 rs=[args.r]if args.r else list(range(6,n-6))
 for r in rs:
  assert 6<=r<=n-7
  if args.exact and q>min(r,n-r):continue
  ok,*_=O.branch_hull(n,r);assert ok
 print('PASS',n,'exterior',('exactly' if args.exact else 'at most'),q,'all requested cores',flush=True)
if __name__=='__main__':main()
