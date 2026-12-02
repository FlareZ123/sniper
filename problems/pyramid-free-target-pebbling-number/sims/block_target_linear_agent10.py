#!/usr/bin/env python3
"""Linear-arithmetic demand-hull formula for block-graph target pebbling."""
from collections import deque
import random
from block_target_number_agent10 import incidence, signed_offset, pebbling_number, graph_adj


def linear_number(D, blocks, q=2):
    n=len(D); adj=incidence(n,blocks); N=len(adj)
    if not any(D):return 0,None,None
    assert q>=2
    powers=[1]
    for _ in range(n):powers.append(powers[-1]*q)
    # Minimal incidence subtree containing the positive targets.
    core=[True]*N; deg=list(map(len,adj))
    queue=deque(u for u in range(N) if deg[u]<=1 and (u>=n or not D[u]))
    while queue:
        u=queue.popleft()
        if not core[u] or deg[u]>1:continue
        core[u]=False
        for v in adj[u]:
            if core[v]:
                deg[v]-=1
                if deg[v]<=1 and (v>=n or not D[v]):queue.append(v)
    # Rooted single-target branch profile: F(K)=A+q**h*K.
    prof={}; kids={}
    def profile(v,p):
        if (v,p) in prof:return prof[v,p]
        ch=[(w,B) for B in adj[v] if B!=p for w in adj[B] if w!=v]
        assert not core[v] and all(not core[w] for w,B in ch)
        kids[v,p]=ch
        A=h=0
        for w,B in ch:
            a,j=profile(w,B); A+=a+powers[j]*(q-1); h=max(h,j+1)
        prof[v,p]=A,h
        return A,h
    baseline=0; L=[0]*N; choice=[None]*N; boundary=[]
    for u in range(N):
        if not core[u]:continue
        if u<n:L[u]=1
        for v in adj[u]:
            if core[v]:continue
            if u<n:
                ch=[(w,v) for w in adj[v] if w!=u]
                A=h=0
                for w,B in ch:
                    a,j=profile(w,B); A+=a+powers[j]*(q-1);h=max(h,j+1)
                slope=powers[h]
                boundary.append((u,v,'block',ch,A,h))
            else:
                a,j=profile(v,u); A=a+powers[j]*(q-1);h=j+1;slope=powers[h]
                boundary.append((u,v,'vertex',None,A,h))
            baseline+=A
            if slope>L[u]:L[u]=slope;choice[u]=v
    # Reroot the gain-weighted net supply on the demand core.
    r=next(u for u in range(N) if core[u]);par={r:-1};order=[r]
    for u in order:
        for v in adj[u]:
            if core[v] and v!=par[u]:par[v]=u;order.append(v)
    b={u:D[u]-1 if u<n else deg[u]-1 for u in order}
    msg={};a={}
    def g(u):return q if u>=n else 1
    for u in reversed(order):
        total=b[u]+sum(g(v)*msg[v,u] for v in adj[u] if core[v] and v!=par[u])
        assert total>=0
        if par[u]!=-1:msg[u,par[u]]=total
    for u in order:
        a[u]=b[u]+sum(g(v)*msg[v,u] for v in adj[u] if core[v])
        assert a[u]>=0
        for v in adj[u]:
            if core[v] and v!=par[u]:
                msg[u,v]=a[u]-g(v)*msg[v,u]
                assert msg[u,v]>=0
    s=max(order,key=lambda u:L[u]*a[u]);best=baseline+L[s]*a[s]
    # Build extremal witness from independent rooted profiles.
    C=[0]*n
    def fill(v,p,K):
        ch=kids[v,p]
        if not ch:
            C[v]=K;return v
        w0,B0=max(ch,key=lambda z:prof[z][1])
        far=None
        for w,B in ch:
            wleaf=fill(w,B,q*(K if w==w0 else 0)+q-1)
            if w==w0:far=wleaf
        return far
    superstack=None
    if choice[s] is None:
        assert s<n or a[s]==0
        if s<n:C[s]=a[s];superstack=s
    for u,v,kind,ch,A,h in boundary:
        z=a[s] if u==s and choice[s]==v else 0
        if kind=='vertex':
            w=fill(v,u,q*(z+1)-1)
        else:
            w0,B0=max(ch,key=lambda z:prof[z][1]);w=None
            for child,B in ch:
                wleaf=fill(child,B,q*(z if child==w0 else 0)+q-1)
                if child==w0:w=wleaf
        if u==s and choice[s]==v:superstack=w
    assert sum(C)==best and all(c>=0 for c in C)
    assert all(signed_offset(C,D,adj,u,q)==-1 for u in range(n))
    # For nontrivial graphs the returned seed is simplicial and a superstack.
    assert superstack is not None
    ga=graph_adj(n,blocks);dist={superstack:0};queue=[superstack]
    for v in queue:
        for w in ga[v]:
            if w not in dist:dist[w]=dist[v]+1;queue.append(w)
    assert C[superstack]+1==sum(D[w]*powers[dist[w]] for w in range(n))
    assert all(not C[v] or len(adj[v])<=1 for v in range(n))
    return best+1,C,superstack


