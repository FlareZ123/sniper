"""Closed signed catenary spectrum for minimal negative-step tuples.
Requires signed_spectrum99.py for independent pointwise and raw-graph tests.
All arithmetic exact; spectrum() itself uses no period scan.
"""
from math import gcd, lcm
from random import Random
from signed_spectrum99 import cd, D, G, formula, raw


def spectrum(a,h,b,k):
    """Return {degree: (r,q)} giving one explicit witness n=aq-br per degree.
    a=kg+rho, delta=hg-b; 2<=k<a, gcd(a,b)=1, b,h>0,
    delta>=1 and not(rho=0 and delta=1) ensure minimal positive generators.
    """
    g,rho=divmod(a,k); delta=h*g-b; A=a-g
    assert 2<=k<a and h>0 and b>0 and gcd(a,b)==1
    assert delta>0 and (rho or delta!=1)
    W={0:(0,0)}
    C0=bool(rho)+max(g,delta)
    rw=int(bool(rho))
    W[C0]=(rw,h*cd(rw+a,k)-b)
    if k>=3 and a>=k+2: W[2]=(k+1,2*h)
    # Degree h+1: single-layer witnesses, or explicit multi-column witness.
    if rho or delta>h: W[h+1]=(k,2*h)
    elif delta<=g<=h+1:
        W[h+1]=W[C0] if g==h+1 else (0,h+delta)
    # All actual high degrees >h+1, using only two representatives of each
    # quotient block and the layer residue modulo P.
    if h==1 or a*(h-1)<=b*k: num,den=a,k
    else: num,den=b,h-1
    cost=lambda m: D(a,h,b,k,1,m)
    mstar=min((num//den,cd(num,den)),key=cost)
    P=k//gcd(a,k); b0=b%h
    for r in range(a):
        L=lambda l: cd(r+a*l,k)
        f=L(1)-r
        for T in range(1,P+1):
            Q=h*L(T)-b*T
            Delta=L(T)-L(T-1)
            M=h*(L(T+1)-L(T))-b
            for u in range((M-1)//h+1):
                for v in {0,b0}:
                    t=h*u+v
                    if t>=M: continue
                    Astar=max(f,-((t-b)//h))
                    Bstar=Delta+u
                    C=max(h+1,cost(max(Astar,mstar)),cost(min(Bstar,mstar)))
                    if C>h+1: W.setdefault(C,(r,Q+t))
    # All low multi-column degrees, which can occur only in this regime.
    if C0<=h and delta>g:
        sf=h//delta; sc=cd(h,delta); rem=h%delta
        assert sf>=1
        def value(K):
            clip=lambda s:min(K,max(1,s))
            return max(C0,min(G(k,rho,g,delta,h,clip(sf)),G(k,rho,g,delta,h,clip(sc))))
        if rho==0:
            for K in {sf,sc}:
                e=0 if K==sf else delta-rem
                C=value(K)
                assert C<=h
                W.setdefault(C,(0,h+delta+e))
        else:
            Kmax=k-2 if a==k+1 else (k-1)//rho
            for K in range(1,min(Kmax,sc)+1):
                C=value(K)
                if C>h: continue
                if rho*K<=k-2: r=k-rho*K
                else: r=k+1
                assert 2<=r<a
                x=k+r+rho*K
                lo=max(0,cd(x-r,A))
                e=0 if K<=sf else delta-rem
                q=h*x+delta*lo+e
                W.setdefault(C,(r,q))
    return W


def exact_period_oracle(a,h,b,k):
    """Full exact finite scan from the previously proved Agent40 period onset."""
    g,rho=divmod(a,k); d=h*g-b
    B=h*a-b; R=(h*a-k*b)//gcd(a,k)
    L=max(2,k-1,2+(2*h-1)//d)
    q0=h*(a-1)+B*L; p=lcm(R,B)
    return {c for r in range(a) for q in range(q0+p)
            if (c:=formula(a,h,b,k,r,q)) is not None}


def witness_test(a,h,b,k,W, raw_limit=0):
    raw_count=0
    gens=(a,)+tuple(h*a-i*b for i in range(1,k+1))
    for C,(r,q) in W.items():
        n=a*q-b*r
        assert 0<=r<a and 0<=n<=6*h*a*a, (a,h,b,k,C,r,q,n)
        assert formula(a,h,b,k,r,q)==C,(a,h,b,k,C,r,q,formula(a,h,b,k,r,q))
        if n<=raw_limit:
            assert raw(gens,n)==C,(a,h,b,k,C,r,q,n)
            raw_count+=1
    return raw_count


def main():
    rng=Random(991211)
    ptests=0; raw_count=0; witnessed=0; random_fibers=0; large=0
    # Exhaustive small parameter tuples, exact prior theorem's full-spectrum oracle.
    for a in range(3,10):
        for k in range(2,a):
            g,rho=divmod(a,k)
            for h in range(1,7):
                for b in range(1,h*g):
                    if gcd(a,b)!=1 or (rho==0 and h*g-b==1):continue
                    W=spectrum(a,h,b,k)
                    raw_count+=witness_test(a,h,b,k,W,100)
                    R=exact_period_oracle(a,h,b,k)
                    assert set(W)==R,(a,h,b,k,W,R)
                    ptests+=1;witnessed+=len(W)
    # Larger h,b and parameters; exact witnesses and random huge fibers.
    for _ in range(3000):
        a=rng.randrange(3,75); k=rng.randrange(2,a);g,rho=divmod(a,k)
        h=rng.randrange(2,10**5)
        b=rng.randrange(1,h*g);delta=h*g-b
        if gcd(a,b)!=1 or (rho==0 and delta==1):continue
        W=spectrum(a,h,b,k)
        raw_count+=witness_test(a,h,b,k,W,100)
        large+=1;witnessed+=len(W)
        for _ in range(20):
            r=rng.randrange(a);q=rng.randrange(0,10**12)
            C=formula(a,h,b,k,r,q)
            assert C is None or C in W,(a,h,b,k,r,q,C,W)
            random_fibers+=1
    print(dict(exact_full_spectra=ptests, large_parameter_tuples=large, explicit_witnesses=witnessed, raw_witness_checks=raw_count, random_huge_fibers=random_fibers))

if __name__=='__main__':main()
