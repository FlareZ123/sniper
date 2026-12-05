"""Finite diagnostics for the two-branch uniform-gadget proof (not a proof premise)."""
from collections import deque
from functools import lru_cache
from random import Random
from math import inf


def bfs(A, r, W=None):
    W = set(range(len(A))) if W is None else W
    D = {r: 0}; Q = deque([r])
    while Q:
        u = Q.popleft()
        for v in A[u] & W:
            if v not in D:
                D[v] = D[u] + 1; Q.append(v)
    return D


def components(A, W):
    W = set(W)
    while W:
        C = set(bfs(A, min(W), W)); W -= C; yield C


def construct(k, barrier, bip):
    """barrier(j) >= 1 nondecreasing. Bipartite length 2s-c, else 2s."""
    if k == 1:
        return [{1}, {0, 2}, {1}], [0, 1, 0], [0, 1, 0]
    H, lab, col = construct(k-1, barrier, bip)
    s = barrier(k); assert s >= max(lab)
    A, labels, colors = [set()], [0], [0]
    def vertex(d, c):
        u = len(A); A.append(set()); labels.append(d); colors.append(c); return u
    def edge(u, v):
        A[u].add(v); A[v].add(u)
    for _ in range(2):
        ids = [vertex(d, c) for d, c in zip(lab, col)]
        for u, adj in enumerate(H):
            for v in adj:
                if u < v: edge(ids[u], ids[v])
        for v, d, c in zip(ids, lab, col):
            L = 2*s-c if bip else 2*s
            # Walk from 0 to s and back to d; pad at 0.
            pad = L-(2*s-d)
            if bip:
                assert pad >= 0 and pad % 2 == 0
                walk = [0]+[1, 0]*(pad//2)+list(range(1, s+1))+list(range(s-1,d-1,-1))
            else:
                walk = [0]*(pad+1)+list(range(1, s+1))+list(range(s-1,d-1,-1))
            assert len(walk) == L+1 and walk[-1] == d and max(walk)-min(walk) == s
            prev = 0
            for j in range(1,L):
                w = vertex(walk[j], j%2); edge(prev,w); prev=w
            edge(prev,v)
    assert len(A)==1+2*sum(2*s-c if bip else 2*s for c in col)
    assert all(abs(labels[u]-labels[v])<=1 for u,adj in enumerate(A) for v in adj)
    if bip:
        assert all(labels[u]%2==colors[u] for u in range(len(A)))
        assert all(colors[u]!=colors[v] for u,adj in enumerate(A) for v in adj)
    return A,labels,colors


def forest(A,W):
    return all(sum(len(A[u]&C) for u in C)==2*(len(C)-1) for C in components(A,W))


def depth_decision(A,ell):
    masks=[sum(1<<v for v in adj) for adj in A]
    def bits(S):
        while S:
            x=S&-S; yield x.bit_length()-1; S-=x
    def ccs(S):
        while S:
            C=0; Q=S&-S
            while Q:
                x=Q&-Q; Q-=x
                if C&x: continue
                C|=x; Q|=masks[x.bit_length()-1]&S&~C
            yield C; S-=C
    def windows(S,r):
        layers=[]; Q=1<<r; seen=0
        while Q:
            layers.append(Q); seen|=Q
            Q=sum(()) # reset bitset; OR neighbors below
            for u in bits(layers[-1]): Q|=masks[u]
            Q&=S&~seen
        if len(layers)<=ell: return None
        return [sum(layers[i:i+ell]) for i in range(len(layers))]
    @lru_cache(None)
    def can(S,d):
        if not S:return True
        C=list(ccs(S))
        if len(C)>1:return all(can(c,d) for c in C)
        n=S.bit_count()
        if all((masks[u]&S).bit_count()==n-1 for u in bits(S)):return True
        if d==0:return False
        for u in bits(S):
            if can(S^(1<<u),d-1):return True
        for r in bits(S):
            Ws=windows(S,r)
            if Ws is not None and all(can(W,d-1) for W in Ws):return True
        return False
    return lambda d:can((1<<len(A))-1,d)


def random_template(rng,b,t):
    # Vertex 0 is port, 1..t private; t+1..t+b boundary.
    N=1+t+b; A=[set() for _ in range(N)]
    for u in range(1,N):
        v=rng.randrange(u);A[u].add(v);A[v].add(u)
    for u in range(N):
        for v in range(u):
            if rng.randrange(4)==0:A[u].add(v);A[v].add(u)
    return A


def gadget_test(rng,H,col,templates,b):
    n=len(H); A=[set(x) for x in H]
    boundary=list(range(n,n+b)); A += [set() for _ in boundary]
    root=len(A);A.append(set())
    def edge(u,v):A[u].add(v);A[v].add(u)
    edge(root,boundary[0])
    for v in boundary[1:]:
        if rng.randrange(2):edge(root,v)
    ids=[]
    for u,c in enumerate(col):
        T=templates[c]; t=len(T)-1-b
        p=[u]+list(range(len(A),len(A)+t))+boundary; A += [set() for _ in range(t)]
        for x,adj in enumerate(T):
            for y in adj:
                if x<y:edge(p[x],p[y])
        ids.append(p)
    checks=0
    for r in boundary+[root]:
        D=bfs(A,r); assert len(D)==len(A)
        delta=[]; within=[]
        for T in templates:
            t=len(T)-1-b
            ds=[bfs(T,j) for j in range(len(T))]
            delta.append(min(D[z]+ds[t+1+i].get(0,inf) for i,z in enumerate(boundary)))
            within.append(ds)
        pred=delta if len(delta)==1 else [min(delta[c],delta[1-c]+1) for c in (0,1)]
        low=min(pred)
        for u,c in enumerate(col):
            assert D[u]==pred[c]
            T=templates[c];t=len(T)-1-b; ds=within[c]
            for x in range(t+1):
                value=min(pred[c]+ds[0].get(x,inf),min(D[z]+ds[t+1+i].get(x,inf) for i,z in enumerate(boundary)))
                assert D[ids[u][x]]==value
                checks+=1
        for ell in range(len(templates),6):
            W={v for v,d in D.items() if low<=d<low+ell}
            assert set(range(n))<=W
            for c,T in enumerate(templates):
                p=[tuple(x in W for x in ids[u]) for u in range(n) if col[u]==c]
                assert len(set(p))==1
    return checks


def main():
    windows=0; exact=0
    for bip in (False,True):
        for m in (2,3,4):
            for k in (1,2,3,4):
                A,L,_=construct(k,lambda j:m,bip)
                for i in range(max(L)+1):
                    assert forest(A,{u for u,d in enumerate(L) if i<=d<i+m})
                    windows+=1
        for k,s in [(1,2),(2,2),(3,1 if not bip else 2)]:
            A,_,_=construct(k,lambda j:s,bip)
            for ell in range(2 if bip else 1,5):
                can=depth_decision(A,ell)
                assert not can(k-1),(bip,k,s,ell)
                exact+=1
    rng=Random(251205); distance_checks=0
    for two in (False,True):
        for _ in range(200):
            n=rng.randrange(3,8);H=[set() for _ in range(n)]
            colors=[0]*n
            for u in range(1,n):
                v=rng.randrange(u);H[u].add(v);H[v].add(u)
                colors[u]=1-colors[v] if two else 0
            for u in range(n):
                for v in range(u):
                    if (not two or colors[u]!=colors[v]) and rng.randrange(3)==0:
                        H[u].add(v);H[v].add(u)
            b=rng.randrange(1,4)
            Ts=[random_template(rng,b,rng.randrange(0,4)) for _ in range(2 if two else 1)]
            distance_checks+=gadget_test(rng,H,colors,Ts,b)
    print(f'PASS {windows} forest windows, {exact} exact lower-rank decisions, {distance_checks} individual uniform-template distance identities')


if __name__=='__main__':main()