def consolidate(D,blocks,q=2):
    n=len(D);adj=incidence(n,blocks);N=len(adj)
    p,C,w=linear_number(D,blocks,q)
    assert C is not None
    # Root incidence tree at the superstack. Distances between original vertices
    # are half the incidence distances.
    parent={w:-1};dist={w:0};order=[w]
    for u in order:
        for v in adj[u]:
            if v!=parent[u]:parent[v]=u;dist[v]=dist[u]+1;order.append(v)
    targets=[v for v in range(n) if D[v]]
    r=max(targets,key=lambda v:dist[v]);d=dist[r]//2
    H={w};P={w}
    for v in targets:
        while v not in H:H.add(v);v=parent[v]
    v=r
    while v not in P:P.add(v);v=parent[v]
    C2=list(C)
    for v in range(n):
        if v in H and v!=w:
            assert not C[v]
            C2[v]=q-1 if v not in P else 0
    C2[w]=sum(D)*q**d-1
    D2=[0]*n;D2[r]=sum(D)
    assert signed_offset(C2,D2,adj,r,q)<0,(D,blocks,q,C,w,r,C2)
    assert sum(C2)-sum(C)>=(q-1)*(len(targets)-1)
    return r,C2


def tests():
    for N,seed,large in [(10000,938107,False),(5000,938108,True)]:
        r=random.Random(seed)
        for z in range(N):
            n=1+r.randrange(26);B=[];used=1
            while used<n:
                k=min(n-used,1+r.randrange(5))
                B.append((r.randrange(used),)+tuple(range(used,used+k)));used+=k
            q=r.choice([2,3,4,10**40+7])
            D=[r.randrange(1,10**100 if large else 7) if r.random()<.5 else 0 for _ in range(n)]
            if not any(D):D[r.randrange(n)]=1
            p,C,s=linear_number(D,B,q)
            old,oldC=pebbling_number(D,B,q)
            assert p==old,(n,B,D,q,p,old,C,oldC)
        print('LINEAR FORMULA VS SINK DP',N,'large=',large,'PASS',flush=True)
    rng=random.Random(231702)
    for i in range(10000):
        n=1+rng.randrange(35);blocks=[];v=1
        while v<n:
            k=min(n-v,1+rng.randrange(5));blocks.append((rng.randrange(v),)+tuple(range(v,v+k)));v+=k
        q=rng.choice([2,3,4,10**40+7]);D=[rng.randrange(1,10**100 if i>=8000 else 10) if rng.random()<.5 else 0 for _ in range(n)]
        if not any(D):D[rng.randrange(n)]=1
        consolidate(D,blocks,q)
    print('10000 constructive strong-target tests PASS',flush=True)

if __name__=='__main__':tests()
