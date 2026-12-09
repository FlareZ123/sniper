#!/usr/bin/env python3
"""Exact positive certificates for Dih(C2 x P x Q), P,Q odd."""
from itertools import product

CASES = [
    ((3,), (), 0, [1,2,6,7,9]),
    ((5,), (), 0, [1,4,10,11,15]),
    ((), (7,), 0, [7,8,10,15,20,21]),
    ((), (3,3), 0, [9,11,12,13,17,19,20,28,29,30,33]),
    ((3,), (3,), 0, [3,4,6,7,10,12,14,15,17,19,20,21,31,32]),
    ((3,), (3,), 1, [3,4,6,7,12,15,19,21,29,30]),
    ((3,), (5,), 0, [6,7,9,11,12,14,15,16,17,23,28,30,37,38,42,43,46,47,48,49,50,51,52,53,54,57,58]),
    ((3,), (5,), 1, [5,6,10,11,21,24,26,29,30,31,32,34,35,38,39,40,44,45,46,48,49,50,51,52,55,56]),
]

def verify(P,Q,eps,T):
    M=(2,)+P+Q
    A=list(product(*(range(m) for m in M)))
    index={v:i for i,v in enumerate(A)}
    a=len(A); n=2*a; T=set(T)
    def mul(x,y):
        e,f=x//a,y//a
        v,w=A[x%a],A[y%a]
        return index[tuple((v[i]+(-1 if e else 1)*w[i])%m for i,m in enumerate(M))]+a*(e^f)
    def inv(x):
        e=x//a; v=A[x%a]
        return index[tuple((v[i] if e else -v[i])%m for i,m in enumerate(M))]+a*e
    def sigma(x):
        e=x//a; v=A[x%a]
        return index[tuple((v[i]+eps*e)%m if i==0 else (v[i] if i<=len(P) else -v[i])%m for i,m in enumerate(M))]+a*e
    assert all(0<=x<n for x in T)
    assert {inv(sigma(x)) for x in T}==T
    assert not T & {mul(sigma(x),inv(x)) for x in range(n)}
    adj=[[] for _ in range(2*n)]
    for x in range(n):
        for y in range(n):
            if mul(y,inv(x)) in T:
                adj[x].append(n+y)
                adj[n+y].append(x)
    colors=[2]+[1]*(n-1)+[0]*n
    sizes=[len(set(colors))]
    while True:
        keys=[(colors[x],tuple(sorted(colors[y] for y in adj[x]))) for x in range(2*n)]
        ids={k:i for i,k in enumerate(sorted(set(keys)))}
        if len(ids)==len(set(colors)):
            break
        colors=[ids[k] for k in keys]
        sizes.append(len(ids))
    assert sizes[-1]==2*n,(P,Q,eps,sizes)
    print(P,Q,eps,"group order",n,"connection size",len(T),"refinement",sizes)

if __name__=="__main__":
    for case in CASES:
        verify(*case)
    print("All eight exact certificates passed.")
