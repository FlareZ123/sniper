#!/usr/bin/env python3
"""Constructions for sharper fixed-branchwidth thresholds of deficient tangles."""
from itertools import combinations
from psd_deficient_fixed_size_agent12 import closure


def construction(theta, k, mode):
    r, q = theta-1, (theta+1)//2
    m = k-theta+2
    Q, D, I = list(range(q)), list(range(q,q+r)), list(range(q+r,q+r+m))
    n = q+r+m
    adj = [set() for _ in range(n)]
    H = [set() for _ in range(q+r)]
    def edge(u,v):
        adj[u].add(v); adj[v].add(u)
        if u<q+r and v<q+r:
            H[u].add(v); H[v].add(u)
    def clique(V):
        for u,v in combinations(V,2): edge(u,v)
    clique(Q); clique(I)
    support={}
    if mode=='path':
        w,d = D[:2]; path=D[2:q+1]; other=D[q+1:]; P=[w,d]+path
        for z in [w,d]+other: support[z]=Q
        for i,z in enumerate(path): support[z]=Q[i:i+2]
        clique(D[2:])
        for a in [w,d]:
            for b in other: edge(a,b)
        contracts={I[0]:w,I[1]:d}
    elif mode=='cycle':
        assert q>=4 and m>=q-1
        P=D[:q]; other=D[q:]; w=P[0]
        for i,z in enumerate(P): support[z]=[Q[i],Q[(i+1)%q]]
        for z in other: support[z]=Q
        clique(other)
        for a in P:
            for b in other: edge(a,b)
        contracts={I[i]:P[i] for i in range(q-1)}
    elif mode=='blocks':
        L=q//3; assert L>=2
        blocks=[Q[3*j:3*j+3] for j in range(L-1)]+[Q[3*(L-1):]]
        w,d=D[:2]; P=[w,d]; pos=2
        for B in blocks:
            for a,b in zip(B,B[1:]):
                z=D[pos]; pos+=1; P.append(z); support[z]=[a,b]
        relays=D[pos:pos+L]; other=D[pos+L:]
        assert len(relays)==L
        for j,z in enumerate(relays): support[z]=blocks[j]+[blocks[(j+1)%L][0]]
        for z in [w,d]+other: support[z]=Q
        clique(D[2:])
        for a in [w,d]:
            for b in other: edge(a,b)
        contracts={I[0]:w,I[1]:d}
    else: raise ValueError(mode)
    for z,T in support.items():
        for x in T: edge(z,x)
    for a in I:
        for b in P: edge(a,b)
    # Verify the exact contraction rather than assume it.
    for a,b in combinations(P,2): H[a].add(b); H[b].add(a)
    f={v:v for v in Q+D}
    f.update(contracts)
    for v in I: f.setdefault(v,w)
    for u in range(q+r):
        V={v for v in f if f[v]==u}
        reach={u}; todo=[u]
        while todo:
            v=todo.pop()
            for z in (adj[v]&V)-reach:
                reach.add(z); todo.append(z)
        assert reach==V
    quotient=[set() for _ in H]
    for u,nb in enumerate(adj):
        for v in nb:
            if f[u]!=f[v]: quotient[f[u]].add(f[v])
    assert quotient==H
    S=set(D+I)-{w}; F=set(D+I)
    return adj,H,S,F,Q,D,P,support


def check(max_theta=24,max_k_extra=20,connect_to=12):
    count=priv=adds=cuts=hall=0
    for theta in range(4,max_theta+1):
        q=(theta+1)//2; r=theta-1
        for k in range(theta,theta+max_k_extra+1):
            for mode in ('path','cycle','blocks'):
                if mode=='cycle' and (q<4 or k-theta+2<q-1): continue
                if mode=='blocks' and q<6: continue
                adj,H,S,F,Q,D,P,support=construction(theta,k,mode)
                assert len(S)==k and len(adj)==k+q+1
                assert closure(adj,S)==F
                for s in S:
                    assert s not in closure(adj,S-{s}),(theta,k,mode,s)
                    priv+=1
                for x in set(range(len(adj)))-S:
                    Sx=S|{x}
                    assert any(s in closure(adj,Sx-{s}) for s in Sx),(theta,k,mode,x)
                    adds+=1
                count+=1
                if k==theta or (mode=='cycle' and k-theta+2==q-1):
                    for h in range(1,len(Q)):
                        for X in combinations(Q,h):
                            assert sum(set(T)<=set(X) for T in support.values())<=h-1
                            hall+=1
                    if theta<=connect_to:
                        for X in combinations(range(len(H)),q):
                            X=set(X); seen={next(iter(X))}; todo=list(seen)
                            while todo:
                                v=todo.pop()
                                for u in H[v]&X-seen: seen.add(u);todo.append(u)
                            assert seen==X,(theta,k,mode,X)
                            cuts+=1
    return count,priv,adds,cuts,hall


if __name__=='__main__': print('construction/privacy/addition/connectivity/Hall:',*check())
