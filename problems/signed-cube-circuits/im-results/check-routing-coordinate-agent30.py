"""Exact rational routing and mixed-block diagnostics; requires networkx."""
from fractions import Fraction as Q
import networkx as nx
import itertools as it
import random
from pathlib import Path
import runpy

helpers=runpy.run_path(str(Path(__file__).with_name("check-block-coordinate-support-agent30.py")))
half_aux=helpers["half_aux"]
base_h=helpers["base_h"]
port_block=helpers["port_block"]
verify_circuit=helpers["verify_circuit"]

def orient_sink(G,b):
    dist=nx.single_source_shortest_path_length(G,b)
    return [(u,v) if (dist[u],u)>(dist[v],v) else (v,u) for u,v in G.edges()]

def orient_tripartite(G):
    parts=[set(x) for x in nx.connected_components(nx.complement(G))]
    assert len(parts)==3 and all(not G.subgraph(S).number_of_edges() for S in parts)
    p={i:k for k,S in enumerate(parts) for i in S}
    return [(u,v) if (p[v]-p[u])%3==1 else (v,u) for u,v in G.edges()]

def routing(G,b,q,w,ori,alpha=None):
    nodes=sorted(G);L=[i for i in nodes if i!=b]
    out={i:[] for i in nodes};inc={i:[] for i in nodes}
    for i,j in ori:out[i].append(j);inc[j].append(i)
    for i in nodes:
        if out[i]:assert nx.is_connected(nx.complement(G.subgraph(out[i])))
    assert (not out[b]) if alpha is None else (alpha>0 and out[b])
    A=[]
    for i in L:
        row=[Q(sum(w[j] for j in out[i]) if j0==i else -w[j0] if j0 in inc[i] else 0) for j0 in L]
        row.append(q[i]+(w[b]*alpha if alpha is not None and b in inc[i] else 0))
        A.append(row)
    for j in range(len(L)):
        k=next(k for k in range(j,len(L)) if A[k][j])
        A[k],A[j]=A[j],A[k];v=A[j][j];A[j]=[z/v for z in A[j]]
        for k in range(len(L)):
            if k!=j and A[k][j]:
                v=A[k][j];A[k]=[x-v*y for x,y in zip(A[k],A[j])]
    t={i:A[j][-1] for j,i in enumerate(L)}
    if alpha is not None:t[b]=Q(alpha)
    assert all(v>0 for v in t.values())
    v={}
    for i,j in ori:v[i,j]=t[i];v[j,i]=-t[i]
    assert all(sum(w[j]*v[i,j] for j in G[i])==q[i] for i in G)
    return v

