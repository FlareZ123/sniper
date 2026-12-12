#!/usr/bin/env python3
"""Exact adjacent-subtree transfer for saturated 1221 units.
A fixed cap Q bounds the number of extras in each root-child subtree.
All computations use integer counts.  Requires minimum_insert121.py.
"""
from collections import Counter,defaultdict
from itertools import combinations
from functools import lru_cache
import argparse
from minimum_insert121 import describe,build,insertions,connected


@lru_cache(None)
def shapes(Q):
    words=[()];out=[]
    # One-base slice: put its root marker in any gap of the extra diagram.
    for q in range(Q+1):
        for w in words:
            for j in range(len(w)+1):
                out.append((3*q,)+w[:j]+(3*q+1,)+w[j:]+(3*q+2,))
        if q<Q:words=[build(w,i,j,k) for w in words for i,j,k,b in insertions(describe(w))]
    return tuple(out)


@lru_cache(None)
def profile(w):
    d=describe(w);n,f,m,l,par,anc,active,free,bases,extra,*_=d
    assert len(bases)==1 and bases[0]==n-1
    # marker event has its parent rank; other events have owner rank and free bit
    tokens=[]
    for h,x in enumerate(w,1):
        a,b=divmod(x,3)
        tokens.append((1 if b==1 else 0,par[a] if b==1 else a,free[h]-free[h-1]))
    return n,m[bases[0]],tuple(active),tuple(tokens),2*n-free[-1]


def polyadd(a,b,shift=0,mult=1):
    for i,c in b.items():a[i+shift]+=mult*c


@lru_cache(None)
def kernel(W,V,order,weighted=True,active_only=True):
    """order is tuple of 0 (rank from W) / 1 (rank from V), smallest first.
    Count positive crossed seams, summing all prefix/suffix cuts and shuffles.
    No cross-marker condition is approximated; root markers excluded by cuts.
    """
    m,M,A,X,eW=profile(W);n,F,B,Y,eV=profile(V)
    a=[i for i,x in enumerate(order) if x==0];b=[i for i,x in enumerate(order) if x==1]
    assert len(a)==m and len(b)==n
    infinity=m+n+1
    a.append(infinity);b.append(infinity)
    P=Counter()
    # W suffix begins at index s (number of preceding W tokens); V prefix ends at r.
    for s in range(M,len(W)):
        for r in range(1,F):
            if active_only and s==len(W)-1 and r==1:continue
            # DP on consumed-token counts, with V.open first, W.close last.
            dp={(s,0):Counter({0:1})}
            for i in range(s,len(W)+1):
                for j in range(r+1):
                    cur=dp.get((i,j))
                    if not cur:continue
                    if j<r and i<len(W):
                        marker,rank,free=Y[j];foreign=a[A[i]]
                        if not marker or foreign==infinity or b[rank]<foreign:
                            inc=int(weighted and free and foreign<b[rank])
                            dst=dp.setdefault((i,j+1),Counter());polyadd(dst,cur,inc)
                    if i<len(W) and j>0 and (i<len(W)-1 or j==r):
                        marker,rank,free=X[i];foreign=b[B[j]]
                        if not marker or foreign==infinity or a[rank]<foreign:
                            inc=int(weighted and free and foreign<a[rank])
                            dst=dp.setdefault((i+1,j),Counter());polyadd(dst,cur,inc)
            polyadd(P,dp.get((len(W),r),{}))
    return P


@lru_cache(None)
def compositions(n,k):
    if k==1:return ((n,),)
    return tuple((a,)+b for a in range(n+1) for b in compositions(n-a,k-1))


@lru_cache(None)
def orders(d,e):
    out=[]
    for ix in combinations(range(d+e),d):
        s=set(ix);out.append(tuple(0 if i in s else 1 for i in range(d+e)))
    return tuple(out)


