#!/usr/bin/env python3
"""Exact all-first-height / all-cubic-power certificate for 3 nonunit columns, fixed unit tail."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations
from math import comb
import argparse,time
from one_tail_poly_agent36 import add,linmul,certify,multinomial,Stats

@lru_cache(None)
def choices(v,r):
    out=Counter()
    inds=[i for i,x in enumerate(v) if x]
    for z in (r-1,r):
        if z>len(inds):continue
        for S in combinations(inds,z):
            v1=list(v)
            for i in S:v1[i]-=1
            out[tuple(sorted(v1,reverse=True))]+=1
    return tuple(out.items())

@lru_cache(maxsize=500000)
def countpoly(lower,counts):
    # lower already sorted; zeros don't affect counts.
    if not counts or not any(counts):
        return (0,)*sum(lower)+(multinomial(lower),)
    r=len(counts)+1
    if counts[-1]==0:return countpoly(lower,counts[:-1])
    if r>1+sum(x>0 for x in lower):return ()
    rem=counts[:-1]+(counts[-1]-1,)
    ans=()
    for v,m in choices(lower,r):
        ans=add(ans,countpoly(v,rem),m)
    return ans

@lru_cache(None)
def shape_terms(b,c,h):
    a=(None,b,c)+(1,)*h;w=len(a);out=Counter()
    def walk(i,remain,lower,sign):
        if i==0:
            j=remain[0];out[(j,tuple(sorted(lower,reverse=True)))]+=sign
            return
        for p,j in enumerate(remain):
            k=a[i]+j-i
            if k>=0:walk(i-1,remain[:p]+remain[p+1:],lower+(k,),sign*(-1 if (len(remain)-1-p)%2 else 1))
    walk(w-1,tuple(range(w)),(),1)
    ts=[]
    for (d,v),sig in out.items():
        if not sig:continue
        m=sum(x*y for x,y in combinations(v,2));k=d*m+sum(x*y*z for x,y,z in combinations(v,3))
        ts.append((sig,v,m,k,d))
    return tuple(ts)

@lru_cache(None)
def intervals(b,c,h):
    ts=shape_terms(b,c,h)
    nodes=sorted(set((t[2],t[3]) for t in ts)|{(0,0)})
    cuts={b}
    for (m,k),(n,l) in combinations(nodes,2):
        if m!=n:
            a=(l-k)//(m-n)+1
            if a>b:cuts.add(a)
    cuts=sorted(cuts);out=[]
    for i,A in enumerate(cuts):
        B=cuts[i+1]-1 if i+1<len(cuts) else None
        order=tuple(sorted(nodes,key=lambda v:(v[0]*A+v[1],v[0])))
        assert order[0]==(0,0)
        if B is not None:assert all(x[0]*B+x[1]<=y[0]*B+y[1] for x,y in zip(order,order[1:]))
        else:assert all(x[0]<=y[0] for x,y in zip(order,order[1:]))
        out.append((A,B,order))
    return out

def contents(w,E):
    def go(r,e,rev):
        if r==1:yield tuple(reversed(rev));return
        maxm=min(e//(r-1),1) if r==w else e//(r-1)
        for m in range(maxm+1):yield from go(r-1,e-m*(r-1),rev+(m,))
    return go(w,E,())

def powlin(p,m,k,d):
    for _ in range(d):p=linmul(p,m,k)
    return p

def certify_content(b,c,h,counts,p,off,A0,d,stats):
    ctx=(b,c,h,counts,d)
    for e in range(1,d):
        M=()
        for (m,k),pp in p.items():M=add(M,powlin(pp,m,k+m*off,e))
        certify(M,A0-off,None,stats,ctx+('moment',e))
    for lo,hi,order in intervals(b,c,h):
        lo=max(lo,A0)
        if hi is not None and lo>hi:continue
        stats['intervals']+=1
        # H_j is the translated moment of the suffix at the right node.
        H=[()]*(d+1)
        for j in range(len(order)-2,-1,-1):
            ml,kl=order[j];mr,kr=order[j+1];dm=mr-ml;dk=kr-kl+dm*off
            H[0]=add(H[0],p[mr,kr])
            # binomial translation: B_k = sum binom(d-k,i) Delta^(d-k-i) H_(k+i)
            # include k=0, ..., d-1; k=d is the next interval's k=0.
            for k in range(d):
                Q=()
                for i in range(d-k+1):Q=add(Q,powlin(H[k+i],dm,dk,d-k-i),comb(d-k,i))
                certify(Q,lo-off,None if hi is None else hi-off,stats,ctx+('bernstein',lo,hi,j,k))
            HH=[() for _ in range(d+1)]
            for k in range(d+1):
                for i in range(k+1):HH[k]=add(HH[k],powlin(H[i],dm,dk,k-i),comb(k,i))
            H=HH

def certify_tail(b,c,h,stats,dmax):
    ts=shape_terms(b,c,h);E=b+c+h;w=3+h
    for counts in contents(w,E):
        off=sum((r+2)*m for r,m in enumerate(counts))-E;A0=max(b,off)
        p=defaultdict(tuple)
        for sig,v,m,k,d in ts:p[m,k]=add(p[m,k],countpoly(v,counts),sig)
        stats['contents']+=1
        for d in range(2,dmax+1):
            ss=Stats()
            try:certify_content(b,c,h,counts,p,off,A0,d,ss)
            except AssertionError as e:
                if d==dmax:raise
                stats['degree'+str(d)+'_fail']+=1
                if stats['degree'+str(d)+'_fail']==1:print('fallback',e,flush=True)
                continue
            for k,v in ss.items():stats[k]=max(stats[k],v) if k=='max_shift' else stats[k]+v
            stats['degree'+str(d)+'_pass']+=1
            break
    stats['tails']+=1
    stats['terms']+=len(ts)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--h',type=int,required=True);p.add_argument('--dmax',type=int,default=5);p.add_argument('--bmin',type=int,default=3);p.add_argument('--bmax',type=int,default=5);p.add_argument('--cmin',type=int,default=3);p.add_argument('--cmax',type=int);a=p.parse_args();assert a.h>=1 and a.bmin>=a.cmin>=3
    total=Stats();start=time.monotonic()
    for b in range(a.bmin,a.bmax+1):
        for c in range(a.cmin,min(b,a.cmax or b)+1):
            s=Stats();certify_tail(b,c,a.h,s,a.dmax)
            print('tail',b,c,a.h,dict(s),'elapsed',round(time.monotonic()-start,3),flush=True)
            for k,v in s.items():total[k]=max(total[k],v) if k=='max_shift' else total[k]+v
    print('CERTIFICATE PASS',vars(a),dict(total),'elapsed',round(time.monotonic()-start,3),flush=True)
