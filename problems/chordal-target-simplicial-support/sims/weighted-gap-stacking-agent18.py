"""Exact diagnostic: gap-dominance weighted cover stacking, seed 180222."""
from random import Random
from collections import Counter

def distances(n,costs):
    p=[[1 if i==j else None for j in range(n)] for i in range(n)]
    for (i,j),c in costs.items():p[i][j]=min(p[i][j],c) if p[i][j] is not None else c
    for k in range(n):
        for i in range(n):
            if p[i][k] is None:continue
            for j in range(n):
                if p[k][j] is None:continue
                v=p[i][k]*p[k][j]
                if p[i][j] is None or v<p[i][j]:p[i][j]=v
    assert all(v is not None for row in p for v in row)
    return p

def minimal_demands(n,costs,p,A):
    D=[1]*n
    for (u,v),c in costs.items():
        for a in A:
            if p[a][u]*c!=p[a][v]:continue
            for b in A:
                x=p[b][u]-p[a][u]
                if x>0:D[u]=max(D[u],((c-1)*p[a][u]+x-1)//x)
    return D

def reachable(start,out):
    seen={start};todo=[start]
    while todo:
        u=todo.pop()
        for v in out.get(u,()):
            if v not in seen:seen.add(v);todo.append(v)
    return seen

def path(a,b,out):
    if a==b:return [a]
    for u in sorted(out.get(a,())):
        if b in reachable(u,out):return [a]+path(u,b,out)
    raise AssertionError('missing path')

def private_union(R,z,out):
    if R=={z}:return {z},set(),z,[z]
    reach={f:reachable(f,out) for f in R}
    U=[v for v in out if z in out[v] and any(v in reach[f] for f in R)]
    anc={u:{f for f in R if u in reach[f]} for u in U}
    for u in U[:]:
        if set().union(*(anc[v] for v in U if v!=u))==R:U.remove(u)
    p=min(U);Rp=R-set().union(*(anc[u] for u in U if u!=p))
    assert Rp and Rp<=anc[p]
    V,E,g,P=private_union(Rp,p,out);E.add((p,z));V.add(z);P=P+[z]
    for f in sorted(R-Rp):
        u=min(u for u in U if f in anc[u]);Q=path(f,u,out)+[z]
        V.update(Q);E.update(zip(Q,Q[1:]))
    assert reachable(g,out)&V==set(P)
    return V,E,g,P

def solve(n,costs,p,D,A,C):
    C=C[:];actual=C[:];W=[sum(p[a][v]*D[v] for v in range(n)) for a in range(n)]
    count=0;deleted=0;deliveries=0;partial=0
    while True:
        F={v for v in range(n) if C[v]>D[v]};E=[max(D[v]-C[v],0) for v in range(n)]
        if not any(E):
            assert all(actual[v]>=D[v] for v in range(n))
            return count,deleted,deliveries,partial
        assert F and F<=A
        P=[min(p[f][v] for f in F) for v in range(n)]
        value=sum(C[v]*P[v] for v in range(n));assert value>=max(W[f] for f in F)
        z=min((v for v in range(n) if E[v]),key=lambda v:(P[v],v))
        R={f for f in F if p[f][z]==P[z]}
        out={v:[] for v in range(n)}
        for (u,v),c in costs.items():
            if P[u]*c==P[v] and P[v]*p[v][z]==P[z]:out[u].append(v)
        V,arcs,g,pathg=private_union(R,z,out)
        assert all(p[f][v]>P[v] for f in F-R for v in V)
        assert all(p[g][v]>P[v] for v in V-set(pathg))
        par={u:v for u,v in zip(pathg,pathg[1:])}
        for u in V-{z}:
            if u not in par:par[u]=min(v for x,v in arcs if x==u)
        order=sorted(V,key=lambda v:(P[v],v));children={v:[] for v in V}
        for u,v in par.items():children[v].append(u)
        S={v:(C[v]-D[v] if v in R else 0) for v in V};avail=S.copy();cap={}
        for u in order[:-1]:
            v=par[u];c=costs[u,v];cap[u]=avail[u]//c;avail[v]+=cap[u]
        K=avail[z];count+=1
        if K:
            deliveries+=1;h=min(E[z],K);partial+=(h<E[z]);need={v:0 for v in V}
            def request(v,k):
                if v!=z:need[v]=k;k*=costs[v,par[v]]
                k=max(k-S[v],0)
                for u in sorted(children[v]):
                    take=min(k,cap[u]);request(u,take);k-=take
                assert k==0
            request(z,h)
            for u in order[:-1]:
                v=par[u];c=costs[u,v];k=need[u]
                assert C[u]>=c*k and actual[u]>=c*k
                C[u]-=c*k;C[v]+=k;actual[u]-=c*k;actual[v]+=k
            assert sum(C[v]*P[v] for v in range(n))==value
            assert all(C[v]<=D[v] or v in F for v in range(n))
        else:
            B=sum((costs[v,par[v]]-1)*P[v] for v in V-{z})
            assert sum(S.values())<=B
            assert R!=F,('all-root impossible',C,D,A,costs)
            deleted+=len(R)
            for f in R:C[f]=D[f]
            newP=[min(p[f][v] for f in F-R) for v in range(n)]
            assert sum(C[v]*newP[v] for v in range(n))>=value
        assert all(actual[v]>=C[v] for v in range(n));assert count<=3*n

def main():
    rng=Random(180222);cnt=Counter()
    for j in range(3000):
        n=rng.randrange(2,9);costs={};perm=list(range(n));rng.shuffle(perm)
        for i in range(n):costs[perm[i],perm[(i+1)%n]]=rng.randrange(2,9)
        for u in range(n):
            for v in range(n):
                if u!=v and rng.random()<.30:costs[u,v]=rng.randrange(2,12)
        if j%3==0:
            for (u,v),c in list(costs.items()):costs[v,u]=c
        p=distances(n,costs);A={u for u in range(n) if rng.random()<.7} or {0}
        D0=minimal_demands(n,costs,p,A)
        for k in range(10):
            D=[d+rng.randrange(0,5) for d in D0];W=[sum(p[a][v]*D[v] for v in range(n)) for a in range(n)]
            N=max(W[a] for a in A);N+=rng.randrange(0,10)
            A0=sorted(A);cuts=[0]+sorted(rng.randrange(N+1) for _ in A0[1:])+[N]
            C=[0]*n
            for a,x,y in zip(A0,cuts,cuts[1:]):C[a]=y-x
            it,de,dl,pa=solve(n,costs,p,D,A,C)
            cnt.update(cases=1,iterations=it,deleted_roots=de,deliveries=dl,partial_deliveries=pa)
    print(dict(cnt),'PASS')
if __name__=='__main__':main()
