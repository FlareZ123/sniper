"""Exact labeled reversible-2-structure counts and module-reversal orbits.
Here palette size s, fixed colors f, p=(s-f)/2 conjugation pairs.
T[n]=s**binom(n,2), P[n]=number of prime structures (n>=3),
S[n]=number of module-reversal orbits. All computations over integers.
"""
from math import comb, factorial
from functools import lru_cache


def bell(parts,n,k):
    """Labeled partitions into k nonempty blocks, each weighted by parts[size]."""
    @lru_cache(None)
    def b(n,k):
        if k==0: return int(n==0)
        if n<k: return 0
        return sum(comb(n-1,i-1)*parts[i]*b(n-i,k-1) for i in range(1,n-k+2))
    return b(n,k)


def raw(s,f,N):
    assert 0<=f<=s and (s-f)%2==0
    p=(s-f)//2
    t=[0]+[s**comb(n,2) for n in range(1,N+1)]
    c,l,pr=[0]*(N+1),[0]*(N+1),[0]*(N+1)
    for n in range(2,N+1):
        a=[t[i]-c[i] for i in range(n)]+[0]
        b=[t[i]-l[i] for i in range(n)]+[0]
        c[n]=sum(bell(a,n,k) for k in range(2,n+1))
        l[n]=sum(factorial(k)*bell(b,n,k) for k in range(2,n+1))
        pr[n]=t[n]-f*c[n]-p*l[n]-sum(pr[k]*bell(t,n,k) for k in range(3,n))
        assert pr[n]>=0
    if N>=2: assert pr[2]==0
    return t,pr


def orbits(s,f,N):
    p=(s-f)//2
    t,pr=raw(s,f,N)
    _,fixed=raw(f,f,N)
    porb=[(x+y)//2 for x,y in zip(pr,fixed)]
    assert all((x+y)%2==0 for x,y in zip(pr,fixed))
    S=[0]*(N+1); H=[0]*(N+1); S[1]=1
    for n in range(2,N+1):
        a=[S[i]-H[i] for i in range(n)]+[0]
        H[n]=sum(bell(a,n,k) for k in range(2,n+1))
        S[n]=(f+p)*H[n]+sum(porb[k]*bell(S,n,k) for k in range(3,n+1))
        # For k=n all blocks are singletons; bell never needs S[n] if k>=2.
    return S


if __name__=='__main__':
    for q in (2,3,4,5):
        f,s=q-1,q*q-1
        S=orbits(s,f,8)
        print(q, 'per fixed star norms:',S[1:])
        print(q, 'total K2..K9:',[f**k*S[k] for k in range(1,9)])
