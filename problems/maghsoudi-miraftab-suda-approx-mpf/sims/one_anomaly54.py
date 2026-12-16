#!/usr/bin/env python3
"""Literal checks of the A44-to-excess augmentation (not an unbounded proof)."""
from collections import Counter

def construct(p):
    assert p >= 3 and p % 2 == 1
    q = p+2
    forbidden = {(0,1),(0,2)} | {(i,i+1) for i in range(3,q,2)}
    Q = [(i,j) for i in range(q) for j in range(i+1,q) if (i,j) not in forbidden]
    U = lambda j: j
    V = lambda i: q+i
    Z = lambda i,j,k: 2*q+k*q*q+i*q+j
    n = 2*q+p*q*q+1
    s = n-1
    u,v = U(0),V(0)
    B,C,A = [0]*n,[0]*n,[0]*n
    def edge(M,i,j):
        assert i != j and not (M[i] >> j & 1)
        M[i] |= 1<<j
        M[j] |= 1<<i
    for i,j in Q:
        edge(B,V(i),V(j))
        edge(C,U(i),U(j))
    for k in range(p):
        for j in range(q):
            edge(B,U(j),Z(0,j,k))
            edge(C,V(j),Z(j,0,k))
            for i,l in Q:
                edge(B,Z(i,j,k),Z(l,j,k))
                edge(C,Z(j,i,k),Z(j,l,k))
        for i,j in Q:
            edge(A,U(i),Z(0,j,k)); edge(A,U(j),Z(0,i,k))
            edge(A,V(i),Z(j,0,k)); edge(A,V(j),Z(i,0,k))
            for l,m in Q:
                edge(A,Z(i,l,k),Z(j,m,k)); edge(A,Z(i,m,k),Z(j,l,k))
        edge(A,s,Z(0,0,k))
    edge(B,v,s); edge(C,u,s); edge(A,u,v)
    assert all(not (x&y) for x,y in zip(B,C))
    assert [x.bit_count() for x in B] == [p]*(n-1)+[1]
    assert [x.bit_count() for x in C] == [p]*(n-1)+[1]
    for i in range(n):
        for j in range(n):
            assert (B[i]&C[j]).bit_count() == (A[i]>>j&1) + (p-1)*(i==u and j==v), (p,i,j)
    deg = [x.bit_count() for x in A]
    assert deg[s] == p and deg[u] == deg[v] == p*p-p+1
    assert Counter(deg) == Counter({p:1,p*p-p+1:2,p*p:n-3})
    seen=1
    while True:
        old=seen; active=seen
        while active:
            a=active&-active; active-=a; seen|=A[a.bit_length()-1]
        if seen==old: break
    assert seen == (1<<n)-1
    return {'p':p,'order':n,'entries':n*n,'target_degree_histogram':dict(sorted(Counter(deg).items())), 'connected':True}

if __name__ == '__main__':
    import json
    print(json.dumps([construct(p) for p in (3,5,7,9)], indent=2))
