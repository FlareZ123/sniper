#!/usr/bin/env python3
"""Maximum disconnected-subinterval rank and occurrence exchange thresholds.

Uses the finite obstruction module only for elementary permutation helpers.
The algorithm for maximum rank does not enumerate the downset of the top.
"""
from functools import lru_cache
from collections import defaultdict
import argparse
from separable_interval_obstructions83 import (
    standardize, combine, is_separable, indecomp, inflate, separating_cut,
    occurs_separable, downset, direct_dup_lowers, actual_disconnected, sep,
)


@lru_cache(None)
def cuts(t, sign):
    """All nonempty opposite quadrants of all position/value cuts."""
    out=set()
    for i in range(1,len(t)):
        for a in range(1,len(t)):
            x=tuple(v for v in t[:i] if (v<a)==(sign=='+'))
            y=tuple(v for v in t[i:] if (v>=a)==(sign=='+'))
            if x and y:
                out.add((standardize(x),standardize(y)))
    return tuple(sorted(out))


@lru_cache(None)
def required_splits(rho, sign):
    """Splits of an occurrence of rho at a signed binary root."""
    n=len(rho)
    out={((),rho),(rho,())}
    for k in range(1,n):
        if max(rho[:k])==k-1 if sign=='+' else min(rho[:k])==n-k:
            out.add((standardize(rho[:k]),standardize(rho[k:])))
    return tuple(sorted(out))


def longer(a,b):
    if a is None:return b
    if b is None:return a
    return max(a,b,key=lambda p:(len(p),p))


@lru_cache(None)
def common(x,y,rho,root='*'):
    """Longest common nonempty separable pattern containing rho.

    root='+' or '-' requires that signed proper root cut; '*' is unrestricted.
    Returning None means infeasible. State words are standardized subrectangles.
    """
    if len(x)>len(y):return common(y,x,rho,root)
    if not x or len(rho)>len(x):return None
    if root!='*' and len(x)<2:return None
    best=(0,) if root=='*' and len(rho)<=1 else None
    for sign in ('+','-') if root=='*' else (root,):
        for x1,x2 in cuts(x,sign):
            for y1,y2 in cuts(y,sign):
                bound=min(len(x1),len(y1))+min(len(x2),len(y2))
                if best is not None and bound<=len(best):continue
                for r1,r2 in required_splits(rho,sign):
                    if len(r1)>min(len(x1),len(y1)) or len(r2)>min(len(x2),len(y2)):continue
                    h1=common(x1,y1,r1)
                    if h1 is None:continue
                    h2=common(x2,y2,r2)
                    if h2 is None:continue
                    best=longer(best,combine(h1,h2,sign))
                    if len(best)==len(x):return best
    return best


@lru_cache(None)
def best_double(text,rho,sign):
    """Longest e-indecomposable h, |h|>=3, rho<=h, h e h<=text."""
    need=max(3,len(rho))
    if len(text)<2*need:return None
    opp='-' if sign=='+' else '+'
    best=None
    for x,y in cuts(text,sign):
        if min(len(x),len(y))<need:continue
        if best is not None and min(len(x),len(y))<=len(best):continue
        h=common(x,y,rho,opp)
        if h is not None and len(h)>=3:
            best=longer(best,h)
    return best


@lru_cache(None)
def marked_match(q,mark,rho,sign,text):
    """Inflate marked leaf of q by h sign h, maximizing |h|."""
    if len(text)<len(q)-1+2*max(3,len(rho)):return None
    if len(q)==1:return best_double(text,rho,sign)
    k,sg=separating_cut(q)
    q1,q2=standardize(q[:k]),standardize(q[k:])
    best=None
    for x,y in cuts(text,sg):
        if mark<k:
            if occurs_separable(q2,y):
                best=longer(best,marked_match(q1,mark,rho,sign,x))
        else:
            if occurs_separable(q1,x):
                best=longer(best,marked_match(q2,mark-k,rho,sign,y))
    return best


