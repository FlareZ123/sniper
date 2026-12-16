#!/usr/bin/env python3
"""Exact diagnostics for the separated-band tensor/whole-prefix theorem.
No sampling is used in the theorem. These small seeded checks are diagnostics.
All mass arithmetic is integer or Fraction; no floating-point comparison.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb
from random import Random


def ud(code):
    C = tuple(code)
    if len(set(C)) != len(C) or '' in C:
        return False
    R = {y[len(x):] for x in C for y in C if x != y and y.startswith(x)}
    seen = set()
    while R:
        if '' in R:
            return False
        R -= seen
        if not R:
            return True
        seen |= R
        R = {u[len(c):] for u in R for c in C if u.startswith(c)} | {
            c[len(u):] for u in R for c in C if c.startswith(u)}
    return True


def mass(w):
    return Q(2**w.count('a'), 3**len(w))


def score(w):
    return 3*w.count('a')-2*len(w)


def binom_interval(K, lo, hi):
    return Q(sum(comb(K, a)*2**a for a in range(K+1)
                 if lo <= 3*a-2*K <= hi), 3**K)


def tensor_check(S, L, K, b, m, lo, hi):
    """The finite inequality (no roots or CLT)."""
    delta = 1-sum(map(mass,S), Q(0))
    assert delta>0 and all(K-b<=len(w)<=K for w in L)
    mean = sum((len(w)*mass(w) for w in S), Q(0))/delta
    v = 2*(m+1)*mean
    T = (v.numerator+v.denominator-1)//v.denominator
    lam = sum((mass(w) for w in L if lo<=score(w)<=hi),Q(0))
    pad = 4*(T+m*b)
    G = binom_interval(K,lo-pad,hi+pad)
    assert lam**m <= 2*(T+m*b+1)*delta**(m+1)*G**m


def tail(hist, r):
    return sum(c*2**a for a,c in hist.items() if a>=r)


def greedy_no_inflation(stock, demand):
    """Return actual rank counts; hypotheses are checked exactly."""
    d = {r:c for r,c in demand.items() if c}
    if not d:
        return Counter()
    a, top = min(d), max(stock)
    assert all(stock.get(r,0)>0 for r in range(a,top+1))
    assert all(tail(stock,r)>=tail(d,r) for r in range(a,max(top,max(d))+1))
    rem = tail(d,a)
    out = Counter()
    for r in range(top,a-1,-1):
        c = min(stock.get(r,0),rem//2**r)
        if c:
            out[r]=c
        rem -= c*2**r
        assert tail(out,r)>=tail(d,r)
    assert rem==0 and sum(out.values())<=sum(d.values())
    return out


def roots_hist(roots, k):
    h=Counter()
    for w in roots:
        A=w.count('a'); n=k-len(w)
        assert n>=0
        for i in range(n+1):
            h[A+i]+=comb(n,i)
    return h


def ceildiv(x,y):
    return -((-x)//y)


def round_allocate(stock, demand, K, b, reserves):
    """Assign whole depth-(K-b) prefix intervals, then pay endpoint losses.

    demand: mapping (k,A) -> number of virtual source words.
    stock/reserves: literal free rank inventories in mutually disjoint forests.
    We check the stronger finite mass eligibility r>=A for every type.
    """
    k0=K-b
    blocks=[]; t=0
    for r,c in sorted(stock.items(),reverse=True):
        w=2**r*3**b
        blocks.append((r,t,t+c*w,w));t+=c*w
    begin=0; used=Counter(); res=Counter(); leaf=0
    for (k,A),m in sorted(demand.items(),key=lambda z:3*z[0][1]-2*z[0][0],reverse=True):
        if not m:continue
        assert k0<=k<=K
        d=m*2**A*3**(K-k); end=begin+d
        assert end<=sum(c*2**r*3**b for r,c in stock.items() if r>=A)
        v=0
        for r,l,h,w in blocks:
            il=max(l,begin); ih=min(h,end)
            if ih<=il:continue
            c=max(0,(ih-l)//w-ceildiv(il-l,w))
            if c:
                assert r>=A
                used[r]+=c
                v+=c*3**(k-k0)*2**(r-A)
                leaf+=c*2**(k-k0)
        assert v<=m
        res[k,A]=m-v
        assert res[k,A]*2**A*3**(K-k)<=2*2**k0*3**b
        begin=end
    assert all(c<=stock[r] for r,c in used.items())
    for k in range(k0,K+1):
        d=Counter({A:m for (j,A),m in res.items() if j==k and m})
        out=greedy_no_inflation(reserves[k],d)
        leaf+=sum(out.values())
    assert leaf<=sum(demand.values())
    return leaf, sum(res.values())


def main():
    rng=Random(33120261212)
    # Genuine UD short+long codes, including nonprefix short codes by reversal.
    n_tensor=0
    for _ in range(450):
        K=rng.randint(5,10); b=rng.randint(0,2)
        H=rng.randint(1,K-b-1)
        roots=['']; S=[]
        for j in range(1,H+1):
            roots=[x+c for x in roots for c in 'ab']
            chosen=[w for w in roots if rng.random()<.2 and 'b' in w]
            S+=chosen; cset=set(chosen); roots=[w for w in roots if w not in cset]
        if not roots:continue
        L=[]
        for j in range(H+1,K+1):
            roots=[x+c for x in roots for c in 'ab']
            if j>=K-b:
                chosen=[w for w in roots if rng.random()<.12 and 'b' in w]
                L+=chosen; cset=set(chosen); roots=[w for w in roots if w not in cset]
        if rng.randrange(2): S=[w[::-1] for w in S];L=[w[::-1] for w in L]
        # Prefix/suffix construction proves UD; SP on smaller instances too.
        if len(S)+len(L)<80:assert ud(S+L)
        for m in (1,2,4):
            lo=rng.randint(-2*K,K);hi=rng.randint(lo,K)
            tensor_check(S,L,K,b,m,lo,hi);n_tensor+=1
    # Independent random contiguous dyadic stocks + admissible source masses.
    n_greedy=0
    for _ in range(6000):
        a=rng.randrange(5); top=a+rng.randrange(1,13)
        stock=Counter({r:rng.randrange(1,15) for r in range(a,top+1)})
        d=Counter();remaining=tail(stock,a)
        # At each rank bound cumulative demand by upper supply.
        for r in range(top,a-1,-1):
            cap=(tail(stock,r)-tail(d,r))//2**r
            d[r]=rng.randrange(max(0,cap)+1)
        greedy_no_inflation(stock,d);n_greedy+=1
    # Whole-prefix rounding at bounded-width bands, huge exact integers but
    # compressed literal rank inventories. Demand generation is synthetic,
    # satisfying the upper-mass prerequisite; no UD claim for these profiles.
    n_round=0;n_partial=0
    for _ in range(1200):
        K=rng.randrange(40,150);b=rng.randrange(4);k0=K-b
        roots=[''.join(x) for x in product('ab',repeat=5)]
        rng.shuffle(roots)
        reserve={k:roots_hist([roots.pop()],k) for k in range(k0,K+1)}
        stock=roots_hist(roots,k0)
        types={(k, rng.randint((2*k)//3-3,(2*k)//3+3)) for k in range(k0,K+1) for _ in range(5)}
        demand={};cum=0
        for k,A in sorted(types,key=lambda z:3*z[1]-2*z[0],reverse=True):
            cap=sum(c*2**r*3**b for r,c in stock.items() if r>=A)
            # Keep large slack and exercise small/large remainders.
            q=max(0,(cap//(2*len(types))-cum//len(types))//(2**A*3**(K-k)))
            m=rng.randrange(1,max(2,q+1)) if rng.randrange(2) else rng.randrange(1,100)
            if cum+m*2**A*3**(K-k)>cap: m=0
            demand[k,A]=m;cum+=m*2**A*3**(K-k)
        try:
            _,partial=round_allocate(stock,demand,K,b,reserve)
        except AssertionError:
            # At modest test depths the asymptotic remainder-lane capacity
            # may fail; do not silently count those as certified allocations.
            # The generated depths are chosen to avoid this case.
            raise
        n_round+=1;n_partial+=partial>0
    print('PASS tensor',n_tensor,'dyadic',n_greedy,'rounding',n_round,'nonzero residual cases',n_partial)


if __name__=='__main__':main()
