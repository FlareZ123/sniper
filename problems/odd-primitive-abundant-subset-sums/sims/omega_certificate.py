"""Exact fixed-Omega certification for odd strictly primitive abundant numbers.

Requires check.py and sweep_support.py in this directory, and SymPy.
Usage: python omega_certificate.py [maximum_Omega, default 7].
No numerical cutoff on n. All abundance/gap decisions use exact integers
or Fraction. primepi is used only to count, not to justify coverage.
"""
from sweep_support import core_profile, last_true
from check import F, H, h, intervals, prod
from sympy import nextprime, primepi
from collections import Counter

def compositions(n):
    if n == 0:
        yield ()
    else:
        for k in range(1, n+1):
            for a in compositions(n-k):
                yield (k,) + a

def bound(core, exponents, lo):
    # Every remaining prime is at least lo. h(q,e) decreases in q.
    def feasible(q):
        return core*prod((h(q,e) for e in exponents),start=F(1))>=2
    if core>=2 or not feasible(lo):
        return lo-1
    hi=lo
    while feasible(hi):
        hi*=2
    l=lo
    while l+1<hi:
        m=(l+hi)//2
        if feasible(m):
            l=m
        else:
            hi=m
    return l

def last_range(P,a,lo,b):
    if lo>b:
        return None
    r=len(P);core=H(P,a[:-1])
    lower=lo
    for i in range(r):
        aa=list(a[:-1]);aa[i]-=1
        lower=max(lower,last_true(H(P,aa),a[-1],lo,b)+1)
    lower=max(lower,last_true(core,a[-1]-1,lo,b)+1)
    # Strictly abundant rather than nondeficient.
    if lower<=b and core*h(b,a[-1])==2:
        b-=1
    return (lower,b) if lower<=b else None

def prime_ranges(total,nodes):
    for a in compositions(total):
        def go(P,core):
            r=len(P);nodes[r]+=1
            lo=P[-1]+2 if P else 3
            b=bound(core,a[r:],lo)
            if b<lo:
                return
            if r==len(a)-1:
                R=last_range(P,a,lo,b)
                if R is not None:
                    yield P,a,*R
                return
            # A proper prefix of a strictly primitive abundant n is deficient.
            q=int(nextprime(max(lo-1,last_true(core,a[r],lo,b))))
            while q<=b:
                new=core*h(q,a[r]);assert new<2
                yield from go(P+(q,),new)
                q=int(nextprime(q))
        yield from go((),F(1))

def certify(total,base_margin=27):
    nodes=Counter();stats=Counter();worst=(0,0);wit=None
    for P,a,l,b in prime_ranges(total,nodes):
        stats["groups"]+=1
        count=int(primepi(b)-primepi(l-1))
        if count==0:
            stats["empty"]+=1;continue
        stats["count"]+=count
        assert P
        m,t,L,D=core_profile(P,a[:-1])
        if L is not None and L<=base_margin and b*D<=t-2*L+1:
            stats["grouped"]+=1;worst=max(worst,(L,0));continue
        stats["direct_groups"]+=1
        q=int(nextprime(l-1));checked=0
        while q<=b:
            n=m*q**a[-1];I,_=intervals(P+(q,),a)
            c=next(((x,y) for x,y in I if 2*x<=n+1<=2*y),None)
            assert c is not None,(n,P,a)
            L=max(c[0],n-c[1])
            if L>worst[0]:
                worst=(L,n);wit=(P+(q,),a,c)
            checked+=1;q=int(nextprime(q))
        assert checked==count
        stats["direct_cases"]+=checked
    print("Omega",total,"nodes",dict(sorted(nodes.items())),dict(stats),
          "maximum certified margin",worst,"witness",wit,flush=True)
    return stats,worst,wit

if __name__=="__main__":
    import sys
    maximum=int(sys.argv[1]) if len(sys.argv)>1 else 7
    expected=[0,0,0,0,121,15772,102896101]
    for total in range(1,maximum+1):
        stats,worst,wit=certify(total)
        if total<=7:
            assert stats["count"]==expected[total-1]
            assert worst[0]<=36
        if total==7:
            assert worst==(36,38160135)
            assert wit[0]==(3,5,13,37,41,43)
            assert wit[1]==(2,1,1,1,1,1)
