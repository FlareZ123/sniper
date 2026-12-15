"""Constructive claw-free double-Roman to total-domination transfer.
Tests exact graph atlas minima and nonoptimal random planted 0/2/3 labels.
Requires networkx; roman_total123.py supplies independent exact minima.
"""
import itertools as it
import random
import networkx as nx
from roman_total123 import roman_minimum, total_number

def clawfree(G):
    return all(any(G.has_edge(x,y) for x,y in it.combinations(t,2))
               for a in G for t in it.combinations(G[a],3))

def valid(G, f):
    return all(f[v] in (2,3) or (f[v]==0 and
        (any(f[u]==3 for u in G[v]) or sum(f[u]==2 for u in G[v])>=2)) for v in G)

def total_edges(R):
    """Use underlying simple graph; select distinct physical edge keys."""
    H=nx.Graph(R)
    W=set(R)
    S=set()
    packed=set()
    def key(u,v): return next(iter(R[u][v]))
    while True:
        t=next(((v,u,w) for v in W for u,w in it.combinations(set(H[v])&W,2)), None)
        if t is None: break
        v,u,w=t
        S.update([key(v,u),key(v,w)])
        W.difference_update(t); packed.update(t)
    for u,v in H.subgraph(W).edges():
        assert H.degree(u)>1 or H.degree(v)>1
        x,y=next((x,y) for x in (u,v) for y in H[x] if y in packed)
        S.add(key(x,y))
    assert 3*len(S)<=2*len(R)
    for u,v,k in R.edges(keys=True):
        assert any(j!=k and j in S for x in (u,v) for y in R[x] for j in R[x][y])
    return S

def transfer(G,f):
    assert valid(G,f)
    A={v for v in G if f[v]==2}; B={v for v in G if f[v]==3}
    good={v for v in A if set(G[v])&(A|B)}
    S=B|good|{next(iter(G[v])) for v in B}
    U=A-good
    P={z:tuple(set(G[z])&U) for z in G if f[z]==0 and not set(G[z])&(B|good)}
    assert all(len(e)==2 for e in P.values())
    assert not G.subgraph(U).number_of_edges()
    initial=len(S); initialU=len(U)
    stats=[0,0,0,0]
    while U:
        H=nx.Graph(); H.add_nodes_from(U); H.add_edges_from(P.values())
        a=min(U,key=H.degree)
        N=set(H[a]); d=len(N)
        if d>=3: break
        stats[d]+=1
        T={a}|N
        if d==0: S.add(next(iter(G[a])))
        else:
            S.update(N)
            for b in N:
                S.add(next(z for z,e in P.items() if set(e)=={a,b}))
        U-=T
        P={z:e for z,e in P.items() if not (set(e)&T)}
    if U:
        stats[3]=len(U)
        R=nx.MultiGraph(); sectors={}
        for a in U:
            R.add_edge((a,0),(a,1),key=a)
            local={z for z,e in P.items() if a in e}
            D=nx.complement(G.subgraph(local))
            c=nx.bipartite.color(D)
            for z,i in c.items(): sectors[a,z]=(a,i)
        for z,(a,b) in P.items(): R.add_edge(sectors[a,z],sectors[b,z],key=z)
        for C in nx.connected_components(R): assert len(C)>=3
        S.update(total_edges(R))
    assert all(set(G[v])&S for v in G), (G.edges(),f,S)
    assert 3*(len(S)-initial)<=4*initialU
    assert 3*len(S)<=2*sum(f.values())
    return S,stats

def planted_line(rng,n,p,parallel):
    # root matching, plus random edges between distinct matching blocks
    R=nx.MultiGraph(); root=[(i,j) for i in range(n) for j in range(2)]
    A=list(range(n)); B=[]
    for i in A: R.add_edge((i,0),(i,1),key=i)
    for u,v in it.combinations(root,2):
        if u[0]!=v[0] and rng.random()<p:
            for _ in range(rng.randint(1,parallel)):
                k=n+len(B); B.append(k); R.add_edge(u,v,key=k)
    G=nx.Graph(); G.add_nodes_from(A+B)
    for u in R:
        ids={k for v in R[u] for k in R[u][v]}
        G.add_edges_from(it.combinations(ids,2))
    if min(dict(G.degree()).values())==0: return None
    f={v:2 if v<n else 0 for v in G}
    return G,f

def main():
    atlas=0; planted=0; min3=0; all_label=0; steps=[0,0,0,0]
    for G in nx.graph_atlas_g():
        if not G or min(dict(G.degree()).values())==0 or not clawfree(G): continue
        dr,f=roman_minimum(G); gt=total_number(G)
        S,stats=transfer(G,f); assert gt<=len(S)
        atlas+=1; steps=[a+b for a,b in zip(steps,stats)]
        if len(G)<=6:
            for fs in it.product((0,2,3),repeat=len(G)):
                f=dict(zip(G,fs))
                if valid(G,f):
                    transfer(G,f); all_label+=1
    rng=random.Random(123)
    for n in range(3,13):
        for _ in range(50):
            instance=planted_line(rng,n,rng.uniform(.25,.65),3)
            if instance is None:continue
            G,f=instance; S,stats=transfer(G,f)
            planted+=1; min3+=bool(stats[3]); steps=[a+b for a,b in zip(steps,stats)]
    # Non-quasi-line neighborhood with two types, forcing low-degree peel.
    G=nx.Graph(); G.add_nodes_from(range(8)); G.add_edges_from((0,z) for z in range(3,8))
    G.add_edges_from((1,z) for z in (3,4,6)); G.add_edges_from((2,z) for z in (5,7))
    G.add_edges_from((i+3,j+3) for i,j in it.combinations(range(5),2) if (j-i)%5 not in (1,4))
    assert clawfree(G) and not nx.is_bipartite(nx.complement(G.subgraph(G[0])))
    transfer(G,{v:2 if v<3 else 0 for v in G})
    print('PASS atlas',atlas,'all valid labels',all_label,'planted',planted,'min-degree-three',min3,'peel/core totals',steps,'exception C5')
if __name__=='__main__':main()
