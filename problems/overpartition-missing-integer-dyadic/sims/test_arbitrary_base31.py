"""Finite exact regressions for the arbitrary-base prime-multiplier theorem.
No sampling of the analytic prime-density conclusion is needed or claimed.
"""
from math import isqrt, prod

WITNESSES = [(1,7,1),(3,31,1),(5,127,1),(7,503,3),
 (9,2039,3),(11,8191,1),(13,32719,7),(15,131071,1),
 (17,524287,1),(19,2097143,3),(21,8388439,13),(23,33554383,7),
 (25,134217439,17),(27,536870791,11),(29,2147483647,1)]


def prime(n):
    return n >= 2 and (n == 2 or (n % 2 and all(n%d for d in range(3,isqrt(n)+1,2))))


def factors(n):
    n = abs(n)
    assert n > 0
    d, out = 2, {}
    while d*d <= n:
        while n%d == 0:
            out[d] = out.get(d,0)+1
            n //= d
        d = 3 if d == 2 else d+2
    if n > 1:
        out[n] = out.get(n,0)+1
    return out


def valuation(n,q):
    assert n
    v = 0
    while n%q == 0:
        n //= q
        v += 1
    return v


def divisors(n):
    return sorted({d for k in range(1,isqrt(n)+1) if n%k == 0 for d in (k,n//k)})


def mu(n):
    f = factors(n)
    return 0 if any(e>1 for e in f.values()) else (-1)**len(f)


def B(A,Q,V,n):
    # Signed coefficient: B_0=0, B_1=V, B_(n+2)=A B_(n+1)-Q B_n.
    a,b = 0,V
    for _ in range(n): a,b = b,A*b-Q*a
    return a


def c(D,h,A,V,t):
    if t%h: return 0
    n = t//h
    b = B(A,2**h,V,n)
    if abs(b).bit_length() > 38: raise OverflowError
    fac = factors(b)
    assert all(q%8 in (1,7) for q in fac)
    return (1+fac.get(D,0))*sum(e for q,e in fac.items() if q!=D and q%8==7)


def diff(D,h,A,V,d,p):
    if d%h: return 0
    n=d//h
    b=B(A,2**h,V,n)
    bp=B(A,2**h,V,p*n)
    assert bp%b==0 and valuation(bp,D)==valuation(b,D)
    ratio=bp//b
    assert ratio%4 == (3 if d==1 else 1)
    return ((1+valuation(V,D)+valuation(n,D))*((bp<0)^(b<0)^(d==1)))%2


def check():
    for h,D,A in WITNESSES:
        assert D%8==7 and prime(D) and D>2**h and A*A+D==2**(h+2)
    assert all(WITNESSES[i][0]>WITNESSES[i-1][0] for i in range(1,len(WITNESSES)))
    lte=delta=mobius=0
    for h,D,A,V in [(1,7,1,1),(3,23,3,1),(3,31,1,1),(5,47,9,1),(5,127,1,1)]:
        Q=2**h
        assert A*A+D*V*V==4*Q
        for n in list(range(1,151,2))+[D,D**2,3*D,5*D]:
            b=B(A,Q,V,n)
            assert valuation(b,D)==valuation(V,D)+valuation(n,D)
            lte+=1
        for r in sorted(set(range(1,34,2))|{D,3*D,D**2}):
            M=h*r
            for p in (3,5,11,13,19):
                if M%p==0: continue
                try:
                    direct=0
                    predicted=0
                    for d in divisors(M):
                        change=c(D,h,A,V,p*d)-c(D,h,A,V,d)
                        rhs=diff(D,h,A,V,d,p)
                        assert change%2==rhs
                        delta+=1
                        direct+=mu(M//d)*change
                        predicted+=mu(M//d)*rhs
                    assert direct%2==predicted%2
                    mobius+=1
                except OverflowError:
                    pass
    for D in (7,23,31):
        for E in (0,1):
            for k in (1,2,3):
                r=D**k
                support=[n for n in divisors(r) if mu(r//n) and (1+E+valuation(n,D))%2]
                assert len(support)==1
    print('15 exact prime/minimal-order witnesses;',lte,'ramified valuations;',delta,'direct cumulative differences;',mobius,'complete Mobius comparisons')

if __name__=='__main__': check()
