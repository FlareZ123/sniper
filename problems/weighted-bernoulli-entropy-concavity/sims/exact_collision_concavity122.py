#!/usr/bin/env python3
"""All positive real weights, n <= 6: exact cone enumeration + integer interval certificate.
No floating point is used in the proof checks. Run with arguments 2 3 4 5 6
(or no arguments for all). See ../im-results/exact-six-agent122.md.
"""
import itertools as it
import math
import sys
import time
from functools import lru_cache
from collections import Counter

def require(test, message):
    if not test:
        raise ArithmeticError(message)

def primitive(v):
    g=math.gcd(*v)
    return tuple(x//g for x in v)

def intersect(rs, vals):
    # Intersect a cone in the nonnegative orthant with f.d=0.
    z=[r for r,x in zip(rs,vals) if x==0]
    pos=[(r,x) for r,x in zip(rs,vals) if x>0]
    neg=[(r,-x) for r,x in zip(rs,vals) if x<0]
    z.extend(primitive(tuple(y*u+x*v for u,v in zip(r,s)))
             for r,x in pos for s,y in neg)
    if not any(r[0]>0 for r in z):
        return None
    # In a kernel cone in the nonnegative orthant, extreme rays are
    # precisely the nonzero kernel vectors of inclusion-minimal support.
    masks={}
    for r in z:
        m=sum(1<<j for j,x in enumerate(r) if x)
        masks.setdefault(m,set()).add(r)
    out=[];kept=[]
    for m in sorted(masks,key=int.bit_count):
        if any(m&k==k for k in kept):
            continue
        require(len(masks[m])==1,"nonunique minimal-support primitive ray")
        kept.append(m);out.append(next(iter(masks[m])))
    return tuple(sorted(out))

def flat_enum(n):
    # Sorted positive weights w_j=sum_{i<=j} d_i, d_i>=0, d_0>0.
    forms=set()
    for e in it.product((-1,0,1),repeat=n):
        if -1 not in e or 1 not in e:
            continue
        f=tuple(sum(e[i:]) for i in range(n))
        sign=1 if next(x for x in f if x)>0 else -1
        f=tuple(sign*x for x in f)
        # Such a form cannot vanish on a cone point with d_0>0.
        if f[0]>0 and min(f)>=0:
            continue
        forms.add(f)
    forms=sorted(forms)
    root=tuple(sorted(tuple(int(i==j) for j in range(n)) for i in range(n)))
    todo=[root];seen={root};hist=set();processed=0
    while todo:
        rs=todo.pop();processed+=1
        # The ray-evaluation vector identifies subset sums that are
        # identically equal on this cone. A generic positive point
        # has precisely these equalities.
        ww=[tuple(sum(v[:j+1]) for v in rs) for j in range(n)]
        groups={}
        for s in range(1<<n):
            key=tuple(sum(ww[j][i] for j in range(n) if (s>>j)&1)
                      for i in range(len(rs)))
            h=groups.setdefault(key,[0]*(n+1));h[s.bit_count()]+=1
        hist.add(tuple(sorted(map(tuple,groups.values()))))
        if len(rs)>1:
            for f in forms:
                vals=[sum(x*y for x,y in zip(f,r)) for r in rs]
                if not any(vals):
                    continue
                z=intersect(rs,vals)
                if z is not None and z not in seen:
                    seen.add(z);todo.append(z)
    return processed,sorted(hist)

# Probability interval bounds scaled by Q; log bounds scaled by L.
K=160;Q=1<<K;L=1<<80;NLOG=30
def ceil(a,b):
    return -((-a)//b)

def atanh_log(num,den):
    # Enclose 2 atanh(num/den), where 0<=num/den<=1/3.
    require(0<=3*num<=den,"log series range")
    lo=num*L//den;hi=ceil(num*L,den)
    ul=lo*lo//L;uh=ceil(hi*hi,L)
    a,b=lo,hi;sl=sh=0
    for j in range(NLOG):
        sl+=2*a//(2*j+1);sh+=ceil(2*b,2*j+1)
        a=a*ul//L;b=ceil(b*uh,L)
    # tail <= 2*(1/3)^(2N+1)/((2N+1)*(1-1/9))
    sh+=ceil(18*L,8*(2*NLOG+1)*3**(2*NLOG+1))
    return sl,sh

LOG2=atanh_log(1,3)
@lru_cache(maxsize=500000)
def logbound(x):
    require(0<x<=Q,"log argument")
    i=x.bit_length()-1;e=i-K;b=1<<i
    lo,hi=atanh_log(x-b,x+b)
    return lo+e*LOG2[1],hi+e*LOG2[0]

@lru_cache(maxsize=50000)
def monomials(n,a,b):
    out=[]
    for m in (n,n-1,n-2):
        if m<0:
            out.append([]);continue
        if m==0:
            out.append([(Q,Q)]);continue
        den=Q**(m-1)
        out.append([(a**k*(Q-b)**(m-k)//den,
                     ceil(b**k*(Q-a)**(m-k),den)) for k in range(m+1)])
    return out

def coeff_der(c):
    n=len(c)-1
    return tuple((j+1)*c[j+1]-(n-j)*c[j] for j in range(n))

def linbound(c,bb):
    l=h=0
    for x,(a,b) in zip(c,bb):
        if x>=0:
            l+=x*a;h+=x*b
        else:
            l+=x*b;h+=x*a
    return l,h

@lru_cache(maxsize=1000000)
def term(c,a,b):
    n=len(c)-1;bb,db,eb=monomials(n,a,b)
    ql,qh=linbound(c,bb);qh=min(qh,Q)
    require(0<ql<=qh,"probability interval")
    d=coeff_der(c);dl,dh=linbound(d,db)
    el,eh=linbound(coeff_der(d),eb)
    # -log q interval (scaled L)
    nl=-logbound(qh)[1];nh=-logbound(ql)[0];nl=max(0,nl)
    upper=ceil(max(el*nl,el*nh,eh*nl,eh*nh),L)
    dmin=0 if dl<=0<=dh else min(abs(dl),abs(dh))
    return upper-dmin*dmin//qh

def certify(hist,delta,maxdepth=30):
    todo=[(delta,Q//2,0)];done=0;worst=-Q*10**10;depth=0
    mult=Counter(hist)
    while todo:
        a,b,d=todo.pop()
        u=sum(k*term(c,a,b) for c,k in mult.items())
        if u<0:
            done+=1;worst=max(worst,u);depth=max(depth,d);continue
        require(d<maxdepth,"interval certificate did not close")
        m=(a+b)//2
        require(a<m<b,"bisection precision")
        todo.append((a,m,d+1));todo.append((m,b,d+1))
    return done,worst,depth

EXPECTED={2:(2,2,43,5),3:(7,5,205,6),4:(36,23,1159,6),
          5:(695,216,11908,7),6:(69806,6767,396826,8)}

def main():
    for n in list(map(int,sys.argv[1:])) or list(range(2,7)):
        require(n in EXPECTED,"n outside certified range")
        t=time.monotonic();cones,hists=flat_enum(n)
        total=0;worst=-Q*10**10;depth=0
        # Analytic tail criterion: 4n(n-1)delta log(1/delta)<1,
        # since log 2<1; also delta <=1/(2n).
        require(4*n*(n-1)*16<2**16 and 2*n<=2**16,"tail criterion")
        for h in hists:
            d,u,dep=certify(h,Q>>16)
            total+=d;worst=max(worst,u);depth=max(depth,dep)
        require((cones,len(hists),total,depth)==EXPECTED[n],"replay count mismatch")
        require(worst<0,"nonnegative certified upper bound")
        print("CERTIFIED",n,"cones",cones,"histograms",len(hists),
              "intervals",total,"maxdepth",depth,"worst_scaled",worst,
              "scale",Q,"seconds",round(time.monotonic()-t,3),flush=True)
        term.cache_clear();monomials.cache_clear();logbound.cache_clear()
if __name__=="__main__":
    main()