def hybrid_circuit(F,w):
    blocks=[set(B) for B in nx.biconnected_components(F) if len(B)>=2]
    assert len(blocks)>=2
    arts=set(nx.articulation_points(F))
    def kind(B):
        G=F.subgraph(B)
        if G.number_of_edges()==len(B)*(len(B)-1)//2:return "clique"
        if not any(nx.triangles(G).values()):return "tf"
        parts=[set(x) for x in nx.connected_components(nx.complement(G))]
        if len(parts)==3 and all(not G.subgraph(S).number_of_edges() for S in parts):return "trip"
        raise ValueError("unhandled block")
    B0=next(B for B in blocks if len(B&arts)==1 and kind(B)!="trip")
    r=next(iter(B0&arts));b=min(B0-{r})
    Qs={};roots={}
    for B in blocks:
        K=F.copy();K.remove_edges_from(F.subgraph(B).edges())
        d={i:set(nx.node_connected_component(K,i)) for i in B}
        assert sum(len(v) for v in d.values())==len(F)
        u=next(i for i in B if b in d[i])
        roots[frozenset(B)]=u
        q={i:Q(sum(w[j] for j in d[i]),w[i]) for i in B if i!=u}
        q[u]=-sum(w[i]*q[i] for i in q)/w[u]
        Qs[frozenset(B)]=q
    def child(B,u,q,alpha):
        G=F.subgraph(B);k=kind(B)
        if k=="clique":return port_block(B,u,q,w,alpha)
        if k=="tf":return routing(G,u,q,w,orient_sink(G,u))
        return routing(G,u,q,w,orient_tripartite(G),alpha)
    q0=Qs[frozenset(B0)];done={}
    if kind(B0)=="tf":
        done[frozenset(B0)]=routing(F.subgraph(B0),b,q0,w,orient_sink(F.subgraph(B0),b))
    elif len(B0)<=3:
        h0=base_h(B0,q0,w);assert all(h0.values());done[frozenset(B0)]=h0
    else:
        h0=base_h(B0,q0,w)
        j=min(B0-{b,r});groups=[[r,j]]+[[i] for i in sorted(B0-{b,r,j})]
        k=len(groups);p=k//2
        D,c=half_aux(groups,list(range(p)),list(range(p,2*p)),w,B0)
        W=sum(w[i] for i in B0);alpha=h0[r,j]
        assert alpha>0 and c[r,j]==0 and D[r]>0
        B1=next(B for B in blocks if B!=B0 and r in B)
        q1=Qs[frozenset(B1)];assert roots[frozenset(B1)]==r
        v1=child(B1,r,q1,alpha);neg=min(v1[r,k] for k in F.subgraph(B1)[r])
        assert neg<0
        t=(q0[r]-q0[b]-W*neg)/D[r]
        v0={e:h0[e]+t*c[e] for e in h0}
        assert v0[r,b]==neg and all(v0.values())
        done[frozenset(B0)]=v0;done[frozenset(B1)]=v1
    while len(done)<len(blocks):
        progressed=False
        for B in blocks:
            key=frozenset(B)
            if key in done:continue
            u=roots[key]
            parents=[(C,v) for C,v in done.items() if u in C and roots[C]!=u]
            if not parents:continue
            C,v=parents[0];pos=max(v[u,k] for k in F.subgraph(C)[u])
            assert pos>0
            done[key]=child(B,u,Qs[key],pos);progressed=True
        assert progressed
    v={e:x for B,V in done.items() for e,x in V.items() if e[0]<e[1]}
    assert all(sum(w[j]*(v[i,j] if i<j else -v[j,i]) for j in F[i])==1 for i in F if i!=b)
    verify_circuit(F,w,v)
    return b,v

def main():
    cnt=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G) or any(nx.triangles(G).values()):continue
        for b in G:
            w=[i+1 for i in G];q={i:Q(1) for i in G};q[b]=-Q(sum(w[i] for i in G if i!=b),w[b])
            v=routing(G,b,q,w,orient_sink(G,b))
            verify_circuit(G,w,{e:x for e,x in v.items() if e[0]<e[1]})
            cnt+=1
    print("rooted triangle-free atlas cases:",cnt)
    rng=random.Random(30125);cnt=0
    for _ in range(100):
        G=nx.complete_graph(rng.randint(2,7)) if rng.randrange(2) else nx.cycle_graph(rng.randint(4,7))
        anchor=rng.randrange(len(G));allowed=[anchor]
        for k in range(rng.randint(1,5)):
            r=rng.choice(allowed);kind=rng.randrange(4)
            if kind==0:H=nx.complete_graph(rng.randint(2,6))
            elif kind==1:H=nx.cycle_graph(rng.randint(4,7))
            elif kind==2:H=nx.complete_bipartite_graph(rng.randint(2,4),rng.randint(2,4))
            else:H=nx.complete_multipartite_graph(rng.randint(1,3),rng.randint(1,3),rng.randint(1,3))
            mapping={0:r}
            for v in range(1,len(H)):mapping[v]=len(G)+v-1
            G.add_edges_from((mapping[u],mapping[v]) for u,v in H.edges())
            allowed.extend(mapping[v] for v in range(1,len(H)))
        w=[rng.randint(1,1000) for _ in G]
        hybrid_circuit(G,w);cnt+=1
    print("random mixed block trees:",cnt)

if __name__=="__main__":main()