@lru_cache(None)
def max_disconnected(s,t):
    """Return (rank, a, b) for a maximum-rank disconnected subinterval.

    Baseline (2,None,None) indicates none of rank >=3. Polynomial rectangle
    DPs only: never constructs the pattern downset of t.
    """
    m=len(s)
    if len(t)-m<3:return 2,None,None
    best=(2,None,None)
    def try_gap(i,j,a,rho):
        nonlocal best
        q=inflate(s,i,j,a,(0,))
        if not is_separable(q):return
        if len(t)-len(q)+1 < 2*max(3,len(rho),best[0]+1):return
        for sign in ('+','-'):
            h=marked_match(q,i,rho,sign,t)
            if h is not None and len(h)>best[0]:
                best=(len(h),inflate(s,i,j,a,h),inflate(s,i,j,a,combine(h,h,sign)))
    for i in range(m+1):
        for a in range(m+1):try_gap(i,i,a,())
        for j in range(i+1,m+1):
            seg=s[i:j];a=min(seg)
            if max(seg)-a==j-i-1:try_gap(i,j,a,tuple(v-a for v in seg))
    return best


@lru_cache(None)
def all_occurrence_masks(t):
    out=defaultdict(list)
    n=len(t)
    for mask in range(1<<n):
        s=standardize(tuple(t[i] for i in range(n) if mask>>i&1))
        out[s].append(mask)
    return dict(out)


def exchange_threshold(masks):
    """Minimum exchange size for connectivity; exact Kruskal bottleneck."""
    n=len(masks)
    if n<=1:return 0
    parents=list(range(n)); count=n
    def root(i):
        while i!=parents[i]:
            parents[i]=parents[parents[i]];i=parents[i]
        return i
    edges=sorted(((masks[i]^masks[j]).bit_count()//2,i,j)
                 for i in range(n) for j in range(i))
    for d,i,j in edges:
        a,b=root(i),root(j)
        if a!=b:
            parents[a]=b;count-=1
            if count==1:return d
    raise AssertionError('Complete graph did not connect')


@lru_cache(None)
def true_maps(t,exact):
    """Independent exhaustive maximum D and exchange E for every lower."""
    d=downset(t);D={s:2 for s in d};E=dict(D)
    direct=({s for s in d if len(t)-len(s)>=3 and actual_disconnected(s,t)}
            if exact else direct_dup_lowers(t))
    for a in direct:
        r=len(t)-len(a)
        for s in downset(a):D[s]=max(D[s],r)
    for a,masks in all_occurrence_masks(t).items():
        e=exchange_threshold(masks)
        for s in downset(a):E[s]=max(E[s],e)
    for i in range(len(t)):
        c=standardize(t[:i]+t[i+1:]);Dc,Ec=true_maps(c,exact)
        for s in Dc:
            D[s]=max(D[s],Dc[s]);E[s]=max(E[s],Ec[s])
    return D,E


def census(maxn=8,dpn=7,exactn=7):
    total=0
    for n in range(1,maxn+1):
        tested=dpchecked=obstructed=0;maxrank=2
        for t in sep(n):
            D,E=true_maps(t,n<=exactn)
            assert D==E,(t,D,E)
            for s,r in D.items():
                if not s or n-len(s)<3:continue
                tested+=1;obstructed+=r>2;maxrank=max(maxrank,r)
                if n<=dpn:
                    rr,a,b=max_disconnected(s,t)
                    assert rr==r,(s,t,r,rr,a,b)
                    if rr>2:
                        assert s in downset(a) and b in downset(t)
                        assert a in direct_dup_lowers(b) and len(b)-len(a)==rr
                    dpchecked+=1
        total+=tested
        print(f'n={n} tops={len(sep(n))} intervals={tested} maxDP={dpchecked} obstructed={obstructed} maxrank={maxrank}',flush=True)
    print(f'PASS total={total}',flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--maxn',type=int,default=8)
    ap.add_argument('--dpn',type=int,default=7)
    ap.add_argument('--exactn',type=int,default=7)
    a=ap.parse_args();census(a.maxn,a.dpn,a.exactn)
