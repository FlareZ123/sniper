"""Exact PSD-closure regression for independent twin inflation."""
from collections import Counter
from math import comb
import networkx as nx
from psd_true_twins_agent13 import families

def inflate(G,u,t):
    H=nx.convert_node_labels_to_integers(G.subgraph([v for v in G if v!=u]),ordering='sorted')
    m=len(H);N=[i for i,v in enumerate(sorted(set(G)-{u})) if G.has_edge(u,v)]
    H.add_nodes_from(range(m,m+t));H.add_edges_from((v,m+i) for v in N for i in range(t))
    return H

def pattern(fam,m,t):
    return {(S&((1<<m)-1),(S>>m).bit_count()) for S in fam}

def expected(fam,m,base,t,maxj):
    out=Counter()
    for A,k in pattern(fam,m,base):
        j=base-k
        if k<=1:knew=k
        else:
            assert j<=maxj
            knew=t-j
        out[A,knew]=comb(t,knew)
    return out

def actual(fam,m,t):return Counter((S&((1<<m)-1),(S>>m).bit_count()) for S in fam)

def main():
    count=0;seeds=0;sharp=[None,None];upperf=Counter();examples={}
    for G in nx.graph_atlas_g():
        if not 2<=len(G)<=5:continue
        for u in G:
            if not G.degree(u):continue
            m=len(G)-1
            fam={t:families(inflate(G,u,t)) for t in (2,3,4,5,6)}
            for k,base,j in [(0,4,2),(1,3,1)]:
                for t in range(base,7):
                    assert actual(fam[t][k],m,t)==expected(fam[base][k],m,base,t,j),(G.edges(),u,k,base,t)
                if sharp[k] is None:
                    try:match=actual(fam[base][k],m,base)==expected(fam[base-1][k],m,base-1,base,j)
                    except AssertionError:match=False
                    if not match:sharp[k]=(list(G.edges()),u,[(t,sorted(pattern(fam[t][k],m,t))) for t in (base-1,base)])
            pi=pattern(fam[4][0],m,4);pf=pattern(fam[3][1],m,3)
            assert any(k==0 for A,k in pi) and any(k==0 for A,k in pf)
            assert any(k>=2 for A,k in pi)==(G.degree(u)>=2)
            N=list(G[u]);nonsimp=any(not G.has_edge(x,y) for i,x in enumerate(N) for y in N[i+1:])
            assert any(k>=2 for A,k in pf)==nonsimp
            key=G.degree(u),any(k>=2 for A,k in pf)
            upperf[key]+=1;examples.setdefault(key,(list(G.edges()),u))
            count+=1;seeds+=sum(1<<len(inflate(G,u,t)) for t in fam)
    print('PASS',count,'rooted graphs',seeds,'seed masks')
    print('sharp cutoffs',sharp)
    print('dense forcing by root degree',upperf,examples)
    extra=0
    for G in nx.graph_atlas_g():
        if not 6<=len(G)<=7:continue
        for u in G:
            if not G.degree(u):continue
            m=len(G)-1;F=families(inflate(G,u,3))[1];N=list(G[u])
            nonsimp=any(not G.has_edge(x,y) for i,x in enumerate(N) for y in N[i+1:])
            assert any((S>>m).bit_count()>=2 for S in F)==nonsimp
            extra+=1
    print('PASS additional nonsimplicial criterion',extra,'rooted graphs')

if __name__=='__main__':main()
