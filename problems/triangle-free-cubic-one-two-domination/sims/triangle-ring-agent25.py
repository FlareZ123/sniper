"""Exact local type and two-port min-sum transfer certificate."""
from itertools import product, permutations
import numpy as np
INF=100000
BITS=[[(0,0)],[(1,0),(0,1)],[(1,1)],[(1,0),(0,1)],[(1,1)]]
MATE=[0,1,3,2,4]
WEIGHT=[0,3,4,5,6]
EDGES=[(0,8),(0,7),(0,4),(1,9),(1,2),(1,11),(2,5),(2,13),(3,7),
       (3,10),(3,11),(4,6),(4,7),(5,10),(5,6),(6,8),(8,13),(9,11),
       (9,12),(10,12),(12,13)]
PORTS=(0,8)
EXPECTED=np.array([[144,144,142,143,144],[144,144,145,143,144],
                   [145,145,143,144,145],[146,146,144,145,146],
                   [147,147,145,146,147]])

def local():
    T=np.full((5,5,5),INF,dtype=np.int32)
    for ts in product(range(5),repeat=3):
        for bs in product(*(BITS[t] for t in ts)):
            ok=True
            for i,t in enumerate(ts):
                nb=(bs[(i-1)%3][1],bs[(i+1)%3][0])
                for j in range(2):
                    if (t in (0,2) or (t==1 and bs[i][j])) and not nb[j]:ok=False
            if ok:T[ts]=sum(WEIGHT[t] for t in ts);break
    assert (T<INF).sum()==69
    assert all(np.array_equal(T,T.transpose(p)) for p in permutations(range(3)))
    return T

def certificate():
    n=14;E=EDGES[1:];k=len(E);T=local();factors=[]
    for v in range(n):
        I=[i for i,(a,b) in enumerate(E) if v in (a,b)]
        if v==PORTS[0]:I.append(k)
        if v==PORTS[1]:I.append(k+1)
        assert len(I)==3
        a=T.copy()
        for j,i in enumerate(I):
            if i<k and E[i][1]==v:a=np.take(a,MATE,axis=j)
        perm=np.argsort(I);factors.append((tuple(sorted(I)),a.transpose(perm)))
    remaining=set(range(k));order=[]
    while remaining:
        v=min(remaining,key=lambda i:(len(set().union(*(set(X) for X,a in factors if i in X))),i))
        take=[(X,a) for X,a in factors if v in X]
        factors=[(X,a) for X,a in factors if v not in X]
        scope=sorted(set().union(*(set(X) for X,a in take)))
        b=np.zeros((5,)*len(scope),dtype=np.int32)
        for X,a in take:b+=a.reshape(tuple(5 if i in X else 1 for i in scope))
        b=b.min(axis=scope.index(v));scope.remove(v)
        factors.append((tuple(scope),b));remaining.remove(v);order.append(v)
    S=np.zeros((5,5),dtype=np.int32)
    for X,a in factors:S+=a.reshape(tuple(5 if i in X else 1 for i in (k,k+1)))
    assert np.array_equal(S,EXPECTED),(S,EXPECTED)
    A=S[:,MATE];phi=np.array([0,0,-1,-2,0])
    assert np.all(A>=144+phi[None,:]-phi[:,None]);assert A[0,0]==144
    G=[set() for _ in range(n)]
    for u,v in EDGES:
        assert u!=v and v not in G[u];G[u].add(v);G[v].add(u)
    assert all(len(N)==3 for N in G)
    for u,v in EDGES:
        G[u].remove(v);G[v].remove(u)
        seen={0};todo=[0]
        while todo:
            for w in G[todo.pop()]-seen:seen.add(w);todo.append(w)
        assert len(seen)==n
        G[u].add(v);G[v].add(u)
    print('Local feasible ordered type tuples:',int((T<INF).sum()))
    print('Elimination order:',order)
    print('Two-port signature:\n',S)
    print('Exact ring cost 144 per block; domination 48 per 84 vertices.')
if __name__=='__main__':certificate()
