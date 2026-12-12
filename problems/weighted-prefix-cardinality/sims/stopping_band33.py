#!/usr/bin/env python3
"""Exact rational diagnostics for discounted stopping windows and filtered
whole-prefix rounding. See stopping-window-capacity-agent33.md.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb
from random import Random
from tensor_band33 import mass, score, roots_hist, greedy_no_inflation, ud


def first_factor_discount(K,b,lo,hi,t,steps):
    """Certified lower/upper bounds for E[t^tau]; iid Bernoulli(2/3)."""
    k0=K-b
    states={'':1}; hits=Q(0)
    memo={}
    for n in range(1,steps+1):
        nxt=Counter(); hit=0
        for w,c in states.items():
            for ch,v in (('a',2),('b',1)):
                x=w+ch
                if x not in memo:
                    memo[x]=any(lo<=score(x[-k:])<=hi for k in range(k0,min(K,len(x))+1))
                if memo[x]:hit+=c*v
                else:nxt[x[-(K-1):] if K>1 else '']+=c*v
        hits+=t**n*Q(hit,3**n)
        states=nxt
        if not states:return hits,hits
    return hits,hits+t**(steps+1)*Q(sum(states.values()),3**steps)


def ceilq(x):return -((-x.numerator)//x.denominator)


def filtered_round(stock,demand,K,b,reserves,margin):
    """Exact scaled mass intervals; suffix cutoffs may admit r<A."""
    k0=K-b
    # Here masses are measured in units 3^(-K), including fractional
    # demands after division by the usable descendant mass fractions.
    blocks=[]; t=0
    for r,c in sorted(stock.items(),reverse=True):
        w=2**r*3**b;blocks.append((r,t,t+c*w,w));t+=c*w
    cut={d:max(0,(2*d)//3-margin) for d in range(b+1)}
    sw={d:sum(comb(d,j)*2**j for j in range(cut[d],d+1)) for d in cut}
    sc={d:sum(comb(d,j) for j in range(cut[d],d+1)) for d in cut}
    begin=Q(0);used=Counter();res=Counter();leaf=0;below=0
    for (k,A),m in sorted(demand.items(),key=lambda z:3*z[0][1]-2*z[0][0],reverse=True):
        if not m:continue
        d=k-k0; v=Q(sw[d],3**d)
        end=begin+Q(m*2**A*3**(K-k),1)/v
        assert end<=sum(c*2**r*3**b for r,c in stock.items() if r+cut[d]>=A)
        raw=0
        for r,l,h,w in blocks:
            il=max(l,begin);ih=min(h,end)
            if ih<=il:continue
            c=max(0,(ih-l)//w-ceilq(Q(il-l,w)))
            if c:
                assert r+cut[d]>=A
                used[r]+=c;below+=int(r<A)
                raw+=c*2**r*sw[d]
                leaf+=c*sc[d]
        assert raw%2**A==0 and raw<=m*2**A
        res[k,A]=m-raw//2**A
        assert Q(res[k,A]*2**A*3**(K-k),1)<=2*v*2**k0*3**b
        begin=end
    assert all(c<=stock[r] for r,c in used.items())
    for k in range(k0,K+1):
        d=Counter({A:m for (j,A),m in res.items() if j==k and m})
        leaf+=sum(greedy_no_inflation(reserves[k],d).values())
    assert leaf<=sum(demand.values())
    return leaf,below


def main():
    rng=Random(3312026121202)
    ntest=nlower=0
    for _ in range(240):
        K=rng.randint(3,8);b=rng.randint(0,min(2,K-2));k0=K-b
        H=rng.randint(1,k0-1);roots=[''];S=[];L=[]
        for j in range(1,K+1):
            roots=[x+c for x in roots for c in 'ab']
            if j<=H or j>=k0:
                chosen=[w for w in roots if rng.random()<.25]
                (S if j<=H else L).extend(chosen)
                chosen=set(chosen);roots=[w for w in roots if w not in chosen]
        if rng.randrange(2):S=[w[::-1] for w in S];L=[w[::-1] for w in L]
        if len(S)+len(L)<80:assert ud(S+L)
        lo=rng.randint(-2*K,K);hi=rng.randint(lo,K)
        L=[w for w in L if lo<=score(w)<=hi]
        for t in (Q(1,3),Q(4,5),Q(9,10)):
            lhs=sum((mass(w)*t**len(w) for w in L),Q(0))/(1-sum((mass(w)*t**len(w) for w in S),Q(0)))
            l,h=first_factor_discount(K,b,lo,hi,t,100)
            assert lhs<=h
            ntest+=1;nlower+=lhs<=l
    nround=nbelow=0
    for _ in range(200):
        K=rng.randrange(75,180);b=rng.randrange(1,K//3);k0=K-b;J=7
        roots=[''.join(x) for x in product('ab',repeat=J)]
        rng.shuffle(roots)
        reserve={k:roots_hist([roots.pop()],k) for k in range(k0,K+1)}
        stock=roots_hist(roots,k0);margin=3
        types={(k,rng.randint((2*k)//3-3,(2*k)//3+3)) for k in range(k0,K+1) for _ in range(2)}
        demand={};cum=Q(0)
        for k,A in sorted(types,key=lambda z:3*z[1]-2*z[0],reverse=True):
            d=k-k0;cut=max(0,(2*d)//3-margin)
            v=Q(sum(comb(d,j)*2**j for j in range(cut,d+1)),3**d)
            cap=sum(c*2**r*3**b for r,c in stock.items() if r+cut>=A)
            unit=Q(2**A*3**(K-k),1)/v
            q=max(0,(Q(cap,4*len(types))-cum/len(types))//unit)
            m=rng.randrange(1,max(2,q+1)) if rng.randrange(2) else rng.randrange(1,100)
            if cum+m*unit>cap:m=0
            demand[k,A]=m;cum+=m*unit
        _,below=filtered_round(stock,demand,K,b,reserve,margin)
        nround+=1;nbelow+=below>0
    print('PASS stopped-window inequalities',ntest,'certified by lower endpoint',nlower,
          'filtered allocations',nround,'with some prefix rank below source',nbelow)

if __name__=='__main__':main()
