"""Exact diagnostics for hereditary simplicial support. NetworkX >=3.0."""
import itertools as it
import random
from fractions import Fraction
import networkx as nx

def simplicials(G):
    return {v for v in G if all(G.has_edge(a,b) for a,b in it.combinations(G[v],2))}

def check_metric():
    gem=nx.path_graph(4);gem.add_edges_from((4,i) for i in range(4))
    ptolemaic=triples=diam2=bad_vertices=good_vertices=0
    for G in nx.graph_atlas_g():
        if not G or not nx.is_connected(G) or not nx.is_chordal(G):continue
        n=len(G); S=simplicials(G); d=dict(nx.all_pairs_shortest_path_length(G))
        if not nx.algorithms.isomorphism.GraphMatcher(G,gem).subgraph_is_isomorphic():
            ptolemaic+=1
            for v in G:
                for a,b in it.combinations(G[v],2):
                    if G.has_edge(a,b):continue
                    for w in G:
                        assert 2*d[v][w]<=d[a][w]+d[b][w]
                        triples+=1
        if nx.diameter(G)!=2:continue
        diam2+=1
        for x in set(G)-S:
            H=S&set(G[x]); B=set(G)-set(G[x])-{x}
            pair=next(((s,t) for s,t in it.combinations(H,2) if not G.has_edge(s,t)),None)
            if pair:
                s,t=pair
                for q in (Fraction(3,2),Fraction(2),Fraction(3)):
                    assert all(q**d[s][w]+q**d[t][w]>=2*q**d[x][w] for w in G)
                good_vertices+=1
            else:
                for q in (Fraction(3,2),Fraction(2),Fraction(3)):
                    T=10*n; L=10*n*T
                    D={w:L if w in B else T if w in H else 1 for w in G}
                    W=lambda s:sum(D[w]*q**d[s][w] for w in G)
                    assert W(x)>max(W(s) for s in S)
                bad_vertices+=1
    return ptolemaic,triples,diam2,good_vertices,bad_vertices

def h(x,q):return q*x if x>0 else x

def check_surgery(seed=801685, rounds=10000):
    rng=random.Random(seed); surgeries=0
    for _ in range(rounds):
        B=[]
        for j in range(rng.randrange(2,7)):
            k=rng.randrange(2,8); a=[rng.randrange(-15,16) for i in range(k-1)]
            a.insert(0,k-1-sum(a)); q=[rng.randrange(2,15) for i in a]
            B.append([a,q])
        cv=sum(h(a[0],q[0]) for a,q in B)
        D0=max(0,1-cv)+rng.randrange(0,4); C0=D0-1+cv
        if not C0:continue
        D=[[max(0,1-h(b,r))+rng.randrange(4) for b,r in zip(a[1:],q[1:])] for a,q in B]
        old=C0+sum(d-1+h(b,r) for (a,q),dd in zip(B,D) for d,b,r in zip(dd,a[1:],q[1:]))
        j=next((j for j,(a,q) in enumerate(B) if a[0]<=0),None)
        if j is not None:
            a,q=B[j];u=next(i for i in range(1,len(a)) if a[i]>0)
            a[0]-=1;a[u]+=1
        else:
            j=min(range(len(B)),key=lambda j:B[j][0][0]*B[j][1][0]);a,q=B[j]
            A=a[0]; R=C0-q[0]*A
            assert R>=q[0]*A-1
            u=next(i for i in range(1,len(a)) if a[i]>=1-A)
            a[0]=-R; a[u]+=A+R
        assert all(sum(a)==len(a)-1 for a,q in B)
        new_counts=[D0-1+sum(h(a[0],q[0]) for a,q in B)]+[d-1+h(b,r) for (a,q),dd in zip(B,D) for d,b,r in zip(dd,a[1:],q[1:])]
        assert min(new_counts)>=0 and sum(new_counts)>old
        surgeries+=1
    return surgeries

if __name__=='__main__':
    print('metric (ptolemaic, triple-root checks, diameter-two graphs, good/bad vertices):',check_metric())
    print('signed surgery cases:',check_surgery())
