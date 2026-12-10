#!/usr/bin/env python3
"""Exact diagnostics of the rooted component inequalities; not a proof by enumeration.
Requires networkx and the repository's exact rational solver.
"""
from fractions import Fraction as Q
from random import Random
import networkx as nx
from nb_cactus_critic import solve


def resistance_matrix(nodes,edges):
    uf=nx.utils.UnionFind(nodes)
    for u,v,r in edges:
        if r==0:uf.union(u,v)
    groups={v:uf[v] for v in nodes};gs=sorted(set(groups.values()));ix={v:i for i,v in enumerate(gs[1:])};n=len(ix)
    A=[[Q(0) for _ in range(n)] for _ in range(n)]
    for u,v,r in edges:
        u,v=groups[u],groups[v]
        if u==v:continue
        c=1/r
        if u in ix:A[ix[u]][ix[u]]+=c
        if v in ix:A[ix[v]][ix[v]]+=c
        if u in ix and v in ix:A[ix[u]][ix[v]]-=c;A[ix[v]][ix[u]]-=c
    M=solve(A,[[Q(i==j) for j in range(n)] for i in range(n)]) if n else []
    def g(u,v):return M[ix[u]][ix[v]] if u in ix and v in ix else Q(0)
    return {(u,v):g(groups[u],groups[u])+g(groups[v],groups[v])-2*g(groups[u],groups[v]) for u in nodes for v in nodes}


def suppress(G,d,edges):
    B={v for v in G if d[v]>=3};seen=set();paths=[]
    ids={frozenset((u,v)):i for i,(u,v,r) in enumerate(edges)}
    for u in sorted(B):
        for v in G[u]:
            i=ids[frozenset((u,v))]
            if i in seen:continue
            P=[i];mid=[];seen.add(i);prev=u
            while v not in B:
                mid.append(v);w=next(x for x in G[v] if x!=prev)
                i=ids[frozenset((v,w))];assert i not in seen;seen.add(i);P.append(i);prev,v=v,w
            paths.append((u,v,P,mid))
    assert len(seen)==len(edges)
    return sorted(B),paths


