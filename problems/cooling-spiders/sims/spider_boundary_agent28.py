#!/usr/bin/env python3
"""Exact dyadic equality boundary for cooling spiders; independent graph oracle."""
from functools import lru_cache
from itertools import product
from fractions import Fraction
from random import Random

def boundary_data(lengths):
    R=sorted(a+1 for a in lengths); p=len(R)//2; Q=1<<p; odd=len(R)%2
    pairs=[(R[odd+2*i],R[odd+2*i+1]) for i in range(p)]
    B=sum(a*(1<<i) for i,(a,b) in enumerate(pairs))
    D=[(b-a)*(1<<i) for i,(a,b) in enumerate(pairs)]
    S=Fraction(2*B+sum(D),Q)+(Fraction(R[0],2*Q) if odd else 0)
    return R,p,Q,odd,B,D,S

def subset_residues(items,Q):
    r={0}
    for a in items:r|={(b+a)%Q for b in r}
    return r

def boundary_decision(lengths,terminal):
    R,p,Q,odd,B,D,S=boundary_data(lengths)
    K=S+Fraction(int(terminal),2)
    if K.denominator!=1:return None
    if odd:
        assert R[0]%2==0
        offsets=[R[0]//2]
        if R[0]>=4:offsets.append(1)
    else:offsets=[0]
    left=subset_residues(D[:p//2],Q);right=subset_residues(D[p//2:],Q)
    targets=[0,Q//2] if terminal else [0]
    hit=any((t-B-o-a)%Q in right for t in targets for o in offsets for a in left)
    return int(K),hit

def graph_oracle(lengths):
    n=1+sum(lengths);adj=[1<<i for i in range(n)];j=1
    for a in lengths:
        prev=0
        for _ in range(a):
            adj[prev]|=1<<j;adj[j]|=1<<prev;prev=j;j+=1
    full=(1<<n)-1
    @lru_cache(None)
    def go(mask):
        if mask==full:return 0,0
        exp=mask;s=mask
        while s:
            bit=s&-s;s-=bit;exp|=adj[bit.bit_length()-1]
        if exp==full:return 0,1
        avail=full^exp;M=CL=0
        while avail:
            bit=avail&-avail;avail-=bit;a,b=go(exp|bit)
            M=max(M,a+1);CL=max(CL,b+1)
        return M,CL
    ans=go(0)
    return ans,go.cache_info().currsize

def partitions(n,min_part=1):
    if n==0:yield ()
    else:
        for a in range(min_part,n+1):
            for b in partitions(n-a,a):yield (a,)+b

def odd_reduction(a,terminal,shift=0):
    assert len(a)>=2 and sum(a)%2==0
    s=len(a);B=sum(a)//2;t=1
    while 2**(t+1)<=4*B:t+=1
    D=2**(t+1);p=s+t;Q=2**p;rho=(D-B)*2**(s-1);R=[2*Q]
    for i in range(1,p+1):
        base=4*i*Q+(rho if i==1 else 0)
        delta=(a[i-1]*2**(s-i) if i<=s else 2**(p-i+1) if i<p else 1 if terminal else 2)
        R.extend((base,base+delta))
    return tuple(r-1+shift*2*Q for r in R)

def main():
    ncases=nbound=nstates=0
    for n in range(3,16):
        for L in partitions(n):
            if len(L)<3:continue
            (M,CL),states=graph_oracle(L);ncases+=1;nstates+=states
            for e,actual in [(False,M),(True,CL)]:
                b=boundary_decision(L,e)
                if b is not None:
                    K,hit=b;assert actual<=K and (actual==K)==hit,(L,e,actual,b)
                    nbound+=1
    rng=Random(12317);reductions=0
    inputs=[a for s in range(2,6) for a in product(range(1,5),repeat=s) if sum(a)%2==0]
    inputs += [tuple(rng.randrange(1,1000) for _ in range(rng.randrange(2,10))) for _ in range(100)]
    for a in inputs:
        if sum(a)%2:continue
        truth=any(sum(x*b for x,b in zip(a,bits))*2==sum(a) for bits in product((0,1),repeat=len(a)))
        for e in [False,True]:
            L=odd_reduction(a,e,shift=100)
            assert len(set(L))==len(L) and len(L)%2
            b=boundary_decision(L,e);assert b is not None and b[1]==truth,(a,e,b)
            reductions+=1
    print(f'PASS: {ncases} odd/even graph instances; {nstates} graph states; {nbound} exact-boundary decisions; {reductions} odd compressed reductions')

if __name__=='__main__':main()
