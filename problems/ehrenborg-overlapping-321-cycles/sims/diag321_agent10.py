#!/usr/bin/env python3
"""Independent exact regression for Q8.2 and closed diagonal formula.

Uses literal edge-multigraph traces, periodic inversion-bit layers, canonical
increasing-cut boards, and independent transfer DP; no author code imported.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from math import comb
from fractions import Fraction
import argparse


def C(j):
    return comb(2*j, j)//(j+1)


def F(d):
    numerator=(d+6)*comb(2*d,d)-2*d*C(d-1)-2*4**d
    assert numerator % 4 == 0
    return numerator//4


def W(d):
    return F(d)+d*(C(d+1)-2**(d-1))


def systems(d,n):
    """All literal d-periodic inversion systems with comparison span n."""
    mask=(1<<d)-1
    def shift(m,a):
        a%=d
        return (m>>a)|((m<<(d-a))&mask)
    def rec(L):
        k=len(L)
        if k>n:
            yield L
            return
        a=mask
        for i in range(1,k):
            x,y=L[i],shift(L[k-i],i)
            if x&y:
                return
            a&=x|y
        x=a
        while True:
            yield from rec(L+[x])
            if not x:
                break
            x=(x-1)&a
    yield from rec([0])


def labels(L,d):
    mask=(1<<d)-1
    source=sink=0
    for k,m in enumerate(L[1:],1):
        source|=m
        a=k%d
        sink|=((m<<a)|(m>>(d-a)))&mask
    return source,sink


def check_diagonal(d):
    g=b=m=0
    for L in systems(d,d):
        src,snk=labels(L,d)
        if src&snk:
            m+=1
            assert L[1].bit_count()==1, (d,L)
        elif (src|snk)==(1<<d)-1:
            b+=1
        else:
            g+=1
    assert g+b==F(d), (d,g,b,F(d))
    assert m==d*(C(d+1)-2**(d-1)), (d,m)
    assert g+b+m==W(d)
    return g,b,m


def cut_board_count(d):
    """Count canonical monotone thresholds at one fixed increasing cut."""
    dp={(r,r):1 for r in range(d+1)}
    for j in range(1,d):
        nxt=defaultdict(int)
        for (r,z),v in dp.items():
            nxt[r,z]+=v
            for s in range(max(z+1,j+1),d+1):
                nxt[r,s]+=v
        dp=nxt
    all_count=sum(dp.values())
    # Nonmixed: first threshold r>0 and the jump to d occurs by row r.
    nonmixed=1
    for r in range(1,d):
        dp2={r:1}
        for j in range(1,r+1):
            nxt=defaultdict(int)
            for z,v in dp2.items():
                nxt[z]+=v
                for s in range(max(z+1,j+1),d+1):
                    nxt[s]+=v
            dp2=nxt
        assert dp2[d]==comb(d-1,r-1)
        nonmixed+=dp2[d]
    assert all_count==C(d+1)
    assert nonmixed==2**(d-1)
    return all_count,nonmixed


@lru_cache(None)
def avoid(n):
    """Generate every 321-avoider by inserting the new maximum."""
    if n==0:
        return ((),)
    out=[]
    for p in avoid(n-1):
        for j in range(n):
            s=p[j:]
            if all(a<b for a,b in zip(s,s[1:])):
                out.append(p[:j]+(n-1,)+p[j:])
    assert len(out)==C(n)
    return tuple(out)


def standard(p):
    return tuple(sum(t<x for t in p) for x in p)


@lru_cache(None)
def graph(n):
    out=defaultdict(Counter)
    for p in avoid(n+1):
        out[standard(p[:-1])][standard(p[1:])]+=1
    return out


def trace(n,d):
    G=graph(n)
    ans=0
    for p in avoid(n):
        dp={p:1}
        for _ in range(d):
            nxt=defaultdict(int)
            for q,v in dp.items():
                for r,m in G[q].items():
                    nxt[r]+=v*m
            dp=nxt
        ans+=dp.get(p,0)
    return ans


def neutral_transfer(d):
    """Exact cyclic direct-sum compositions with >=1 singleton."""
    dp=[0]*(d+1); dp[0]=1
    no=dp[:]
    ans=Fraction(0)
    for k in range(1,d+1):
        dp=[sum(dp[j]*C(i-j-1) for j in range(i)) for i in range(d+1)]
        no=[sum(no[j]*C(i-j-1) for j in range(i-1)) for i in range(d+1)]
        ans+=Fraction(d*(dp[d]-no[d]),k)
    assert ans.denominator==1
    return int(ans)


def binary_transfer(d):
    """Trace M_r(z)^l, coefficient z^r, exact dynamic programming."""
    ans=Fraction(0)
    for r in range(1,d):
        l=d-r
        total=0
        for start in range(1,r+1):
            dp={(start,0):1}
            for _ in range(l):
                nxt=defaultdict(int)
                for (g,t),v in dp.items():
                    for h in range(1,r+1):
                        for s in range(max(0,g-h),min(g,r-t)+1):
                            nxt[h,t+s]+=v
                dp=nxt
            total+=dp.get((start,r),0)
        ans+=Fraction(d*total,l)
    assert ans.denominator==1
    return int(ans)


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--layers',type=int,default=9)
    p.add_argument('--graph',type=int,default=5)
    p.add_argument('--transfer',type=int,default=15)
    a=p.parse_args()
    for d in range(1,a.transfer+1):
        g=neutral_transfer(d)
        b=binary_transfer(d)
        c,q=cut_board_count(d)
        assert g+b==F(d)
        print('transfer',d,g,b,'cut',c,q,'W',W(d),flush=True)
    for d in range(1,a.layers+1):
        g,b,m=check_diagonal(d)
        assert (g,b)==(neutral_transfer(d),binary_transfer(d))
        print('layers',d,g,b,m,'W',W(d),flush=True)
    for n in range(1,a.graph+1):
        for d in range(1,a.graph+1):
            x=trace(n,d)
            y=sum(1 for _ in systems(d,n))
            assert x==y,(n,d,x,y)
            if n==d: assert x==W(d)
        print('literal multigraph traces',n,'all periods <=',a.graph,flush=True)
    print('PASS: closed diagonal formula and structural decomposition')

if __name__=='__main__':
    main()
