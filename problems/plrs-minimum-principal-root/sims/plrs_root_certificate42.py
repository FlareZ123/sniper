#!/usr/bin/env python3
"""Exact finite part of the proof of Boldyriew et al. Conjecture 4.9.
Only Python arbitrary-precision integer arithmetic. See accompanying manuscript.
"""
from math import comb
from functools import lru_cache

SCALE = 10**9

@lru_cache(None)
def G(k,r):
    if r<0: return 0
    return (r-k-2)*comb(r+k+1,k+1)//(k+2)

def F(k,r,L):
    return G(k,r)-G(k,r-L)

def weight_data(L):
    W=(L*(L+1)+3)//4+1
    # Rational lower bound p/SCALE <= lambda_L, by monotonicity of
    # (x-1)*x^(L-1), exact integer comparison, including exact equality.
    lo,hi=SCALE,4*SCALE
    rhs=W*SCALE**L
    while hi-lo>1:
        p=(lo+hi)//2
        if (p-SCALE)*p**(L-1)<=rhs: lo=p
        else: hi=p
    # Integer costs underapproximate SCALE*lambda_L^(L-i).
    weights=[0]+[SCALE*lo**(L-i)//SCALE**(L-i) for i in range(1,L+1)]
    return W,lo,weights

def check_small(L):
    W,p,w=weight_data(L)
    cap=W*SCALE
    # c1=1. For L=2, c1>=2 forces lambda>=1+sqrt(2)>lambda_2;
    # for L>=3 lambda_L<=2, so c1>=2 also excluded.
    count=0;worst=0
    def recurse(i,remaining,remaining_count,c):
        nonlocal count,worst
        if i<=L:
            for x in range(int(i==L),min(remaining//w[i],remaining_count)+1):
                recurse(i+1,remaining-w[i]*x,remaining_count-x,c+[x])
            return
        count+=1
        h=[];b=[];total=0;seen=set()
        for n in range(1000):
            hn=(1 if n<L else 0)+sum(c[j-1]*h[n-j] for j in range(1,min(n,L)+1))
            bn=1+total-hn
            assert bn>=0,(L,c,n,bn)
            h.append(hn);b.append(bn);total+=hn
            if n>=L-1:
                state=tuple(b[-L:])
                if sum(c)<=L+1 or min(state)>0 or state in seen:
                    worst=max(worst,n+1)
                    return
                seen.add(state)
        raise AssertionError(('unresolved',L,c))
    recurse(2,cap,W-1,[1]);return count,worst,p

def check_middle(L):
    W,p,w=weight_data(L);N=W-1;cap=W*SCALE
    m=next(i for i in range(2,L+1) if w[i]<=cap)
    lim=2*L+1
    @lru_cache(None)
    def lb(k,r):
        f=F(k,r,L)+(1 if k==0 else 0)
        if r<m:return f
        # All coefficients outside the allowed lag range are zero. For any
        # negative child bound -v, its contribution is >= -c_i*v.
        neg=[(max(-lb(k+1,r-i),0),i) for i in range(m,min(L,r)+1)]
        # Three independent upper bounds for the integer loss, each rigorous.
        # (1) sum c_i<=N; (2) weighted budget; (3) per-coordinate caps.
        loss=min(N*max((v for v,i in neg),default=0),
                 max((cap*v//w[i] for v,i in neg),default=0),
                 sum((cap//w[i])*v for v,i in neg))
        return f-loss
    vals=[lb(0,n) for n in range(lim+1)]
    assert min(vals)>=0,(L,[(i,v) for i,v in enumerate(vals) if v<0])
    assert min(vals[L+2:])>0,(L,[(i,v) for i,v in enumerate(vals[L+2:],L+2) if v<=0])
    return m,lim//m,min(vals[L+2:]),lb.cache_info().currsize

def check_large_constants():
    # k denotes child depth, 2<=k<=9. Parent polynomial G_(k-1).
    out=[]
    for k in range(2,10):
        M=max(-G(k,r) for r in range(k+2))
        assert G(k-1,52)>=2*M
        # G_(k-1)(L)/W >= (L-k-1)*L^(k-2)/(k+1)!
        from math import factorial
        assert (256-k-1)*256**(k-2)>=M*factorial(k+1)
        out.append((k,M,G(k-1,52)))
    return out

if __name__=='__main__':
    for L in range(2,9):print('small',L,*check_small(L))
    states=0;min_margin=None
    for L in range(9,256):
        m,k,margin,num=check_middle(L);states+=num
        min_margin=margin if min_margin is None else min(min_margin,margin)
        if L%25==0 or L==255:print('middle',L,m,k,margin,num)
        G.cache_clear()
    print('middle all lengths 9..255 PASS; states',states,'min terminal margin',min_margin)
    print('large constants',check_large_constants())
