#!/usr/bin/env python3
"""Exact bounded-cost path cup-stacking frontier solver. All arithmetic integral."""
from bisect import bisect_left
from collections import defaultdict
from math import isqrt
import sys,time

def data(n):
    S=[1,3];c=[1,2]
    while S[-1]<n:
        c.append(2*c[-1]+c[-2]);S.append(S[-1]+c[-1])
    W=[0]+[2+bisect_left(S,i) for i in range(1,n)]
    B2=[0]
    for i in range(1,n):B2.append(B2[-1]+W[i])
    F=[0,1,3,4,6,9,11,12,14,17,19,22,24,27,31,32,34,37,39,42,44]
    for m in range(21,n):
        h=bisect_left(S,m);r=m-S[h-1]
        e=r%2 if h%2 else 2*(r%4 in (2,3))
        F.append((B2[m]+e)//2)
    return W,B2,F

def feasible(n,t,U,verbose=False):
    """Decide existence of a tree of weight <=U. Return exact edge certificate or None."""
    W,B2,F=data(n);D=2*U-B2[t]-B2[n-1-t]
    if D<0:return None
    if n==1:return ()
    # Width bound is valid for any strategy with defect <= D (not just optimal).
    # 32+D antichains per length bin, at most 128 edges in each antichain.
    width=min(n-1,2*isqrt(U)+2,30+D+128*(32+D)*max(0,(n-1).bit_length()-4))
    ed={}
    for u in range(n):
        if u==t:continue
        for v in range(n):
            if u==v:continue
            k=abs(u-v)
            delta=sorted((W[abs(x-v)]-W[abs(x-u)] for x in range(n) if x not in (u,v,t)),reverse=True)
            if len(delta)<k-1:continue
            d=2*k-W[k]-sum(delta[:k-1])
            assert d>=0
            if d<=D:ed[u,v]=d
    # Frontier DP: map each crossing edge set to labels (spent defect bound, cost).
    # For reconstruction keep the already introduced edges; dominance uses only
    # these two integral resources and the exact boundary state.
    dp={():[(0,0,())]}
    for i in range(n):
        start=time.time();nxt=defaultdict(list)
        for state,labels in dp.items():
            oldout=[v for u,v in state if u==i]
            assert len(oldout)<=1
            fixed=sum(abs(u-i) for u,v in state if v==i)
            live=tuple((u,v) for u,v in state if u!=i and v!=i)
            future_used={u for u,v in live if u>i}
            if i==t:
                outs=[(None,n-1-fixed,0,0,())]
            elif oldout:
                outs=[(None,abs(i-oldout[0])-1-fixed,0,0,())]
            else:
                outs=[(v,v-i-1-fixed,ed[i,v],v-i,((i,v),)) for v in range(i+1,n) if (i,v) in ed and v-i>fixed]
            for v,rem,d0,c0,extra0 in outs:
                if rem<0:continue
                candidates=[(j-i,ed[j,i],(j,i)) for j in range(i+1,n) if j not in future_used and j!=v and (j,i) in ed and j-i<=rem]
                # Since lengths are distinct, recursively enumerate partitions of rem.
                def parts(at,left,dl,el):
                    if left==0:
                        yield dl,el;return
                    if len(live)+len(extra0)+len(el)>=width:return
                    for b in range(at,len(candidates)):
                        k,d,e=candidates[b]
                        if k>left:break
                        if dl+d+d0<=D:yield from parts(b+1,left-k,dl+d,el+(e,))
                for d1,extra1 in parts(0,rem,0,()):
                    add=extra0+extra1;ns=tuple(sorted(live+add))
                    if len(ns)>width:continue
                    arr=nxt[ns]
                    for d,c,history in labels:
                        nd=d+d0+d1;nc=c+c0+rem
                        if nd>D or nc>U:continue
                        # Count outgoing edges chosen so far (including future sources).
                        hist=history+add
                        if nc+(n-1-len(hist))>U:continue
                        if any(d2<=nd and c2<=nc for d2,c2,_ in arr):continue
                        arr[:]=[(d2,c2,h2) for d2,c2,h2 in arr if not(nd<=d2 and nc<=c2)]
                        arr.append((nd,nc,hist))
        dp={s:l for s,l in nxt.items() if l}
        if verbose:print('step',i+1,'states',len(dp),'labels',sum(map(len,dp.values())),'sec',round(time.time()-start,3),flush=True)
        if not dp:return None
    if () not in dp:return None
    _,cost,E=min(dp[()],key=lambda x:x[1]);assert cost<=U
    assert len(E)==n-1 and len({u for u,v in E})==n-1
    inc=[0]*n
    for u,v in E:inc[v]+=abs(u-v)
    assert inc[t]==n-1 and all(abs(u-v)==1+inc[u] for u,v in E)
    return E

def exact(n,t,verbose=False):
    W,B2,F=data(n);lo=(B2[t]+B2[n-1-t]+1)//2;hi=F[t]+F[n-1-t]
    # If both bounds coincide, already exact. Otherwise query only the small gap.
    for U in range(lo,hi):
        E=feasible(n,t,U,verbose)
        if E is not None:return sum(abs(u-v) for u,v in E),E
    return hi,None

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='--check':
        N=int(sys.argv[2]) if len(sys.argv)>2 else 28
        for n in range(1,N+1):
            _,_,F=data(n)
            for t in range((n+1)//2):
                result,_=exact(n,t)
                assert result==F[t]+F[n-1-t],(n,t,result)
            print('PASS n',n,flush=True)
    else:
        n=int(sys.argv[1]);t=int(sys.argv[2]) if len(sys.argv)>2 else 0
        assert n>=1 and 0<=t<n
        W,B2,F=data(n);st=time.time();res,E=exact(n,t,'-v' in sys.argv)
        print('n',n,'target',t,'lower',(B2[t]+B2[n-1-t]+1)//2,'interval',F[t]+F[n-1-t],'exact',res,'time',round(time.time()-st,3),flush=True)
        if E is not None:print('edges',E)
