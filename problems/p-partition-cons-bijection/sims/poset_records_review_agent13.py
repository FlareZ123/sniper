#!/usr/bin/env python3
"""Exact replay of record coupling, crossing graph and width extremals."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from itertools import combinations, permutations
from math import factorial

@lru_cache(None)
def perms(n): return tuple(permutations(range(n)))

def posets(n):
    pairs=list(combinations(range(n),2))
    for mask in range(1<<len(pairs)):
        d=[1<<i for i in range(n)]
        for k,(i,j) in enumerate(pairs):
            if mask>>k&1:d[j]|=1<<i
        if all(not(d[j]>>i&1) or d[i]&~d[j]==0 for i,j in pairs): yield tuple(d)

def roots(d,order):
    seen=out=0
    for v in order:
        if not (seen&d[v]):out|=1<<v
        seen|=1<<v
    return out

def coupling(d,x,order):
    ix=[i for i,v in enumerate(order) if d[x]>>v&1]
    inside=[x]+[order[i] for i in ix if order[i]!=x]
    ans=list(order)
    for i,v in zip(ix,inside):ans[i]=v
    return tuple(ans)

def crossing(d):
    n=len(d);g=[0]*n
    for i,j in combinations(range(n),2):
        if d[i]&d[j] and not(d[j]>>i&1):g[i]|=1<<j;g[j]|=1<<i
    return g

def exact_joint(d,w):
    n=len(d)
    @lru_cache(None)
    def p(mask):
        if not mask:return Fraction(1)
        V=[i for i in range(n) if mask>>i&1];U=0
        for i in V:U|=d[i]
        return sum((w[i]*p(mask^(1<<i)) for i in V if all(i==j or not(d[j]>>i&1) for j in V)),Fraction(0))/sum(w[i] for i in range(n) if U>>i&1)
    return p

def fact_tests(d,w):
    n=len(d);M=(1<<n)-1;g=crossing(d);p=exact_joint(d,w);ct=0
    for s in range(1,M):
        c=M^s
        for i in range(n):
            if s>>i&1:c&=~g[i]
        t=c
        while t:
            assert p(s|t)==p(s)*p(t),(d,w,s,t)
            ct+=1;t=(t-1)&c
    return ct

def root_hist(d):
    n=len(d);up=[sum(1<<j for j in range(n) if d[j]>>i&1) for i in range(n)];fact=[factorial(i) for i in range(n+1)]
    @lru_cache(None)
    def f(mask):
        if not mask:return (1,)
        z=[0]*(mask.bit_count()+1)
        for i in range(n):
            if mask>>i&1:
                sub=mask&~up[i];s=f(sub);coef=fact[mask.bit_count()-1]//fact[sub.bit_count()]
                for j,a in enumerate(s):z[j+1]+=coef*a
        return tuple(z)
    return f((1<<n)-1)

def width(d):
    n=len(d);return max(s.bit_count() for s in range(1<<n) if all((d[i]&s)==1<<i for i in range(n) if s>>i&1))

def lower(n,w):
    k=n-w;return tuple((1<<(i+1))-1 if i<k else ((1<<k)-1)|(1<<i) for i in range(n))

def upper(n,w):
    q,r=divmod(n,w);d=[];i=0
    for j in range(w):
        l=q+(j<r)
        for x in range(i,i+l):d.append(((1<<(x-i+1))-1)<<i)
        i+=l
    return tuple(d)

def tails(h):return tuple(sum(h[i:]) for i in range(len(h)))

if __name__=='__main__':
    c1=c2=c3=0
    for n in range(1,7):
        for d in posets(n):
            if n<=5:
                for x in range(n):
                    out=Counter();target=Counter()
                    for order in perms(n):
                        r=roots(d,order);new=coupling(d,x,order);rr=roots(d,new)
                        assert rr&r==r and rr>>x&1
                        out[new]+=1
                        if r>>x&1:target[order]+=d[x].bit_count()
                        c1+=1
                    assert out==target
                c2+=fact_tests(d,[1+(3*i)%7 for i in range(n)])
            c2+=fact_tests(d,[1]*n)
            w=width(d);h=root_hist(d);a,b,c=tails(root_hist(lower(n,w))),tails(h),tails(root_hist(upper(n,w)))
            assert all(x<=y<=z for x,y,z in zip(a,b,c)),(d,w,a,b,c)
            if n<=4:
                assert all(h[i]**2>=h[i-1]*h[i+1] for i in range(1,n))
            c3+=1
        print('checked order',n,flush=True)
    d=(1,3,5,13,19);h=root_hist(d);assert h==(0,24,28,38,24,6) and h[2]**2<h[1]*h[3]
    print('stable coupling cases',c1,'exact factorization identities',c2,'width extremals',c3,'LC obstruction',h,flush=True)
