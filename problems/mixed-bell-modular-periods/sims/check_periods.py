#!/usr/bin/env python3
"""Exact independent finite diagnostics for mixed Bell period/preperiod theorem.
No external dependencies. Universal proof is analytic, not inferred from tests.
"""
from math import comb, factorial, gcd, lcm


def prime_factors(n):
    p = 2
    while p*p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        yield n


def vp(n, p):
    assert n > 0
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def floorlog(k, p):
    d = 0
    while k >= p:
        k //= p
        d += 1
    return d


def order(j, p):
    t, x = 1, j % p
    while x != 1:
        x = x*j % p
        t += 1
    return t


def hp(p, a, k, bp):
    d = floorlog(k,p)
    if p == 2 and a >= 2:
        d = max(d,1)
    return bp*p**(a-1+d)


def stirling(n,k):
    v = [1]+[0]*k
    for _ in range(n):
        v = [0]+[j*v[j]+v[j-1] for j in range(1,k+1)]
    return v[k]


def expected_pre(p,a,k):
    t = k//p
    e = max(m for m in range(a) if p**m*stirling(t+m,t) % p**a)
    return t+e+1


def hstep(v,q):
    return tuple(((i+1)*v[i]+(v[i-1] if i else 0)+((i+1)*v[i+1] if i+1<len(v) else 0))%q for i in range(len(v)))


def sstep(v,q):
    return (0,)+tuple((i*v[i]+v[i-1])%q for i in range(1,len(v)))


def exact_cycle(p,a,N):
    q = p**a
    assert N % q == 0
    initial = (1,)+(0,)*(N-1)
    h,s = initial,initial
    seen = {}
    hs,ss = [],[]
    while (h,s) not in seen:
        seen[(h,s)] = len(hs)
        hs.append(h); ss.append(s)
        h,s = hstep(h,q),sstep(s,q)
    start = seen[(h,s)]; T = len(hs)-start
    factors = list(prime_factors(T))
    del seen
    def measure(seq):
        # Sequence is known periodic with period T from index start.
        t=T
        for l in factors:
            while t%l==0:
                u=t//l
                if any(seq[j]!=seq[start+(j-start+u)%T] for j in range(start,len(seq))):
                    break
                t=u
        N0=start
        def value(j):
            return seq[j] if j<len(seq) else seq[start+(j-start)%T]
        while N0 and value(N0-1)==value(N0-1+t):
            N0-=1
        return t,N0
    bp = {2:3,3:13,5:781}[p]
    # Full combined-state orbit, not an arbitrary finite prefix.
    for k in range(N):
        hcol=[v[k] for v in hs]
        mcol=[(h[k]-s[k])%q for h,s in zip(hs,ss)]
        H=hp(p,a,k,bp)
        o=lcm(*(order(j,p) for j in range(1,k+1) if j%p))
        assert measure(hcol)==(H,0),(p,a,k,measure(hcol),H)
        assert measure(mcol)==(H*o,expected_pre(p,a,k)),(p,a,k,measure(mcol),H*o,expected_pre(p,a,k))
    fac=[factorial(k)%q for k in range(1,N)]
    C=[sum(f*h[k] for k,f in enumerate(fac,1))%q for h in hs]
    TB=[sum(f*(h[k]-s[k]) for k,f in enumerate(fac,1))%q for h,s in zip(hs,ss)]
    den=pow(pow(2,q,q)-1,-1,q)
    residual=[(den*sum(pow(2,q-1-j,q)*pow(j,n,q) for j in range(0,q,p))-(n==0))%q for n in range(a)]
    pre=1+max((n for n in range(a) if residual[n]),default=-1)
    assert measure(C)==(hp(p,a,0,bp),0)
    assert measure(TB)==((p-1)*hp(p,a,0,bp),pre),(p,a,measure(TB),pre)
    print('PASS orbit',p,a,N,'state tail',start,'period',T,'scalar checks',2*N+2,'TB preperiod',pre)


def literal_checks():
    # Cross-check coefficient dynamics against the literal weighted Stirling sums.
    count=0
    for q in range(2,31):
        N=q*max(1,(33+q-1)//q)
        h=(1,)+(0,)*(N-1)
        s=[1]
        for n in range(33):
            for k in range(n+1):
                assert h[k]==sum(comb(j,k)*s[j] for j in range(k,n+1))%q,(q,n,k)
                count+=1
            h=hstep(h,q)
            s=[0]+[j*(s[j] if j<len(s) else 0)+s[j-1] for j in range(1,len(s)+1)]
    print('PASS literal weighted Stirling coefficients',count)


if __name__=='__main__':
    literal_checks()
    for p,a,N in [(2,1,16),(2,2,16),(2,3,16),(2,4,16),(2,5,32),(2,6,64),(3,1,27),(3,2,27),(3,3,27),(5,1,10),(5,2,25)]:
        exact_cycle(p,a,N)
