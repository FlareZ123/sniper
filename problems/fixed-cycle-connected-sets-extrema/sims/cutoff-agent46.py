#!/usr/bin/env python3
"""Exact finite diagnostics; the accompanying proof is analytic. NetworkX required."""
import itertools
import math
import networkx as nx

def counts(g):
    g=nx.convert_node_labels_to_integers(g,ordering='sorted')
    n=len(g); adj=[sum(1<<j for j in g[i]) for i in range(n)]
    N=0; h=[0]*n
    for s in range(1,1<<n):
        reach=s&-s
        while True:
            q=reach; nr=reach
            while q:
                b=q&-q; q-=b; nr|=adj[b.bit_length()-1]&s
            if nr==reach:break
            reach=nr
        if reach==s:
            N+=1
            for i in range(n):h[i]+=(s>>i)&1
    return N,h

def subdiv(g,e):
    h=g.copy(); u,v=e; w=len(h)
    h.remove_edge(u,v); h.add_edges_from(((u,w),(w,v)))
    return h

def kernel_cutoff(d,s,b):
    M,R=4*d,3*d-1; C=max(0,M*s+b); A=R*(2*s+1)
    H=(A+math.isqrt(A*A+8*R*C))//2+1
    assert H*H-A*H>2*R*C and (H-1)**2-A*(H-1)<=2*R*C
    return M+max(C+s+2,H)

def template_bound(a):
    Q=((a+2)**2//4).bit_length()-1
    return min(a+4,(3*a+26)//5,1+(3*Q+math.isqrt(Q*Q+8*Q*a))//2)

def slope_onset(s,b):
    S=s+(max(b,0)+s+3)//(s+4); L=(1+math.isqrt(1+16*S))//2
    return max(6*S+L+2,max((a*template_bound(a)+b)//(a-s)+1
                         for a in range(s+1,2*S+1)))

def side_diagnostic():
    profiles={(1,0,0,0)}; checked=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<3 or not nx.is_connected(g) or g.number_of_edges()==n-1:continue
        leaves=sum(g.degree(v)==1 for v in g)
        if leaves>1:continue
        if any(nx.number_connected_components(g.subgraph(set(g)-{v}))>2 for v in g):continue
        blocks=[set(B) for B in nx.biconnected_components(g) if len(B)>=3]
        cv=set().union(*blocks)
        if any(g.degree(v)!=1 for v in set(g)-cv):continue
        q=len(blocks)
        bsum=sum(min(counts(g.subgraph(B))[1])-len(B) for B in blocks)
        _,h=counts(g); cuts=set(nx.articulation_points(g))
        for r in cv-cuts:
            e=h[r]-n
            assert e>=2**q-1 and e>=bsum
            assert 3*e>=5*n-12-2*leaves and n<=e+2
            profiles.add((n,e,q,leaves)); checked+=1
    pairs=0
    for (m,e,q,l),(m2,e2,q2,l2) in itertools.combinations_with_replacement(sorted(profiles),2):
        if l+l2>1 or q+q2==0:continue
        assert m+m2<=template_bound(e+e2);pairs+=1
    print('PASS compressed rooted sides',checked,'distinct profiles',len(profiles),'profile pairs',pairs)

def main():
    reloc=cyclic=roots=pure=mixed=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<3 or not nx.is_connected(g) or g.number_of_edges()==n-1:continue
        N,h=counts(g)
        for v in nx.articulation_points(g):
            comps=list(nx.connected_components(g.subgraph(set(g)-{v})))
            if len(comps)<3:continue
            def rooted_count(c):
                vs=sorted(c|{v});return counts(g.subgraph(vs))[1][vs.index(v)]
            B=min(comps,key=rooted_count)
            for C in comps:
                if C==B:continue
                for w in set(g[v])&B:
                    q=g.copy()
                    for u in set(g[v])&C:
                        q.remove_edge(v,u);q.add_edge(w,u)
                    M,_=counts(q);assert M<N;reloc+=1
        bridges=list(nx.bridges(g)); bs=set(map(frozenset,bridges))
        for e in g.edges:
            if frozenset(e) in bs:continue
            q=subdiv(g,e);N1,h1=counts(q);cyclic+=1
            for a,b in zip(h,h1):assert b>=a+2;roots+=1
            N2,_=counts(subdiv(q,(e[0],n)))
            assert N2-2*N1+N>=2;pure+=1
            for f in bridges:
                F,_=counts(subdiv(g,f));QF,_=counts(subdiv(q,f))
                assert QF-N1-F+N>=2;mixed+=1
    print('PASS cut relocations',reloc,'nonbridge subdivisions',cyclic,
          'root inequalities',roots,'pure second differences',pure,
          'bridge/cycle mixed differences',mixed)
    side_diagnostic()
    for d,s,b in [(2,2,-3),(3,3,-8),(4,4,-7),(5,8,-11),(6,6,-7),
                  (7,4,-11),(8,5,-9),(9,9,-9),(10,7,-7),(11,14,-14),
                  (12,8,-27),(13,9,-21),(14,8,-6),(15,11,-11),(16,13,-14),
                  (17,18,-14),(18,15,5),(19,12,-6),(20,14,-7),(21,17,-71),
                  (22,10,-35),(23,11,-27),(24,15,-3),(25,13,-13),(26,20,-14),
                  (28,17,11),(29,14,-6),(30,20,-87),(32,19,-80),(33,18,-75),
                  (34,18,18),(35,20,29),(37,11,-39),(38,12,-30),(39,16,-2),
                  (40,14,-14),(43,18,14),(44,15,-6),(49,19,22),(53,19,-79),(54,20,-62)]:
        print(d,s,b,slope_onset(s,b),kernel_cutoff(d,s,b))

if __name__=='__main__':main()
