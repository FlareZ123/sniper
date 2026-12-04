#!/usr/bin/env python3
"""Independent exact signed-Jacobi--Trudi diagnostics for Laguerre/Kostka identities.
No external dependencies. Coefficients are extracted at a fixed monomial x**mu by
choosing distinct letters for each elementary factor; the complete series is
computed by its signed inverse recurrence, not by the positive hook recurrence.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product, permutations
from math import comb, factorial, prod

@lru_cache(None)
def partitions(n, cap=None):
    if n == 0: return ((),)
    cap = min(n, cap if cap is not None else n)
    return tuple((k,)+p for k in range(cap,0,-1) for p in partitions(n-k,k))

@lru_cache(None)
def select(mu,k):
    """Residual exponent multisets and counts after removing a k-letter subset."""
    groups=tuple(Counter(mu).items()); out=defaultdict(int)
    def go(i,left,w,rest):
        if i==len(groups):
            if left==0: out[tuple(sorted((x for x in rest if x),reverse=True))]+=w
            return
        a,m=groups[i]
        for b in range(min(left,m)+1):
            go(i+1,left-b,w*comb(m,b),rest+[a-1]*b+[a]*(m-b))
    go(0,k,1,[])
    return tuple(out.items())

def addmul(ans,p,scale,k,M):
    # multiply by c_k = product_l (1+k*t_l)
    for mask in product((0,1),repeat=M):
        w=scale*k**sum(mask)
        if not w: continue
        for key,v in p.items(): ans[tuple(a+b for a,b in zip(key,mask))]+=w*v

@lru_cache(None)
def complete(mu,M):
    if not mu: return {(0,)*M:1}
    ans=defaultdict(int)
    for k in range(1,len(mu)+1):
        for nu,count in select(mu,k):
            addmul(ans,complete(nu,M),(-1)**(k-1)*count,k,M)
    return {k:v for k,v in ans.items() if v}

def hook(mu,b,M):
    # s_(n-b,1^b) = sum_i (-1)^i h_(n-b+i) e_(b-i)
    ans=defaultdict(int)
    for k in range(min(b,len(mu))+1):
        for nu,count in select(mu,k):
            addmul(ans,complete(nu,M),(-1)**(b-k)*count,k,M)
    return {k:v for k,v in ans.items() if v}

def marked(mu):
    ans=defaultdict(int)
    for ks in product(*(range(v+1) for v in mu)):
        l=sum(ks); ans[(l,)]+=factorial(l)//prod(factorial(k) for k in ks)*prod(comb(v,k) for v,k in zip(mu,ks))
    return dict(ans)

@lru_cache(None)
def eproduct(mu,degrees):
    if not degrees: return int(not mu)
    k,*rest=degrees
    return sum(c*eproduct(nu,tuple(rest)) for nu,c in select(mu,k))

@lru_cache(None)
def djt_terms(lam):
    m=lam[0] if lam else 0
    cols=tuple(sum(r>=j for r in lam) for j in range(1,m+1))
    out=defaultdict(int)
    for p in permutations(range(m)):
        ks=[cols[i]-i+p[i] for i in range(m)]
        if min(ks,default=0)<0: continue
        sign=(-1)**sum(p[i]>p[j] for i in range(m) for j in range(i+1,m))
        out[tuple(sorted(ks,reverse=True))]+=sign
    return tuple((ks,s) for ks,s in out.items() if s)

def top(mu,lam):
    return sum(s*prod(ks)*eproduct(mu,tuple(k for k in ks if k)) for ks,s in djt_terms(lam))

def dominated(mu,lam):
    return all(sum(mu[:i])<=sum(lam[:i]) for i in range(1,len(mu)+1))

def run():
    count_row=count_hook=count_hook_coef=count_top=0
    for n in range(1,14):
        for mu in partitions(n):
            assert complete(mu,1)==marked(mu),(n,mu,complete(mu,1),marked(mu))
            count_row+=1
    print('single-row formula: ',count_row,'partition contents, n<=13',flush=True)
    for M,limit in ((2,11),(3,8)):
        for n in range(1,limit+1):
            for mu in partitions(n):
                for b in range(n):
                    p=hook(mu,b,M)
                    assert all(v>=0 for v in p.values()),(M,n,mu,b,p)
                    assert bool(p)==dominated(mu,(n-b,)+(1,)*b),(M,n,mu,b)
                    count_hook+=1;count_hook_coef+=len(p)
        print('hook cases through',limit,'with',M,'factors; cumulative',count_hook,count_hook_coef,flush=True)
    for n in range(1,9):
        for lam in partitions(n):
            for mu in partitions(n):
                v=top(mu,lam)
                assert (v>0)==dominated(mu,lam) and v>=0,(lam,mu,v)
                count_top+=1
    print('strict leading coefficient:',count_top,'shape/content pairs, n<=8',flush=True)
    print('All checks passed.')
if __name__=='__main__': run()
