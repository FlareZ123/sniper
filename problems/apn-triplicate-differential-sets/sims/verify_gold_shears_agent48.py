#!/usr/bin/env python3
"""Independent exact finite-field diagnostics; all proofs are symbolic."""
from collections import defaultdict
from math import gcd

MOD = {4:0x13, 6:0x43, 8:0x11b, 10:0x409, 12:0x1053}

def prem(a,b):
    while a and a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def pgcd(a,b):
    while b: a,b=b,prem(a,b)
    return a

def field(n):
    N=1<<n; p=MOD[n]
    def mul(a,b):
        c=0
        while b:
            if b&1: c^=a
            a<<=1
            if a&N:a^=p
            b>>=1
        return c
    def power(a,e):
        b=1
        while e:
            if e&1:b=mul(b,a)
            a=mul(a,a); e>>=1
        return b
    # Rabin irreducibility: every prime divisor l of n needs gcd(X^(2^(n/l))-X,p)=1.
    assert power(2,N)==2
    for l in range(2,n+1):
        if n%l==0 and all(l%i for i in range(2,int(l**.5)+1)):
            assert pgcd(power(2,1<<(n//l))^2,p)==1
    def tr(a):
        v=0
        for _ in range(n):v^=a;a=mul(a,a)
        assert v in (0,1)
        return v
    return mul,power,tr

def test(n,k):
    N=1<<n;d=(1<<k)+1
    mul,power,tr=field(n)
    omega=next(x for x in range(2,N) if power(x,3)==1)
    roots={1,omega,omega^1}
    F=[power(x,d) for x in range(N)]
    T=[tr(c) for c in range(N)]
    P=[x^T[F[x]] for x in range(N)]
    assert all(P[P[x]]==x for x in range(N))
    G=[F[P[x]] for x in range(N)]
    fib=defaultdict(list)
    for x,c in enumerate(G):fib[c].append(x)
    assert fib[0]==[0]
    assert len(fib)==(N+2)//3
    for c,xs in fib.items():
        if c: assert len(xs)==3 and xs[0]^xs[1]^xs[2]==T[c]
    assert any(T[c] for c in fib)
    A=G[:]
    for j in range(n):
        for x in range(N):
            if x>>j&1:A[x]^=A[x^(1<<j)]
    assert max(x.bit_count() for x in range(N) if A[x])==3
    images=defaultdict(list)
    for a in range(N):
        bits=bytearray(N//8)
        for x in range(N):
            y=x^a
            if a and x>y:continue
            b=G[x]^G[y];i,bit=divmod(b,8)
            if a: assert not bits[i]>>bit&1, (n,k,a,x,b)
            bits[i]|=1<<bit
        images[bytes(bits)].append(a)
    actual={frozenset(v) for v in images.values() if len(v)>1}
    pairs={frozenset((mul(omega,t),mul(omega^1,t^1)))
           for t in range(2,N) if power(t,8)==t}
    assert len(pairs)==(6 if n%3==0 else 0)
    assert actual=={frozenset(roots)}|pairs
    expected=N-2-6*(n%3==0)
    assert len(images)==expected
    for t in range(2,N):
        lhs=power(t, (N-1-d)%(N-1))^power(t^1,(N-1-d)%(N-1))
        assert (lhs==1)==(power(t,8)==t)
    print(f'n={n:2} k={k:2} d={d:4}: {len(images):4} differential sets, {len(pairs)} exceptional pairs, APN, cubic, 3-to-1',flush=True)

if __name__=='__main__':
    for n in MOD:
        for k in range(1,n):
            if gcd(k,n)==1:test(n,k)
    print('PASS: all direct field, derivative, fiber, degree, collision tests')
