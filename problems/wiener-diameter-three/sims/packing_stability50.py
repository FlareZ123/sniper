"""Exact diagnostics of the packing, greedy-edit, and twin-block inequalities.
Requires Python 3 and NetworkX. All counts integer; asymptotic proof is analytic.
"""
from itertools import combinations
from collections import Counter
from math import comb
import random
import networkx as nx


def B(p,a):
    z,r=divmod(a,p)
    return p*comb(z,2)+r*z


def alpha(G):
    return max(map(len,nx.find_cliques(nx.complement(G))),default=0)


def greedy(G,p):
    A=set(G); parts=[]; missing=cross=0
    while A:
        v=min(A,key=lambda v:len(A.intersection(G[v])))
        part={v}|(A & set(G[v])); A-=part
        b=comb(len(part),2)-G.subgraph(part).number_of_edges()
        c=sum(1 for u in part for w in G[u] if w in A)
        assert 2*b<=c
        missing+=b; cross+=c; parts.append(part)
    a=len(G); q=G.number_of_edges()
    assert len(parts)<=p
    assert q==sum(comb(len(z),2) for z in parts)-missing+cross
    gap=q-B(p,a)
    assert gap>=0 and missing<=gap and cross<=2*gap
    assert missing+cross<=3*gap
    # Variance bound (6) multiplied by 4p to remove fractions.
    assert 4*p*sum(len(z)**2 for z in parts)-4*a*a<=8*p*gap+p*p


def packing(G,b,counts):
    n=len(G); m=G.number_of_edges(); Q=nx.power(G,2); q=Q.number_of_edges()
    L={v for v in G if G.degree(v)<b}
    if not L: return
    P=max(nx.find_cliques(nx.complement(Q.subgraph(L))),key=len); p=len(P)
    C=[{v}|set(G[v]) for v in P]; H=set().union(*C); h=len(H)
    assert sum(map(len,C))==h
    assert p*n<=sum(Q.degree(v)+1 for v in H)<=2*q+h
    assert h<=p*b and (n-len(L))*b<=2*m
    A=L-H; a=len(A)
    assert all(len((set(Q[v])|{v})&W)>=1 for v in G for W in C)
    cross=sum(max(len(W),len(V)) for W,V in combinations(C,2))
    lower=p*(n-h)+sum(comb(len(W),2) for W in C)+cross+B(p,a)
    assert q>=lower
    assert (2*q+a)**2>=8*a*a*(n-h)
    if a: greedy(Q.subgraph(A),p)
    counts['packing']+=1


def twin_instance(rng,p):
    G=nx.Graph(); L=[]; H=[]
    for i in range(p):
        l=rng.randrange(1,p+3); h=rng.randrange(1,5)
        W=list(range(len(G),len(G)+l)); G.add_nodes_from(W)
        V=list(range(len(G),len(G)+h)); G.add_nodes_from(V)
        G.add_edges_from((w,v) for w in W for v in V)
        G.add_edges_from((u,v) for u,v in combinations(W,2) if rng.random()<0.3)
        G.add_edges_from((u,v) for u,v in combinations(V,2) if rng.random()<0.3)
        L.append(W); H.append(V)
    for U,V in combinations(H,2):
        G.add_edge(rng.choice(U),rng.choice(V))
        G.add_edges_from((u,v) for u in U for v in V if rng.random()<0.2)
    return G,L,H


def check_twin(G,L,H,counts):
    n=len(G); p=len(L); l=list(map(len,L)); h=list(map(len,H))
    if nx.diameter(G)>3:
        counts['twin_diam_fail']+=1; return
    delta=G.number_of_edges()+nx.power(G,2).number_of_edges()
    low=sum(comb(x,2) for x in l)+sum(comb(x,2) for x in h)+2*sum(x*y for x,y in zip(l,h))+(p-1)*sum(l)+p*(p-1)
    comp=p*(n-1)+sum(comb(x+y,2) for x,y in zip(l,h))
    surplus=sum((y-1)*(x-p) for x,y in zip(l,h))
    assert delta>=low and low-comp==surplus
    if surplus>=0:
        assert delta>=p*(n-1)+B(p,n); counts['twin_exact']+=1
    else: counts['twin_negative_surplus']+=1
    counts['twin_checked']+=1


def main():
    rng=random.Random(20261209); counts=Counter()
    for G in nx.graph_atlas_g():
        if len(G):
            greedy(G,alpha(G)); counts['greedy']+=1
            if nx.is_connected(G) and nx.diameter(G)<=3:
                for b in range(1,len(G)+2): packing(G,b,counts)
    for n in range(8,31):
        for _ in range(20):
            G=nx.gnp_random_graph(n,rng.uniform(0.1,0.9),seed=rng.randrange(10**9))
            greedy(G,alpha(G)); counts['greedy']+=1
            if nx.is_connected(G) and nx.diameter(G)<=3:
                for b in [3,5,8,n+1]: packing(G,b,counts)
    for p in range(2,8):
        for _ in range(100):
            G,L,H=twin_instance(rng,p); check_twin(G,L,H,counts)
            if len(G)<=36 and nx.diameter(G)<=3:
                for b in [3,5,len(G)+1]: packing(G,b,counts)
    print(dict(sorted(counts.items())))

if __name__=='__main__': main()
