#!/usr/bin/env python3
"""Agent 30: exact order-27 high-anchor certificate, standard library only.

The finite case is residual order M=24, complementary server lower bound b=7,
ordinary-complement domination t=3, and total server budget 11. This file
contains its entire integer/Fraction verifier; no local imports or solver.

Reused exact arithmetic has these canonical Git source pins:
  intersection_spectrum_agent23.py ebce5fdc725dc8f51b3199acd108e7c4721c657e
  residual_witness_agent23.py 9183dfc49939dbb035d0316a971400b14d9e566d
  order28_high_anchor_agent86.py.gz b9886b3a7b47cf337cd20d70f195f187c44327ea
  decoded high-anchor Python 595e5d5fd3b7a1d2896b977cd10b56c4251ec2b4
The source functions are copied literally; the actual-order parameters,
new terminal-incidence calculation, range and assertion driver are new.
Graph correspondence and the inherited lower-degree hypotheses are written
in order27-seven-server-agent30.md. PASS is not a full original solution.
"""
from functools import lru_cache as cache
from fractions import Fraction as Q
from itertools import product, permutations
from math import comb, prod
from collections import Counter
import json

@cache(None)
def C(n,k):return comb(n,k) if 0<=k<=n else 0

@cache(None)
def unionpq(x,p,q,d):
    c,e,f=C(x,p),C(x,q),C(x,p+q)
    return C(d,p)*e*f+C(d,q)*c*f-C(d,p+q)*c*e,c*e*f

@cache(None)
def expect_ok(M,x,p,q,d,z,a):
    u,v=unionpq(x,p,q,d)
    if x==p+q or a==2:return (M-x)*u>=z*v
    if a==1:U,V=C(d-1,q),C(x-1,q)
    else:U,V=unionpq(x-1,p,q,d-1)
    return (M-x)*u*V+(x-p-q)*U*v>=z*v*V

