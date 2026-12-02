"""Explicit WOWII 255 family. Standard library only."""
import itertools
from collections import deque

def graph(d,p,t,affine=False):
    assert d>=2 and p>d and t>=1
    H=[("h",i) for i in range(d)]
    R=list(itertools.product(range(p),repeat=d))
    if affine:
        assert all(p%q for q in range(2,int(p**0.5)+1))
        R=[tuple((a+i*b)%p for i in range(d)) for a in range(p) for b in range(p)]
    X=[("x",)+r for r in R]
    Y={(i,j):[("y",i,j,s) for s in range(t)] for i in range(d) for j in range(p)}
    N={v:set() for v in H+X+[y for ys in Y.values() for y in ys]}
    def add(u,v):
        N[u].add(v);N[v].add(u)
    for i,h in enumerate(H):
        for j in range(p):
            for y in Y[i,j]:
                add(h,y)
        for x,r in zip(X,R):
            add(h,x)
            for y in Y[i,r[i]]:
                add(x,y)
    return N,H,X

def check(d,p,t,affine=False,brute=False):
    N,H,X=graph(d,p,t,affine)
    V=set(N); n=len(V); M=len(X); k=d+1
    assert n==d*p*t+M+d
    # Pair distances at most 2, and no universal vertex.
    for v in V:
        seen={v}|N[v]
        for w in N[v]:
            seen.update(N[w])
        assert seen==V and len(N[v])<n-1
    Q=max(len(N[u]|N[v]) for u in V for v in N[u])
    assert Q==M+d+(p+d-1)*t
    assert set.union(*(N[v] for v in H+[X[0]]))==V
    if brute:
        for j in range(1,k):
            assert not any(set.union(*(N[v] for v in D))==V for D in itertools.combinations(V,j))
    print(d,p,t,affine,n,k,Q,2*n-k*Q)
    return 2*n-k*Q

if __name__=="__main__":
    assert check(2,5,14,brute=True)==1
    check(2,3,1,brute=True)
    check(3,5,2,affine=True,brute=True)
    check(4,7,2,affine=True)
    assert check(3,5,28,affine=True)>0
    print("PASS")
