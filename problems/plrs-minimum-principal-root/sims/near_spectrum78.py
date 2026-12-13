#!/usr/bin/env python3
"""Independent exact budget check for the near-minimum PLRS root spectrum.
Every arithmetic operation is integral. See accompanying proof.
"""
from functools import lru_cache
from math import comb
import sys

def params(L, extra=1):
    W=(L*(L+1)+3)//4+1
    B=W+extra
    Q=10**12
    lo,hi=Q,3*Q
    assert (hi-Q)*hi**(L-1)>B*Q**L
    while hi-lo>1:
        m=(lo+hi)//2
        if (m-Q)*m**(L-1)<=B*Q**L: lo=m
        else: hi=m
    assert (lo-Q)*lo**(L-1)<=B*Q**L<(hi-Q)*hi**(L-1)
    cost={i:lo**(L-i)*Q//Q**(L-i) for i in range(2,L+1)}
    return W,B*Q,cost

def exact_gap(c):
    L=len(c); h=[]; gaps=[]; total=0; seen=set()
    for n in range(1000):
        x=int(n<L)+sum(a*h[n-j] for j,a in enumerate(c,1) if j<=n)
        b=1+total-x
        if b<0:return False,n,b
        h.append(x);gaps.append(b);total+=x
        if len(h)>=L:
            state=tuple(gaps[-L:])
            if sum(c)<=L+1 or min(state)>0 or state in seen:return True,n,b
            seen.add(state)
    raise RuntimeError(('unclosed',c))

def check_small(L):
    W,C,cost=params(L); total=0; max_n=0
    def rec(c,s,w):
        nonlocal total,max_n
        i=len(c)+1
        if i>L:
            if sum(c[-2:])>=W:return
            total+=1
            ok,n,b=exact_gap(c)
            if not ok: raise AssertionError((L,c,n,b))
            max_n=max(max_n,n)
            return
        for x in range(int(i==L),min(s,w//cost[i])+1):
            rec(c+[x],s-x,w-x*cost[i])
    rec([1],W,C)
    return total,max_n

def check_large_finite(L):
    W,C,cost=params(L)
    allowed=[i for i in range(2,L+1) if cost[i]<=C]
    m=min(allowed)
    # Independent coefficient form: two shifted binomial coefficients.
    @lru_cache(None)
    def g(k,r):
        if r<0:return 0
        return 2*comb(r+k+1,k+2)-comb(r+k+2,k+2)
    @lru_cache(None)
    def lower(k,r):
        v0=g(k,r)-g(k,r-L)+int(k==0)
        early=0; late=0; ratio=0; coord=0; early_expensive=True
        for i in allowed:
            if i>r:break
            v=max(0,-lower(k+1,r-i))
            if i>=L-1:late=max(late,v)
            else:
                early=max(early,v)
                if v and cost[i]<=2*10**12:early_expensive=False
            ratio=max(ratio,C*v//cost[i])
            coord+=C//cost[i]*v
        # All total non-first coefficients <= W, and last two <= W-1.
        count_bound=W*early+(W-1)*max(late-early,0)
        # If total is W, premium above the per-unit cost Q is <= Q.
        # Thus a positive-loss early lag of cost > 2Q is impossible.
        # Otherwise total <= W-1. In either case max-loss * (W-1) is safe.
        if early_expensive: count_bound=min(count_bound,(W-1)*max(early,late))
        return v0-min(count_bound,ratio,coord)
    vals=[lower(0,n) for n in range(2*L+2)]
    bad=[(n,v) for n,v in enumerate(vals) if v<0 or (n>=L+2 and v==0)]
    return bad,lower.cache_info().currsize,min(vals[L+2:]),m

if __name__=='__main__':
    totals=0;states=0; margin=None
    for L in range(4,9):
        n,max_n=check_small(L);totals+=n;print('small',L,n,max_n,flush=True)
    bad_all=[]
    for L in range(9,256):
        bad,num,ma,m=check_large_finite(L);states+=num
        if bad:bad_all.append((L,bad)); print('FAIL lower',L,bad,flush=True)
        if L%25==0 or L==255: print('middle',L,'m',m,'states',num,'margin',ma,flush=True)
        margin=ma if margin is None else min(ma,margin)
    print('summary',totals,states,margin,'bad:',bad_all)
    assert not bad_all
