#!/usr/bin/env python3
"""Exact coefficient recovery for the near-7/9 residual ODE (Agent 49).

Polynomials are little-endian lists over F_p. No external dependencies.
The self-test checks the triangular multiplier and complete series recovery
on manufactured ODE solutions, not the existence of primitive indicators.
"""
from itertools import product
import random
from math import gcd


def mul(a, b, p, n):
    out = [0] * n
    for i, x in enumerate(a[:n]):
        if x:
            for j, y in enumerate(b[:n-i]):
                out[i+j] = (out[i+j] + x*y) % p
    return out


def pad(a, n):
    return (list(a) + [0]*n)[:n]


def ode(A, B, C, S, h, p, n):
    """S^4 (A*S-B) (delta S+h*S)+C modulo X^n."""
    S = pad(S, n)
    S2 = mul(S, S, p, n)
    S4 = mul(S2, S2, p, n)
    L = [(x-y) % p for x, y in zip(mul(A, S, p, n), pad(B, n))]
    D = [((i+h)*x) % p for i, x in enumerate(S)]
    return [(x+y) % p for x, y in zip(mul(mul(S4, L, p, n), D, p, n), pad(C, n))]


def order(a, p):
    return next((i for i, v in enumerate(a) if v % p), len(a))


def recover(A, B, C, h, p, M):
    """Enumerate all unit series S through degree M satisfying the ODE
    modulo X^(M+d+1), d=min(ord A,ord B), assuming M<p, p prime.
    A and B are nonzero and h is nonzero modulo p. At most p branches.
    """
    assert 0 < h < p and 0 <= M < p
    a, b = order(A, p), order(B, p)
    assert a < len(A) and b < len(B)
    d = min(a, b)
    ad, bd = pad(A, d+1)[d] % p, pad(B, d+1)[d] % p
    if any(ode(A, B, C, [1], h, p, d+1)):
        return []
    states = [[1]]
    for i in range(1, M+1):
        factor = (ad*(i+6*h)-bd*(i+5*h)) % p
        nxt = []
        for S in states:
            error = ode(A, B, C, S, h, p, i+d+1)[i+d]
            if factor:
                nxt.append(S + [-error*pow(factor, -1, p) % p])
            elif error == 0:
                nxt.extend(S+[v] for v in range(p))
        states = nxt
    return states


def series_quotient(a, b, p, n):
    assert b[0] % p
    q = [0]*n
    inv = pow(b[0], -1, p)
    for i in range(n):
        q[i] = (pad(a,n)[i]-sum(b[j]*q[i-j] for j in range(1,min(i+1,len(b))))) * inv % p
    return q


def power(a, k, p, n):
    b = [1]
    for _ in range(k):
        b = mul(b,a,p,n)
    return pad(b,n)


def root4(a, p, n):
    assert a[0] % p == 1 and p > 2
    S = [1]
    for i in range(1,n):
        S.append((pad(a,n)[i]-power(S,4,p,i+1)[i])*pow(4,-1,p) % p)
    return S


def divides_x_power_minus_1(F, t, p):
    """Monic divisibility test without factoring or enumerating a subgroup."""
    b = len(F)-1
    assert F[-1] == 1 and 0 < b < t
    rem = [0]*(t+1)
    rem[0], rem[t] = p-1, 1
    for i in range(t,b-1,-1):
        c=rem[i]
        if c:
            for j in range(b+1):
                rem[i-b+j]=(rem[i-b+j]-c*F[j])%p
    return not any(rem[:b])


def normalized_polynomials(p, D):
    """Nonzero degree <=D polynomials, first nonzero coefficient 1."""
    for i in range(D+1):
        for tail in product(range(p),repeat=D-i):
            yield [0]*i+[1]+list(tail)