@lru_cache(maxsize=32768)
def next_gaps(g,order):
    """Every order-preserving old-label injection with specified terminal/new
    interleaving occurs once. g counts all old nonteminal labels in d+1 gaps.
    Output the e+1 gap counts for the new terminal ranks.
    """
    d=len(g)-1;e=len(order)-d
    # Number of new ranks in each gap of the old terminal ranks.
    blocks=[0]*(d+1);p=0
    for x in order:
        if x==0:p+=1
        else:blocks[p]+=1
    def rec(j,h,current):
        if j==d+1:
            yield tuple(h+[current]);return
        for row in compositions(g[j],blocks[j]+1):
            if blocks[j]:
                H=h+[current+row[0]]+list(row[1:-1]);c=row[-1]
            else:H=h;c=current+row[0]
            if j<d:c+=1
            yield from rec(j+1,H,c)
    return tuple(rec(0,[],0))


def transfer(Q,pmax,nmax,weighted=True,verbose=True):
    S=shapes(min(Q,nmax-1));prof=[profile(w) for w in S]
    bysize=defaultdict(list)
    for i,(d,*_) in enumerate(prof):bysize[d].append(i)
    # state (terminal shape index, rank gap tuple) -> endpoint exponent polynomial
    cur={}
    for i,(d,M,A,X,e) in enumerate(prof):
        if d<=nmax:cur[i,(0,)*(d+1)]=Counter({e if weighted else 0:1})
    tables={}
    for p in range(1,pmax+1):
        h=Counter()
        for (i,g),P in cur.items():
            n=sum(g)+len(g)-1
            for e,c in P.items():h[n,p,e]+=c
        tables.update(h)
        if verbose:print('P',p,'states',len(cur),'total',sum(h.values()),flush=True)
        if p==pmax:break
        dst={}
        for (i,g),P in cur.items():
            d=len(g)-1;n=sum(g)+d
            for j in (j for e in range(1,min(Q+1,nmax-n)+1) for j in bysize[e]):
                e,*_,iv=prof[j]
                for order in orders(d,e):
                    K=kernel(S[i],S[j],order,weighted)
                    if not K:continue
                    PK=Counter()
                    for a,c in P.items():polyadd(PK,K,a+(iv if weighted else 0),c)
                    for h in next_gaps(g,order):
                        T=dst.setdefault((j,h),Counter());polyadd(T,PK)
        cur=dst
    return tables


def direct(nmax,Q):
    words=[()];out=Counter()
    for n in range(1,nmax+1):
        words=[build(w,i,j,k) for w in words for i,j,k,b in insertions(describe(w))]
        for w in words:
            d=describe(w)
            if not connected(d):continue
            par=d[4];sizes=Counter()
            for a in range(n):
                while par[a]!=n:a=par[a]
                sizes[a]+=1
            if max(sizes.values())<=Q+1:out[n,len(d[8]),2*n-d[7][-1]]+=1
    return out


def gap_check(maxn):
    count=0
    for n in range(1,maxn+1):
        for d in range(1,min(3,n)+1):
            for terminal in combinations(range(n),d):
                g=(terminal[0],)+tuple(terminal[i+1]-terminal[i]-1 for i in range(d-1))+(n-1-terminal[-1],)
                for e in range(1,4):
                    actual=Counter()
                    for order in orders(d,e):
                        for h in next_gaps(g,order):actual[order,h]+=1
                    expected=Counter()
                    for new in combinations(range(n+e),e):
                        old=[x for x in range(n+e) if x not in new];t=[old[x] for x in terminal]
                        order=tuple(0 if x in t else 1 for x in sorted(t+list(new)))
                        h=(new[0],)+tuple(new[i+1]-new[i]-1 for i in range(e-1))+(n+e-1-new[-1],)
                        expected[order,h]+=1
                    assert actual==expected,(n,d,e,g,actual,expected)
                    count+=sum(expected.values())
    return count


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--Q',type=int,default=2);ap.add_argument('--pmax',type=int,default=5);ap.add_argument('--nmax',type=int,default=5);ap.add_argument('--unweighted',action='store_true');ap.add_argument('--check',type=int,default=4);a=ap.parse_args()
    if a.check:
        for Q in range(min(a.Q,a.check-1)+1):
            H=transfer(Q,a.check,a.check,True,False);D=direct(a.check,Q)
            assert Counter(H)==D,(Q,H,D)
        print('exact checks PASS, rank injections',gap_check(6),flush=True)
    H=transfer(a.Q,a.pmax,a.nmax,not a.unweighted)
    for (n,p,e),c in sorted(H.items()):print('H',n,p,e,c)
