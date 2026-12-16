#!/usr/bin/env python3
"""Exact order-two cyclic palette tests, constructive parity lift and witnesses."""
from itertools import combinations, product
from random import Random


def components(n, edges):
    A = [[] for _ in range(n)]
    for u, v in edges:
        A[u].append(v); A[v].append(u)
    unseen = set(range(n)); out = []
    while unseen:
        root = min(unseen); unseen.remove(root); Q = [root]; c = {root: 0}; bip = True
        for u in Q:
            for v in A[u]:
                if v not in c:
                    c[v] = c[u] ^ 1; Q.append(v); unseen.remove(v)
                elif c[v] == c[u]:
                    bip = False
        out.append((Q,c,bip))
    return out


def degrees(n, edges):
    d = [0]*n
    for u,v in edges: d[u]+=1;d[v]+=1
    return d


def parity_target(n, edges, j, elementary=False):
    """Connected input. Return red-degree parities or None."""
    d = degrees(n,edges);q=2**j
    H = [(u,v) for u,v in edges if d[u]%q==d[v]%q]
    parts=components(n,H)
    if not all(b for _,_,b in parts): return None
    p = [0]*n; odd=None
    for V,c,_ in parts:
        if len(V)%2: odd=V
        for v in V:p[v]=c[v]^(0 if elementary else (d[v]//q)%2)
    if sum(p)%2:
        if odd is None:return None
        for v in odd:p[v]^=1
    return p


def realize(n, edges, p):
    """Spanning-tree parity realization, connected input."""
    A=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):A[u].append((v,i));A[v].append((u,i))
    P={0:None};Q=[0];x=[0]*len(edges);p=p[:]
    for u in Q:
        for v,i in A[u]:
            if v not in P:P[v]=(u,i);Q.append(v)
    assert len(Q)==n
    for v in reversed(Q[1:]):
        u,i=P[v];x[i]=p[v];p[u]^=p[v]
    assert p[0]==0
    return x


def proper(n,edges,x,j,elementary=False):
    d=degrees(n,edges);r=[0]*n
    for (u,v),z in zip(edges,x):r[u]+=z;r[v]+=z
    q=2**j
    W=[2*(d[v]%2)+r[v]%2 if elementary else (d[v]+q*r[v])%(2*q) for v in range(n)]
    return all(W[u]!=W[v] for u,v in edges)


def witness(j):
    if j==1:return 4,[(0,1),(1,2),(2,3),(3,1)]
    E=[(0,1)];n=2
    for ell in (3,5):
        P=[0]+list(range(n,n+ell-1))+[1];n+=ell-1
        E.extend(zip(P,P[1:]))
    for _ in range(2**(j-1)):
        E.extend(((1,n),(1,n+1),(n,n+1)));n+=2
    return n,E


def check(n,E,levels,brute=False):
    e=parity_target(n,E,1,True); failures=[]; comparisons=0; solutions=0
    if e is not None:
        assert proper(n,E,realize(n,E,e),1,True);solutions+=1
    if brute:
        assert (e is not None)==any(proper(n,E,x,1,True) for x in product((0,1),repeat=len(E)));comparisons+=1
    for j in levels:
        p=parity_target(n,E,j)
        if p is None:failures.append(j)
        else:
            assert proper(n,E,realize(n,E,p),j);solutions+=1
        if brute:
            assert (p is not None)==any(proper(n,E,x,j) for x in product((0,1),repeat=len(E)));comparisons+=1
    if e is not None:assert len(failures)<=1
    return e is not None,failures,comparisons,solutions


def main():
    N=0;valid=0;brute=0;sol=0
    for n in range(3,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1,1<<len(pairs)):
            E=[e for i,e in enumerate(pairs) if mask>>i&1]
            if len(components(n,E))!=1:continue
            v,f,b,s=check(n,E,range(1,5),True);N+=1;valid+=v;brute+=b;sol+=s
    rng=Random(47);random_n=0
    for _ in range(2000):
        n=rng.randrange(6,41);k=rng.randrange(1,n);p=rng.uniform(.06,.9)
        E=[(u,v) for u in range(k) for v in range(k,n) if rng.random()<p]
        if len(components(n,E))!=1:continue
        v,f,b,s=check(n,E,range(1,7));random_n+=1;valid+=v;sol+=s
    for j in range(1,12):
        n,E=witness(j);v,f,b,s=check(n,E,range(1,13));assert v and f==[j];sol+=s
    print(f'PASS {N} exhaustive connected graphs, {brute} exact brute comparisons, {random_n} random connected graphs, {valid} elementary-feasible inputs, {sol} constructed proper labelings, 11 exact single-failure families')
if __name__=='__main__':main()