def candidate_factors(p, t, h, k):
    """Exhaustive author-level algorithm in the proved near-boundary range.
    Caller supplies an odd prime p. Yields monic primitive smaller-fiber
    root polynomials of exact indicator degree t-h, with possible duplicates.
    This is deliberately a reference implementation, not a practical large
    parameter search. Runtime is p^O(w) poly(t,log p), not a 2^t mask scan.
    """
    e, eps = t-4*h, int(t==p-1)
    w=2*e-h
    assert p>t and (p-1)%t==0 and w>=0 and e>11*w+14
    if not (e-w<=k and 2*k<=2*e+w): return
    if (8*e-3*w-k)%2: return
    b=(8*e-3*w-k)//2
    a=b-h
    qa=(4*e+w-3*k)//2
    qr=(2*e+w-k)//2
    D5,D6,DZ=k-e+2*w,2*(k-e+w),2*e+w-2*k
    M=max(qa,qr)
    assert 0<a<h and 0<b<=t//2 and M+min(D5,D6)<e-w
    for A in normalized_polynomials(p,D5):
        for B in product(range(p),repeat=D6+1):
            if not any(B): continue
            for tail in product(range(p),repeat=w+DZ+eps+1):
                if not any(tail): continue
                C=[0]*w+list(tail)
                for Sp in recover(A,B,C,h,p,M):
                    T5=power(Sp,5,p,qa+1)
                    T6=power(Sp,6,p,qr+1)
                    Sl=series_quotient(T6,T5,p,e)
                    if Sl[:M+1]!=Sp: continue
                    if power(Sl,5,p,e)!=pad(T5,e) or power(Sl,6,p,e)!=pad(T6,e): continue
                    Pl=power(Sl,4,p,e)
                    for top in product(range(p),repeat=eps+1):
                        S=root4(Pl+list(top),p,h)
                        if any(S[a+1:]) or not S[a]: continue
                        inv=-pow(S[a],-1,p)
                        A0=[inv*x%p for x in reversed(S[:a+1])]
                        for beta in range(1,p):
                            F=[x*pow(beta,-1,p)%p for x in A0]+[0]*(b-a-1)+[1]
                            d=t
                            for i,x in enumerate(F):
                                if x: d=gcd(d,i)
                            if d==1 and divides_x_power_minus_1(F,t,p):
                                yield tuple(F)


def selftest():
    rng = random.Random(490713)
    cases = resonant = equal_leads = 0
    for p in (17,31,53):
        for _ in range(70):
            h=rng.randrange(1,p)
            M=8
            d=rng.randrange(4)
            ad=rng.randrange(1,p)
            bd=ad if rng.randrange(3)==0 else rng.randrange(1,p)
            if rng.randrange(2)==0:
                # Force a resonance at a chosen degree if possible.
                i=rng.randrange(1,M+1)
                den=(i+5*h)%p
                if den and (i+6*h)%p:
                    bd=ad*(i+6*h)*pow(den,-1,p)%p
            A=[0]*d+[ad]+[rng.randrange(p) for _ in range(2)]
            B=[0]*d+[bd]+[rng.randrange(p) for _ in range(2)]
            S=[1]+[rng.randrange(p) for _ in range(M)]
            n=M+d+1
            C=[-x%p for x in ode(A,B,[],S,h,p,n)]
            got=recover(A,B,C,h,p,M)
            assert S in got
            assert all(not any(ode(A,B,C,s,h,p,n)) for s in got)
            assert len(got)<=p
            res=[i for i in range(1,M+1) if (ad*(i+6*h)-bd*(i+5*h))%p==0]
            assert len(res)<=1
            if not res: assert got==[S]
            resonant+=bool(res)
            equal_leads+=ad==bd
            # Compare literal perturbations with the claimed coefficient.
            for i in range(1,M+1):
                prefix=S[:i]
                base=ode(A,B,C,prefix,h,p,i+d+1)[i+d]
                z=rng.randrange(p)
                test=ode(A,B,C,prefix+[z],h,p,i+d+1)[i+d]
                assert (test-base-z*(ad*(i+6*h)-bd*(i+5*h)))%p==0
            assert root4(power(S,4,p,M+1),p,M+1)==S
            assert series_quotient(power(S,6,p,M+1),power(S,5,p,M+1),p,M+1)==S
            cases+=1
    # Exhaustive small-series checks; includes zero leading coefficient on one side.
    exhaustive=0
    p=5
    M=3
    for ad,bd in product(range(p),repeat=2):
        if ad==bd==0: continue
        A=[ad,1]; B=[bd,1]
        d=min(order(A,p),order(B,p))
        for h in range(1,p):
            # Bucket every possible unit series by exact residual.
            by={}
            for tail in product(range(p),repeat=M):
                S=[1]+list(tail)
                C=tuple(-x%p for x in ode(A,B,[],S,h,p,M+d+1))
                by.setdefault(C,[]).append(tuple(S))
            for C,sol in by.items():
                assert sorted(map(tuple,recover(A,B,C,h,p,M)))==sorted(sol)
                exhaustive+=1
    print(f'PASS {cases} synthetic series ({resonant} resonant, {equal_leads} equal leads), {cases*8} coefficient perturbations, {exhaustive} exhaustive residual buckets')

if __name__=='__main__':
    selftest()
