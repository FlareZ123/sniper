#!/usr/bin/env python3
"""Exact finite witnesses for generalized dihedral/dicyclic groups with cyclic 2-primary rotation part."""
from itertools import product

CASES=[
    [4,[3],[3],1,0,0,[19,21,24,54,66,70,71]],
    [4,[3],[3],1,2,0,[16,23,26,31,44,50,53,61,67,70]],
    [4,[3],[3],3,0,0,[29,30,33,46,57,65]],
    [4,[3],[3],3,1,0,[4,7,12,15,22,23,25,26,59,61,67,71]],
    [4,[3,3],[],3,1,0,[23,25,30,33,40,44,49,53,57,66]],
    [4,[],[3,3],1,0,0,[10,24,25,28,36,66,69]],
    [4,[3],[3],1,0,2,[15,19,30,41,42,58,60]],
    [4,[3],[3],1,2,2,[15,23,26,30,58,59,66]],
    [4,[3],[3],3,0,2,[21,24,29,46,47,66]],
    [4,[3],[3],3,1,2,[3,6,23,26,30,33,44,48,57,70]],
    [4,[3,3],[],3,1,2,[12,15,23,25,36,40,47,56,63,67]],
    [4,[],[3,3],1,0,2,[16,23,34,39,43,53,59,60,67]]
]

def verify(B,P,Q,u,v,c,T):
    ds=(B,)+tuple(P)+tuple(Q)
    pts=list(product(*(range(x) for x in ds)))
    idx={x:i for i,x in enumerate(pts)}
    n=len(pts);N=2*n;T=set(T)
    alp=(u,)+(1,)*len(P)+(-1,)*len(Q)
    assert u*u%B==1 and (u+1)*v%B==0 and 2*c%B==0
    def mul(x,y):
        a,i=pts[x%n],x//n; b,j=pts[y%n],y//n
        w=tuple((a[k]+(-1 if i else 1)*b[k]+(c*i*j if k==0 else 0))%m for k,m in enumerate(ds))
        return idx[w]+n*(i^j)
    def inv(x):
        a,i=pts[x%n],x//n
        w=tuple(((a[k]+(c if k==0 else 0)) if i else -a[k])%m for k,m in enumerate(ds))
        return idx[w]+n*i
    def sig(x):
        a,i=pts[x%n],x//n
        w=tuple((a[k]*alp[k]+(v*i if k==0 else 0))%m for k,m in enumerate(ds))
        return idx[w]+n*i
    assert all(0<=x<N for x in T)
    assert {inv(sig(x)) for x in T}==T
    assert not T & {mul(sig(x),inv(x)) for x in range(N)}
    adj=[[] for _ in range(2*N)]
    for x in range(N):
        for y in range(N):
            if mul(y,inv(x)) in T:
                adj[x].append(N+y);adj[N+y].append(x)
    col=[2]+[1]*(N-1)+[0]*N
    while True:
        keys=[(col[x],tuple(sorted(col[y] for y in adj[x]))) for x in range(2*N)]
        ids={k:i for i,k in enumerate(sorted(set(keys)))}
        if len(ids)==len(set(col)):break
        col=[ids[k] for k in keys]
    assert len(set(col))==2*N,(B,P,Q,u,v,c)
    print(B,P,Q,u,v,c,len(T),len(set(col)))

if __name__=="__main__":
    for case in CASES:verify(*case)
    print("All",len(CASES),"exact witnesses passed.")
