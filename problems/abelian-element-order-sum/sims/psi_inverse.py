#!/usr/bin/env python3
"""Exact local ratio inversion for abelian p-groups; standard library only."""
from functools import lru_cache
from math import gcd

def partitions(n, cap=None):
    if n == 0:
        yield ()
        return
    if cap is None: cap = n
    for k in range(min(n, cap), 0, -1):
        for tail in partitions(n-k, k): yield (k,) + tail

def psi(p, lam):
    s, ans = 0, 1
    for j in range(1, max(lam, default=0)+1):
        new_s = sum(min(j, x) for x in lam)
        ans += p**j * (p**new_s-p**s)
        s = new_s
    return ans

def v_p(n, p):
    assert n != 0 and p >= 2
    n, v = abs(n), 0
    while n % p == 0:
        n //= p
        v += 1
    return v

def floor_nth_root(n, d):
    assert n >= 0 and d >= 1
    if d == 1: return n
    lo, hi = 0, 1 << ((n.bit_length()+d-1)//d)
    while lo < hi:
        mid = (lo+hi+1)//2
        if mid**d <= n: lo = mid
        else: hi = mid-1
    return lo

def nearest_root_candidates(a, b, delta):
    """Necessary candidates p for R=a/b>1 and longest-part gap delta>0."""
    assert a > b > 0 and delta >= 1
    if delta == 1: return (a//b, a//b+1)
    k = floor_nth_root(a//b, delta)
    return (k if a*2**delta < b*(2*k+1)**delta else k+1,)

def is_prime(n):
    if n < 2: return False
    if n % 2 == 0: return n == 2
    k = 3
    while k*k <= n:
        if n % k == 0: return False
        k += 2
    return True

def square_kernel(n):
    """Largest integer w whose square divides positive n."""
    assert n >= 1
    w, q = 1, 2
    while q*q <= n:
        v = 0
        while n % q == 0:
            n //= q
            v += 1
        w *= q**(v//2)
        q = 3 if q == 2 else q+2
    return w

def prime_divisors(n):
    q = 2
    while q*q <= n:
        if n % q == 0:
            yield q
            while n % q == 0: n //= q
        q = 3 if q == 2 else q+2
    if n > 1: yield n

def inverse_prime_candidates(a, b, max_e, min_prime=1, max_prime=None):
    """Yield all possible (p,gap) as necessary filters, using exact integers."""
    assert a > b > 0 and gcd(a,b) == 1
    if max_e < 2: return
    D = a-b
    candidates = set()
    for delta in range(1,max_e):
        for p in nearest_root_candidates(a,b,delta):
            if p >= 2: candidates.add((p,delta))
    lim = (b-1)//D
    if max_prime is not None: lim = min(lim,max_prime)
    if lim > min_prime:
        for p in prime_divisors(square_kernel(D)):
            if p <= lim: candidates.add((p,0))
    for p,delta in sorted(candidates):
        if p <= min_prime or (max_prime is not None and p > max_prime):
            continue
        if D % (p*p*(p-1)**2) or a % p == 0 or b % p == 0:
            continue
        if is_prime(p): yield p,delta

def inverse_local_ratio(p, e, a, b, delta=None, stats=None):
    """All ordered distinct partition pairs with psi(A)/psi(B)=a/b>1.
    Binary deficit digits have e marks including position 0, gaps to final
    2e nonincreasing positive. Carry c'=(c+b*epsA-a*epsB)/p.
    """
    assert p >= 2 and a > b > 0 and gcd(a,b)==1
    if e < 2 or (a-b) % (p*p*(p-1)**2) or a % p == 0 or b % p == 0:
        return []
    v=v_p(a-b,p)
    if v>2*e-2: return []
    if delta is not None and not 0<=delta<e: return []
    N=2*e
    target=(b-a)//(p-1)

    def future_feasible(k,last,gap,count):
        r=e-count+1
        distance=N-last
        if count>e or not r<=distance<=gap*r: return False
        return max(1,k-last,(distance+r-1)//r)<=min(gap,distance-(r-1))

    def options(k,last,gap,count):
        if future_feasible(k+1,last,gap,count): yield 0,last,gap,count
        g=k-last
        if count<e and 1<=g<=gap and future_feasible(k+1,k,g,count+1):
            yield 1,k,g,count+1

    def decode(marked):
        h=[y-x-1 for x,y in zip(marked,marked[1:]+[N])]
        assert len(h)==e and h==sorted(h,reverse=True) and sum(h)==e and h[-1]>=0
        return tuple(sum(t>=i for t in h) for i in range(1,h[0]+1))

    @lru_cache(maxsize=None)
    def step(k,c,la,ga,na,lb,gb,nb):
        if k==N:
            return c==target and na==nb==e and 1<=N-la<=ga and 1<=N-lb<=gb
        for da,xa,ya,za in options(k,la,ga,na):
            for db,xb,yb,zb in options(k,lb,gb,nb):
                cc=c+b*da-a*db
                if cc%p==0 and step(k+1,cc//p,xa,ya,za,xb,yb,zb): return True
        return False

    def trace(state,A,B):
        k,c,la,ga,na,lb,gb,nb=state
        if k==N:
            P,Q=decode(A),decode(B)
            if delta is None or P[0]-Q[0]==delta:
                assert b*psi(p,P)==a*psi(p,Q)
                yield P,Q
            return
        for da,xa,ya,za in options(k,la,ga,na):
            for db,xb,yb,zb in options(k,lb,gb,nb):
                cc=c+b*da-a*db
                if cc%p: continue
                t=(k+1,cc//p,xa,ya,za,xb,yb,zb)
                if step(*t):
                    yield from trace(t,A+[k] if da else A,B+[k] if db else B)
    initial=(1,(b-a)//p,0,N,1,0,N,1)
    ans=list(trace(initial,[0],[0])) if step(*initial) else []
    if stats is not None: stats.append(step.cache_info().currsize)
    return ans

def inverse_fixed_tails(p,a,b,tailA,tailB):
    """At most one common exponent e for a prescribed ratio and two tails."""
    assert p>=2 and a>b>0 and gcd(a,b)==1
    r,s=sum(tailA),sum(tailB)
    def const(tail):
        L=max(1,max(tail,default=0))
        return (p+1)*psi(p,(L,)+tuple(tail))-p**(sum(tail)+2*L+1)
    C,D=const(tailA),const(tailB)
    k=max(r,s)
    den=b*p**(k-r+1)-a*p**(k-s+1)
    num=a*D-b*C
    if den==0 or num%den: return None
    X=num//den
    if X<=0: return None
    v=0
    while X%p==0:
        X//=p
        v+=1
    if X!=1 or (v+k)%2: return None
    e=(v+k)//2
    L,M=e-r,e-s
    if L<max(1,max(tailA,default=0)) or M<max(1,max(tailB,default=0)): return None
    P,Q=(L,)+tuple(tailA),(M,)+tuple(tailB)
    assert b*psi(p,P)==a*psi(p,Q)
    return e,P,Q

def inverse_components(a,b,max_order,min_prime=1):
    """All (p,e,A,B) realizing reduced ratio a/b at p**e<=max_order."""
    assert max_order>=1 and a>b>0 and gcd(a,b)==1
    max_e=max_order.bit_length()-1
    for p,delta in inverse_prime_candidates(a,b,max_e,min_prime):
        v=v_p(a-b,p)
        emin=max(2,delta+1,(v+3)//2)
        e=emin; n=p**e
        while n<=max_order:
            for A,B in inverse_local_ratio(p,e,a,b,delta): yield p,e,A,B
            e+=1; n*=p