def check(G,ports,roots):
    d={v:G.degree(v)+ports[v] for v in G};rho={v:Q(1,2)-Q(1,d[v]) for v in G};t=sum(ports.values())
    edges=[(u,v,rho[u]+rho[v]) for u,v in G.edges]
    B,paths=suppress(G,d,edges);b=len(B);h=sum(bool(mid) for u,v,P,mid in paths)
    R=resistance_matrix(list(G),edges);po=[R[u,v]/r if r else Q(1) for u,v,r in edges]
    V=sum(p*(1-p) for p in po);ke=[(u,v,sum(edges[i][2] for i in P)) for u,v,P,mid in paths]
    RK=resistance_matrix(B,ke);pk=[RK[u,v]/r if u!=v else Q(0) for u,v,r in ke];Vk=sum(p*(1-p) for p in pk)
    assert sum(po)==len(G)-1 and sum(pk)==b-1
    D=V-sum(rho.values())+Q(t-2,6)
    assert D>=Q(1,108) and V-Vk<=5*D
    if b>=2:
        w={v:(rho[v]+Q(1,6))/(d[v]-1) for v in B};s={v:Q(0) for v in B};X=Qs=Q3=Q(0)
        for p,(u,v,P,mid) in zip(pk,paths):
            q=1-p;s[u]+=p;s[v]+=p
            X+=sum(po[i]*(1-po[i]) for i in P)-(w[u]+w[v])*q
            Qs+=q*bool(mid);Q3+=q*((d[u]==3)+(d[v]==3))
        Y=sum((Q(1,6)-w[v])*(s[v]-1+ports[v]) for v in B)
        assert D==X+Y and X>=Qs/10+Q3/30
        N=sum(ports[v] for v in B if d[v]==3)
        assert b-N<=108*D
        if any(d[v]==3 for v in B):assert b-N+2<=94*D
    else:assert b+h+t<=30*D
    # The perturbed matrices depend on the target, not on the source.
    Rplus={v:resistance_matrix(list(G),[(a,b,r+(Q(1,d[v]) if v in (a,b) else 0)) for a,b,r in edges]) for v in G}
    for z in roots:
        if z in B:mu={z:Q(1)}
        else:
            u,v=next((u,v) for u,v,P,mid in paths if z in mid)
            mu={u:Q(1)} if u==v else {u:rho[v]/(rho[u]+rho[v]),v:rho[u]/(rho[u]+rho[v])}
        phi={v:sum(w*RK[u,v] for u,w in mu.items()) for v in B}
        Sk=Q(0);good=0
        for u,v,r in ke:
            if u==v:continue
            a=(phi[v]-phi[u]+RK[u,v])/(2*r);ap=(phi[u]-phi[v]+RK[u,v])/(2*r)
            assert min(a,ap)>=0
            Sk+=2*a*ap;good+=max(a,ap)>=Q(143,144)
        assert good<=Q(b,4)
        # Compute original opposite overlap even on zero edges. For a zero
        # edge, cut its zero-tree component at that edge and sum divergence
        # less positive currents across the cut, for each target separately.
        zero=nx.Graph();zero.add_nodes_from(G);zero.add_edges_from((u,v) for u,v,r in edges if not r)
        assert nx.is_forest(zero)
        def incoming(target):
            vol={u:(R[z,target]+R[u,target]-R[z,u])/2 for u in G}
            rem={u:Q(u==z)-Q(u==target) for u in G};a=[]
            for u,v,r in edges:
                cur=(vol[u]-vol[v])/r if r else Q(0);a.append(cur)
                if r:rem[u]-=cur;rem[v]+=cur
            for i,(u,v,r) in enumerate(edges):
                if r:continue
                zero.remove_edge(u,v);a[i]=sum(rem[w] for w in nx.node_connected_component(zero,u));zero.add_edge(u,v)
            return {i:(cur if target==v else -cur) for i,((u,v,r),cur) in enumerate(zip(edges,a)) if target in (u,v)}
        inc={v:incoming(v) for v in G}
        assert all(sum(a.values())==(v!=z) and min(a.values())>=0 for v,a in inc.items())
        S=2*sum(inc[u][i]*inc[v][i] for i,(u,v,r) in enumerate(edges))
        assert Sk<=S+(0 if z in B else Q(1,2))
        Abr=sum(1-sum(x*x for x in inc[v].values()) for v in B if v!=z)
        assert Abr>=Vk+Sk-2
        av={v:1-d[v]*(Rplus[v][z,v]-R[z,v]) for v in G if v!=z}
        E=sum(av.values())-sum(rho.values())+Q(t-2,6)
        Rf=sum(av[v] if v!=z else Q(1,2) for v in G if d[v]==2)
        assert E>=D+S and Rf<=275*E and b+h+t+Rf<=1000000*E
        if t==1 and ports[z]==1:assert E>=(Q(2,3) if len(G)==3 else Q(2,3)+Q(1,1000))
    return len(roots)


def main():
    rng=Random(2412);cases=roots=0
    graphs=[G for G in nx.graph_atlas_g() if 3<=len(G)<=6 and nx.is_connected(G) and not list(nx.bridges(G))]
    graphs += [nx.cycle_graph(n) for n in (7,9,13)]
    for G in graphs:
        nodes=list(G);z=rng.choice(nodes)
        configs=[{v:0 for v in G},{v:int(v==z) for v in G},{v:rng.randrange(2) for v in G},{v:rng.randrange(5) for v in G}]
        for p in configs:
            if max(G.degree(v)+p[v] for v in G)==2:continue
            r=nodes if len(G)<=6 else rng.sample(nodes,4)
            roots+=check(G,p,r);cases+=1
    print(f'{cases} bridgeless component/port configurations, {roots} exact rooted electrical checks PASS')

if __name__=='__main__':main()
