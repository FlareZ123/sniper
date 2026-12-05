#!/usr/bin/env python3
"""Direct exact finite replay of the sheared-Gold triplicate theorem."""
from collections import Counter

def mul(x,y,n,p):
    z=0
    while y:
        if y&1: z ^= x
        y >>= 1; x <<= 1
        if x>>n: x ^= p
    return z

def check(n,p):
    N=1<<n
    # A full nonzero cycle establishes that the quotient is a field.
    a=1; log=[-1]*N
    for i in range(N-1):
        assert a and log[a]==-1
        log[a]=i; a=mul(a,2,n,p)
    assert a==1 and all(v>=0 for v in log[1:])
    def tr(a):
        v=a
        for _ in range(n-1):
            a=mul(a,a,n,p); v^=a
        assert v in (0,1)
        return v
    F=[mul(mul(x,x,n,p),x,n,p) for x in range(N)]
    P=[x^tr(F[x]) for x in range(N)]
    assert all(P[P[x]]==x for x in range(N))
    G=[F[P[x]] for x in range(N)]
    fibers={}
    for x,g in enumerate(G): fibers.setdefault(g,[]).append(x)
    assert fibers[0]==[0] and all(len(xs)==3 for c,xs in fibers.items() if c)
    assert all((xs[0]^xs[1]^xs[2])==tr(c) for c,xs in fibers.items() if c)
    assert any(tr(c) for c in fibers)
    H={}
    for a in range(N):
        D=frozenset(G[x]^G[x^a] for x in range(N))
        assert len(D)==(1 if a==0 else N//2)
        H.setdefault(D,[]).append(a)
    counts=Counter(map(len,H.values()))
    expected=N-(8 if n%6==0 else 2)
    assert len(H)==expected
    assert counts==({1:N-15,2:6,3:1} if n%6==0 else {1:N-3,3:1})
    print(f'n={n}: APN, 3-to-1; nonzero-sum fibers={sum(tr(c) for c in fibers)}; distinct differential sets={len(H)}; classes={dict(sorted(counts.items()))}')

if __name__=='__main__':
    for n,p in [(4,0x13),(6,0x43),(8,0x11d),(10,0x409),(12,0x1053)]:
        check(n,p)