@cache(None)
def lower(M,x,b,o,h,L,g,anc,t,Lglob):
    assert 1<=x<=M
    d=1
    def strengthen(test):
        nonlocal d
        if test(d):return True
        if not test(x):d=x+1;return False
        lo,hi=d+1,x
        while lo<hi:
            m=(lo+hi)//2
            if test(m):hi=m
            else:lo=m+1
        d=lo;return True
    def moments(L,g,discount,h):
        for k in range(1,max(len(L),g-1)+1):
            l=max(L[k-1] if k<=len(L) else 0,g-k)
            z=l-o-(min(t-1,discount) if k==1 and t else discount)
            if z<=0:continue
            if k<=x and not strengthen(lambda d:(M-x)*C(d,k)+x*C(d-1,k)>=z*C(x,k)):return False
            for a in range(1,min(h,k-1)+1):
                p=k-a
                if p<=x and not strengthen(lambda d:(M-x)*C(d,p)>=z*C(x,p)):return False
        return True
    if not moments(L,g,0,h):return d
    if not moments(Lglob,t,t-anc,h+anc):return d
    bb=b-(t-anc)
    for a in range(min(h+anc,2)+1):
        for k in range(2,min(x,bb-o-a-1)+1):
            z=bb-o-a-k
            for p in range(1,k//2+1):
                q=k-p
                if not strengthen(lambda d:expect_ok(M,x,p,q,d,z,a)):return d
    return d

@cache(None)
def advance(M,c,b,o,h,L,g,anc,t,Lglob):
    c=min(M,c);z=0
    for x in range(c,0,-1):
        if x-1<=z:break
        w=lower(M,x,b,o,h,L,g,anc,t,Lglob)
        if w<=x:z=max(z,x-w)
    return z

@cache(None)
def cost(M,b,g,L,t,Lglob,p,q,r,s,x,y):
    V=M-r-s;x=min(x,V);y=min(y,V)
    if (p,r,x)>(q,s,y):return cost(M,b,g,L,t,Lglob,q,p,s,r,y,x)
    if not x and not y:return 0
    if V<=1:return V
    z=min(V,x+y)
    if x:z=min(z,1+cost(M,b,g,L,t,Lglob,p,q,r+1,s,advance(V,x,b,s,r,L,g,p,t,Lglob),min(y,V-1)))
    if y:z=min(z,1+cost(M,b,g,L,t,Lglob,p,q,r,s+1,min(x,V-1),advance(V,y,b,r,s,L,g,q,t,Lglob)))
    return z

MASKS=tuple(range(1,7))
X=tuple(tuple(j for j,a in enumerate(MASKS) if a>>i&1) for i in range(3))
Y=tuple(MASKS.index(7^(1<<i)) for i in range(3))
UN=tuple(tuple(j for j,a in enumerate(MASKS) if a&(7^(1<<i))) for i in range(3))
I=tuple(MASKS.index(1<<i) for i in range(3))
PS=tuple(tuple(MASKS.index(sum(((a>>j)&1)<<P[j] for j in range(3))) for a in MASKS) for P in permutations(range(3)))
EDGES=((0,1),(0,2),(1,2))
ADJ=tuple(tuple(sum(1<<j for j in range(3) if j!=i and e>>EDGES.index(tuple(sorted((i,j))))&1) for i in range(3)) for e in range(8))
PAIRS=tuple((p,q) for p in range(1,7) for q in range(p+1,7) if not(p&q))
M,b,g,t,A,LG=24,7,4,3,11,(3,1)

@cache(None)
def comps(u,n):
 if n==1:return ((u,),)
 return tuple((i,)+v for i in range(u+1) for v in comps(u-i,n-1))

def profiles(u):
 for a in comps(u,6):
  if any(sum(a[j] for j in X[i])<1 for i in range(3)):continue
  if any(sum(a[j] for j in X[i])+a[Y[i]]<4 for i in range(3)):continue
  if any(sum(a[j] for j in UN[i])<4 for i in range(3)):continue
  if any(a>tuple(a[p] for p in P) for P in PS):continue
  yield a

def valid_graphs(a):
 xs=[sum(a[j] for j in X[i]) for i in range(3)]
 for D in ADJ:
  if any(xs[i]+D[i].bit_count()<3 for i in range(3)):continue
  if any(a[Y[i]]+int((D[i]&(7^(1<<i)))==(7^(1<<i)))<1 for i in range(3)):continue
  valid=True
  for p,q in PAIRS:
   w=sum(c for c,k in zip(a,MASKS) if (k&p)==p or (k&q)==q)
   z=sum(1 for i in range(3) if not((p|q)>>i&1) and ((D[i]&p)==p or (D[i]&q)==q))
   if w+z+(p|q).bit_count()<b:valid=False;break
  if valid:yield D

def low_anchors(a,threshold):return tuple(i for i in range(3) if sum(a[j] for j in X[i])<=threshold)

def bin_close(a,threshold):
 low=low_anchors(a,threshold)
 return any(a[Y[i]]+a[Y[j]]<=9 for i in low for j in low if i<j)

@cache(None)
def lextraces(a,d,D,threshold,tmin=0):
 checks=[]
 for p,q in PAIRS:
  for p,q in ((p,q),(q,p)):
   wc=sum(c for c,k in zip(a,MASKS) if k&q==q)
   z=sum(1 for i in range(3) if not((p|q)>>i&1) and (D[i]&q)==q)
   need=b-(p|q).bit_count()-1-wc-z
   if need>0:checks.append((tuple(j for j,k in enumerate(MASKS) if k&p==p and k&q!=q),need))
 degs=[]
 for q in range(1,8):
  js=tuple(j for j,k in enumerate(MASKS) if k&q==q)
  wc=sum(a[j] for j in js)
  z=sum(1 for i in range(3) if not(q>>i&1) and (D[i]&q)==q)
  degs.append((js,b-1-q.bit_count()-wc-z))
 lows=low_anchors(a,threshold)
 out=[]
 for m in product(*(range(v+1) for v in a)):
  if sum(m)<tmin:continue
  if any(m[Y[i]]==0 for i in lows):continue
  if any(sum(m[j] for j in X[i])<1 for i in range(3)):continue
  if any(sum(m[j] for j in js)<need for js,need in checks):continue
  dv=max(d,max(z+sum(m[j] for j in js) for js,z in degs))
  if any(m[Y[i]]==0 and sum(m[j] for j in UN[i])<dv-a[I[i]]+int(bool(D[i]))+int(dv>sum(a[j] for j in X[i])+D[i].bit_count()) for i in range(3)):continue
  out.append((m,max(0,dv-sum(m))))
 ret=[]
 for m,h in sorted(out,key=lambda a:sum(a[0])+a[1]):
  if any(k<=h and all(x<=y for x,y in zip(o,m)) for o,k in ret):continue
  ret.append((m,h))
 return tuple(ret)

@cache(None)
def missed(c,r,k):return Q(C(c-r,k),C(c,k))

@cache(None)
def prob(a,R,m):
 z=Q(1)
 for c,r,k in zip(a,R,m):
  if r and k:z*=missed(c,r,k)
  if not z:return z
 return z

def strategies(a,D):
 for Dc in product(range(3),repeat=3):
  if next((x for x in Dc if x),1)!=1:continue
  nd=sum(x!=0 for x in Dc)
  Rmask=sum(1<<i for i in range(3) if Dc[i]==1)
  Bmask=sum(1<<i for i in range(3) if Dc[i]==2)
  cross=tuple(bool(k&Rmask) and bool(k&Bmask) for k in MASKS)
  if sum(c for c,ok in zip(a,cross) if not ok)+nd>A:continue
  choices=[tuple((r,c-r) for r in range(c+1)) if not ok else tuple((r,s) for r in range(c+1) for s in range(c-r+1)) for c,ok in zip(a,cross)]
  for rb in product(*choices):
   R,S=zip(*rb);r,s=sum(R),sum(S)
   if r+s+nd>A or not(r or Rmask) or not(s or Bmask):continue
   if not nd and r>s:continue
   if any(Dc[i]==0 and ((not D[i]&Rmask and not sum(R[j] for j in X[i])) or (not D[i]&Bmask and not sum(S[j] for j in X[i]))) for i in range(3)):continue
   yield Dc,R,S

@cache(None)
def failfront(d,l,r,s,K,cap_sum,capx,capy):
 out=[];besty=capy+1
 for x in range(capx+1):
  hi=min(capy,cap_sum-x,besty-1)
  if hi<0:break
  for y in range(hi+1):
   if cost(M,b,g,(d,l),t,LG,t,t,r,s,x,y)>K:
    out.append((x,y));besty=y;break
  if besty==0:break
 return tuple(out)

@cache(None)
def lin2(f):
 if not f:return ((Q(0),Q(0)),)
 cand=set()
 # axis intercepts and intersections of x*a+y*b=1
 for x,y in f:
  if x:cand.add((Q(1,x),Q(0)))
  if y:cand.add((Q(0),Q(1,y)))
 for x,y in f:
  for u,v in f:
   det=x*v-y*u
   if det:
    a,b=Q(v-y,det),Q(x-u,det)
    if a>=0 and b>=0:cand.add((a,b))
 return tuple(sorted((a,b) for a,b in cand if all(a*x+b*y>=1 for x,y in f)))

def solve(a,D,d,l,threshold):
 e=M-sum(a);ts=tuple(set(m for m,h in lextraces(a,d,D,threshold)))
 if not ts:return Q(0),None
 # Pair-common set C, size l, is red-dominating in R.
 # At most q members of E can be in C in a counterexample.
 c0=cap(d,l,l,0);c1=cap(d,l,l,1)
 q=e-c0-1
 assert q>=0
 # Every exterior vertex not selected red in C has closed E coverage < e-c1.
 # Thus outside C its W-degree is at least d-(e-c1-2).
 tmin=d-e+c1+2
 # IMPORTANT: minimal representatives may undershoot trace degree. Construct
 # exact constrained minimal vectors rather than filter unconstrained minima.
 ts_good=tuple(set(m for m,h in lextraces(a,d,D,threshold,tmin)))
 if not ts_good:return Q(0),None
 ts=tuple(sorted(set(ts)|set(ts_good)))
 good=tuple(i for i,m in enumerate(ts) if m in ts_good)
 denom=tuple(prod(C(c,k) for c,k in zip(a,m)) for m in ts)
 @cache(None)
 def num(R):return tuple(prod(C(c-r,k) for c,r,k in zip(a,R,m)) for m in ts)
 for Dc,R,S in strategies(a,D):
  r,s=sum(R),sum(S);nd=sum(x!=0 for x in Dc);K=A-nd-r-s
  both=tuple(x+y for x,y in zip(R,S))
  pr=num(R);pb=num(S)
  cs=e if not any(num(both)) else 2*e
  f=failfront(d,l,r,s,K,cs,e if any(pr) else 0,e if any(pb) else 0)
  for al,be in lin2(f):
   den=al.denominator*be.denominator
   al0=al.numerator*be.denominator;be0=be.numerator*al.denominator
   # exact check; use Fraction only for the max candidates, early reject.
   z0=Q(0);z1=Q(0)
   reject=False
   for i in good:
    n=al0*pr[i]+be0*pb[i];de=den*denom[i]
    if n*e>=de:reject=True;break
    if n*z0.denominator>de*z0.numerator:z0=Q(n,de)
   if reject:continue
   if q:
    for i in range(len(ts)):
     n=al0*pr[i]+be0*pb[i];de=den*denom[i]
     if n*z1.denominator>de*z1.numerator:z1=Q(n,de)
   z=(e-q)*z0+q*z1
   if z<1:return z,(Dc,R,S,str(al),str(be))
 return None,None


@cache(None)
def cap(d,l,r,s):
 return max(y for y in range(M+1-r-s)
            if cost(M,b,g,(d,l),t,LG,t,t,r,s,0,y)<=A-t-r-s)

def clear_repairs():
 for f in (C,unionpq,expect_ok,lower,advance,cost): f.cache_clear()

def main():
    assert cap(10,4,4,0)==10
    assert cap(10,4,4,1)==6
    # For |R-C|=20 the terminal missing-incidence bounds improves to 3.
    terminal=[]
    for d,e in ((10,11),):
        misses=4*e-((d+1)*e-20*(e-7))
        total=(20-e)+misses//3+misses
        assert total==13
        assert total<4*4  # some singleton split has at most three deficits
        terminal.append(dict(d=d,e=e,missing=misses,deficit_sum=total))
    rows=[]
    for d,hi in ((10,12),):
        for u in range(10,hi+1):
            counts=Counter()
            worst=Q(0)
            for a in profiles(u):
                for D in valid_graphs(a):
                    if bin_close(a,9):
                        counts['bin']+=1
                        continue
                    z,w=solve(a,D,d,4,9)
                    if z is None:
                        raise AssertionError(('unclosed',d,u,a,D))
                    assert 0<=z<1
                    counts['empty' if w is None else 'score']+=1
                    worst=max(worst,z)
            row=dict(d=d,u=u,counts=dict(counts),worst=str(worst))
            rows.append(row)
            print(json.dumps(row,sort_keys=True),flush=True)
            lextraces.cache_clear();prob.cache_clear();failfront.cache_clear()
            clear_repairs()
    print(json.dumps(dict(status='PASS',residual_order=24,budget=11,
                         terminal=terminal,rows=rows),sort_keys=True),flush=True)

if __name__=='__main__': main()
