"""Exact diagnostics for all-k ordered-column coupling and broom lower bound.
The proof is analytic. No solver or external package required.
"""
from fractions import Fraction
from math import factorial, prod
from itertools import combinations_with_replacement
from functools import lru_cache


def partitions(k, h):
    return [a[::-1] for a in combinations_with_replacement(range(h+1), k)]


def tableau_prob(mu):
    k, R = len(mu), sum(mu)
    l = [x+k-i-1 for i, x in enumerate(mu)]
    return tuple(Fraction(l[i], R)*prod(Fraction(l[i]-l[j]-1,l[i]-l[j])
            for j in range(k) if j!=i) for i in range(k))


def ball_prob(mu):
    R = sum(mu)
    return tuple(Fraction(x*mu.count(x), R) if i==len(mu)-1 or x>mu[i+1]
                 else Fraction(0) for i,x in enumerate(mu))


def prefixes(mu):
    return tuple(sum(mu[:i]) for i in range(1,len(mu)+1))


def dominates(mu, nu):
    return all(x>=y for x,y in zip(prefixes(mu),prefixes(nu)))


def decrement(mu, i):
    assert mu[i]>0 and (i==len(mu)-1 or mu[i]>mu[i+1])
    return mu[:i]+(mu[i]-1,)+mu[i+1:]


def quantile(p, u):
    t=Fraction(0)
    for i,x in enumerate(p):
        t+=x
        if u<t:return i
    raise AssertionError((p,u))


def check_coupling():
    states=pairs=cuts=0
    for k in range(2,7):
        by_sum={}
        for mu in partitions(k,6):
            if not sum(mu):continue
            p,q=tableau_prob(mu),ball_prob(mu)
            assert min(p)>=0 and min(q)>=0 and sum(p)==sum(q)==1
            assert all(x<=y for x,y in zip(prefixes(p),prefixes(q)))
            by_sum.setdefault(sum(mu),[]).append((mu,p,q))
            states+=1
        for R, group in by_sum.items():
            for mu,p,q in group:
                for nu,_,s in group:
                    if not dominates(mu,nu):continue
                    pairs+=1
                    ends=sorted(set((Fraction(0),)+prefixes(p)+prefixes(q)+prefixes(s)))
                    for u,v in zip(ends,ends[1:]):
                        t=(u+v)/2
                        a=decrement(mu,quantile(p,t))
                        b=decrement(mu,quantile(q,t))
                        c=decrement(nu,quantile(s,t))
                        assert dominates(a,b) and dominates(b,c),(mu,nu,a,b,c)
                        cuts+=1
    return states,pairs,cuts


def shifted_count(parts):
    N=sum(parts)
    v=Fraction(factorial(N),prod(factorial(x) for x in parts))
    for i,a in enumerate(parts):
        for b in parts[i+1:]:v*=Fraction(a-b,a+b)
    assert v.denominator==1
    return v.numerator


def exact_bound(n,k):
    D=n-1;h=n-k;r=k*(k-1)//2;M=D*(D+1)//2;N=M-r
    L=Fraction(factorial(N),factorial(M))
    for i in range(1,k):
        L*=Fraction(factorial(h+i)*factorial(D+i),factorial(h)*factorial(2*i)*factorial(D-i))
    return L


def direct_broom(n,k):
    h=n-k
    cells=[(a,b) for b in range(1,h) for a in range(1,b+1)]
    cells += [(a,b) for b in range(h,n) for a in range(1,h+1)]
    preds=[]
    for a,b in cells:
        preds.append(sum(1<<j for j,(c,d) in enumerate(cells) if (a,b)!=(c,d)
            and c<=a and (d==b or (d<h and d<b))))
    full=(1<<len(cells))-1
    @lru_cache(None)
    def f(mask):
        if mask==full:return 1
        return sum(f(mask|1<<i) for i,p in enumerate(preds) if not (mask>>i)&1 and mask&p==p)
    return f(0)


def check_brooms():
    checks=small=0
    for n in range(2,26):
        P=shifted_count(tuple(range(n-1,0,-1)))
        for k in range(1,n):
            h=n-k
            lam=shifted_count(tuple(range(n-1,k-1,-1)))
            invp=prod(Fraction(factorial(h+i),factorial(h)*factorial(i)) for i in range(k))
            L=exact_bound(n,k)
            assert L==invp*Fraction(lam,P),(n,k)
            checks+=1
            if n<=8:
                B=direct_broom(n,k)
                assert Fraction(B,P)>=L,(n,k,B,L)
                small+=1
    return checks,small


if __name__=='__main__':
    print('coupling state/pair/quantile checks',check_coupling(),flush=True)
    print('exact shifted-hook identities / direct broom checks',check_brooms(),flush=True)
