#!/usr/bin/env python3
"""Exact diagnostics for all-exponent Gold trace rigidity and rank-two shears.
Proofs of the unbounded statements use cyclic binary words and Mobius maps.
Rank-two support uniqueness for exponents other than x^3 is diagnostic only.
"""
from collections import Counter
from math import gcd
from verify_gold_shears_agent48 import MOD, field

def rank(rows):
    piv={}
    for r in rows:
        while r:
            j=r.bit_length()-1
            if j in piv:r^=piv[j]
            else:piv[j]=r;break
    return len(piv)

def check(n,k):
    N=1<<n;M=N-1;q=1<<k;d=q+1
    mul,power,tr=field(n)
    F=[power(x,d) for x in range(N)]
    def row(a):
        c=power(a,(-d)%M)
        z=sum(tr(mul(c,1<<i))<<i for i in range(n))
        return sum(z<<(j*n) for j in range(n) if a>>j&1)
    reduced=min(k,n-k)
    exceptional=n==2*reduced+2
    actual=n*n-rank(row(a) for a in range(1,N))
    expect=n+(n//2 if exceptional else 0)
    assert actual==expect, (n,k,actual,expect)
    if n==2*k+2:
        Q=1<<(n//2)
        Ls=[a for a in range(1,N) if power(a,Q)==a]
        # Every coefficient is allowed. All nonzero coefficients yield the same
        # fiber histogram by a norm scaling. Test all directly for these sizes.
        for l in Ls:
            G=[F[x]^mul(l,power(x,1<<(n-1))) for x in range(N)]
            fib=Counter(Counter(G).values())
            want={Q+2:1,1:(Q+1)*(Q//2)}
            if Q>4:want[3]=(Q+1)*((Q-4)//6)
            assert dict(fib)==want,(n,k,l,fib,want)
    print(f'n={n:2} k={k:2}: max-pair linear perturbation dimension {actual}, exceptional={exceptional}',flush=True)
    if n%6==0:
        t=next(a for a in range(2,N) if power(a,3)^a^1==0)
        v=power(t,(-d)%M)
        A=(0,1,t,t^1);B=(0,1,v,v^1)
        assert power(t^1,(-d)%M)==v^1
        normals=[None]+[power(a,(-d)%M) for a in range(1,N)]
        for j in (0,1):
            def f(b,c):
                x,y=c in (1,t^1), c in (t,t^1)
                r,s=b in (1,v^1), b in (v,v^1)
                return (r*(x^y)^s*y) if j==0 else (r*x^s*(x^y))
            allowed=[[b for b in B if not f(b,c)] for c in A]
            L=[(tr(z)^tr(mul(v,z)))^mul(t,tr(mul(v,z))) if j==0 else tr(z)^mul(t,tr(z)^tr(mul(v,z))) for z in range(N)]
            assert len({x^L[F[x]] for x in range(N)})==N
            signatures=set()
            for a in range(1,N):
                # Slice equality is equality of these canonical restricted
                # functional representatives. For empty slice a=c !=0 use
                # any normal in B that has constant value 1 on that slice.
                sig=[]
                for c,Z in zip(A,allowed):
                    b=normals[a^c] if a!=c else next(b for b in B if f(b,c))
                    sig.append(min(b^z for z in Z))
                signatures.add(tuple(sig))
            print(f'  rank-two orientation {j}: {len(signatures)+1} distinct supports (finite test)',flush=True)
            assert len(signatures)+1==N

if __name__=='__main__':
    for n in MOD:
        for k in range(1,n):
            if gcd(n,k)==1:check(n,k)
    print('PASS: all tests')
