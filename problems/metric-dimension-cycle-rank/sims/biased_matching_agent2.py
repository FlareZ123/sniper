#!/usr/bin/env python3
"""Exact BFS regression for biased matching contraction; no probabilistic distance approximation."""
import argparse
import itertools
import random
import networkx as nx


def instantiate(K, matching, lengths, orientation):
    edges={tuple(sorted(e)) for e in K.edges}
    M={tuple(sorted(e)) for e in matching}
    assert M<=edges
    C={}; clusters=[]
    for u,v in sorted(M):
        assert u not in C and v not in C
        C[u]=C[v]=len(clusters);clusters.append((u,v))
    for u in sorted(K):
        if u not in C:C[u]=len(clusters);clusters.append((u,))
    Q=nx.Graph();Q.add_nodes_from(range(len(clusters)))
    port_edges={}
    for u,v in sorted(edges-M):
        A,B=C[u],C[v]
        if A==B or Q.has_edge(A,B):return None
        L=lengths[u,v];Q.add_edge(A,B,length=L)
        port_edges[A,B]=(u,v,L);port_edges[B,A]=(v,u,L)
    if any(not any((A,B) in port_edges and port_edges[A,B][0]==u for B in Q[A]) for A,c in enumerate(clusters) if len(c)==2 for u in c):return None
    H=nx.Graph();H.add_nodes_from(K);nextv=max(K)+1;P={}
    for e in sorted(edges):
        u,v=e;L=lengths[e];p=[u]+list(range(nextv,nextv+L-1))+[v];nextv+=L-1
        nx.add_path(H,p);P[e]=p
    marks=[];shift=[];bias={}
    for c in clusters:
        if len(c)==1:
            marks.append(c[0]);shift.append(0);bias[c[0]]=0
        else:
            L=lengths[c];a=L//2;k=a+(L%2)*orientation.get(c,0)
            marks.append(P[c][k]);shift.append(a);bias[c[0]]=k-a;bias[c[1]]=L-k-a
    D=dict(nx.all_pairs_shortest_path_length(H));f={x:[D[x][m]-a for m,a in zip(marks,shift)] for x in H}
    sep=all(f[u][B]>bias[u] for A,c in enumerate(clusters) for u in c for B in Q if A!=B)
    local=all(f[w][B]>=L+bias[v] for (A,B),(u,v,L) in port_edges.items() for w in clusters[A])
    # Strict quotient condition plus equal bias on unit edges suffices for both local tests.
    strict=True
    for A,B,data in list(Q.edges(data=True)):
        L=data['length'];Q.remove_edge(A,B)
        alt=nx.shortest_path_length(Q,A,B,weight='length') if nx.has_path(Q,A,B) else float('inf')
        Q.add_edge(A,B,length=L)
        strict &= alt>L
    unit=all(L!=1 or bias[u]==bias[v] for u,v,L in port_edges.values())
    if strict and unit:assert sep and local, ('sufficiency failed',list(K.edges),M,lengths,orientation)
    if not (sep and local):return (False,strict and unit,len(H),sum(lengths[e]%2 for e in M),sum(L==1 for e,L in lengths.items() if e not in M))
    codes={tuple(z-min(f[x]) for z in f[x]) for x in H}
    assert len(codes)==len(H),('code collision',list(K.edges),M,lengths,orientation)
    for A,c in enumerate(clusters):
        P_A=[c[0]] if len(c)==1 else P[c]
        for i,x in enumerate(P_A):
            h=[z-min(f[x]) for z in f[x]]
            assert [B for B in Q if h[B]==0]==[A]
            if len(c)==2:
                L=len(P_A)-1;r=min(i,L-i);eps=bias[c[0]] if i<=L-i else bias[c[1]]
                assert f[x][A]==eps-r
                actual=min(h[B]-ell-bias[v] for B in Q[A] for u,v,ell in [port_edges[A,B]])
                assert actual==2*r-eps
    return (True,strict and unit,len(H),sum(lengths[e]%2 for e in M),sum(L==1 for e,L in lengths.items() if e not in M))


def main(samples, seed):
    rng=random.Random(seed)
    atlas=[g for g in nx.graph_atlas_g() if 3<=len(g)<=7 and nx.is_biconnected(g)]
    # Ensure a substantial supply of short-cycle contractions by using triangle expansions.
    for base in (nx.complete_graph(4),nx.complete_bipartite_graph(3,3),nx.petersen_graph(),nx.circular_ladder_graph(5)):
        g=nx.Graph();ports={}
        for u in base:
            p=list(range(len(g),len(g)+base.degree(u)));g.add_nodes_from(p);g.add_edges_from(itertools.combinations(p,2))
            for v,w in zip(base[u],p):ports[u,v]=w
        m=[tuple(sorted((ports[u,v],ports[v,u]))) for u,v in base.edges]
        g.add_edges_from(m);atlas.append((g,m))
    tried=accepted=strict=broader=odd=unit=vertices=0
    for i in range(samples):
        if i%4==0:g,m=rng.choice([x for x in atlas if isinstance(x,tuple)])
        else:
            g=rng.choice([x for x in atlas if not isinstance(x,tuple)])
            # Greedy partial matching while preserving simple contraction.
            es=list(g.edges);rng.shuffle(es);m=[];used=set()
            for u,v in es:
                if u in used or v in used or rng.random()<0.3:continue
                trial=m+[(u,v)];cc={w:w for w in g}
                for a,b in trial:cc[b]=cc[a]
                q=[tuple(sorted((cc[a],cc[b]))) for a,b in g.edges if tuple(sorted((a,b))) not in {tuple(sorted(e)) for e in trial}]
                if any(a==b for a,b in q) or len(set(q))!=len(q):continue
                m=trial;used.update((u,v))
        M={tuple(sorted(e)) for e in m}
        edges={tuple(sorted(e)) for e in g.edges}
        mode=i%5
        lengths={e:(rng.randrange(1,10) if e in M else (rng.choice((2,3)) if mode==0 else rng.choice((1,2)) if mode==1 else rng.randrange(1,7) if mode==2 else 3 if mode==3 else 1)) for e in edges}
        orient={e:rng.randrange(2) for e in M}
        ret=instantiate(g,m,lengths,orient)
        if ret is None:continue
        tried+=1;ok,s,n,o,u=ret
        if not ok:continue
        accepted+=1;strict+=s;broader+=not s;vertices+=n;odd+=o>0;unit+=u>0
    print(dict(tried=tried,accepted=accepted,sufficient_strict=strict,broader_metric=broader,accepted_with_odd_match=odd,accepted_with_unit_unmatched=unit,vertices=vertices))

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--samples',type=int,default=3000);ap.add_argument('--seed',type=int,default=20261214);a=ap.parse_args();main(a.samples,a.seed)
