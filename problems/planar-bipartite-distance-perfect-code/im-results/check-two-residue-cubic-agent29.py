#!/usr/bin/env python3
"""Independent exact regression for the two-residue prism construction.
Requires Python 3 and NetworkX. No solver or prior agent code is imported.
"""
import collections
import itertools
import sys
from functools import lru_cache
import networkx as nx

sys.setrecursionlimit(30000)
PORTS = (1, 5, 6)
BLOCKS = {
    'v': ({3,4,7,8,9,10,11}, {1,2}, {5}, {6}),
    'c': ({1,5,6,7,11}, {2,3,4,8,9,10}),
}

def pole(kind, d):
    G = nx.circular_ladder_graph(6)
    G.remove_node(0)
    for u,v in G.edges():
        G[u][v]['res'] = 0 if any(u in b and v in b for b in BLOCKS[kind]) else d+1
    return G

def states(G, d, ports=()):
    """Generic arc-consistency search over all local states and edge congruences."""
    L = 2*d+1
    vs = list(G); ix = {v:i for i,v in enumerate(vs)}
    portset = set(ports)
    domains = []
    for v in vs:
        nbr = list(G[v]) + ([None] if v in portset else [])
        domains.append([(0, None)] + [(r,w) for r in range(1,d+1) for w in nbr])
    def signed(st,w):
        r,s=st
        return r if r and s==w else -r
    adj = [[] for _ in vs]; supp = {}
    for u,v,data in G.edges(data=True):
        i,j=ix[u],ix[v]; a=data['res'];adj[i].append(j);adj[j].append(i)
        for p,q,x,y in [(i,j,u,v),(j,i,v,u)]:
            supp[p,q] = [sum(1<<l for l,t in enumerate(domains[q])
                         if (signed(s,y)+signed(t,x))%L==a)
                         for s in domains[p]]
    def bits(m):
        while m:
            b=m&-m;yield b.bit_length()-1;m^=b
    def ac(D, todo):
        while todo:
            i,j=todo.pop()
            new=sum(1<<k for k in bits(D[i]) if supp[i,j][k]&D[j])
            if not new:return False
            if new!=D[i]:
                D[i]=new
                todo.extend((k,i) for k in adj[i] if k!=j)
        return True
    def rec(D):
        i=min((i for i,m in enumerate(D) if m&(m-1)),
              key=lambda i:D[i].bit_count(), default=None)
        if i is None:
            yield {v:domains[j][D[j].bit_length()-1] for v,j in ix.items()};return
        for k in bits(D[i]):
            E=D.copy();E[i]=1<<k
            if ac(E,[(j,i) for j in adj[i]]):yield from rec(E)
    D=[(1<<len(q))-1 for q in domains]
    if ac(D,list(supp)):yield from rec(D)

def formula_host(source,d):
    col=nx.bipartite.color(source);H=nx.Graph();kind={v:('v' if col[v]==0 else 'c') for v in source}
    assign={}
    for v in source:
        G=pole(kind[v],d)
        H.add_nodes_from((v,x) for x in G)
        H.add_edges_from(((v,x),(v,y),a) for x,y,a in G.edges(data=True))
        assign.update({(v,w):(v,p) for w,p in zip(sorted(source[v]),PORTS)})
    H.add_edges_from((assign[v,w],assign[w,v],{'res':d+1}) for v,w in source.edges())
    assert all(H.degree(v)==3 for v in H)
    assert nx.is_bipartite(H) and nx.check_planarity(H)[0] and nx.node_connectivity(H)==3
    return H,kind

def satisfying(source,kind):
    vs=sorted(v for v in source if kind[v]=='v');cs=[v for v in source if kind[v]=='c']
    return {tuple(int(v in chosen) for v in vs) for chosen in itertools.combinations(vs,len(vs)//3)
            if all(len(set(source[c])&set(chosen))==1 for c in cs)}

def subdivide(G,d,A=2,B=2):
    L=2*d+1;length={0:A*L,d+1:B*L+d+1};H=nx.Graph();H.add_nodes_from(G)
    for j,(u,v,e) in enumerate(G.edges(data=True)):
        path=[u]+[('interior',j,i) for i in range(1,length[e['res']])]+[v]
        nx.add_path(H,path)
    return H,length

def exact_covers(G,d):
    """Literal graph-radius exact-cover DP. Returns counts by cardinality."""
    vs=list(G);ix={v:i for i,v in enumerate(vs)};n=len(vs)
    balls=[sum(1<<ix[w] for w in nx.single_source_shortest_path_length(G,v,cutoff=d)) for v in vs]
    # Graph metric is symmetric; the centers covering vertex i are balls[i].
    def bits(m):
        while m:
            b=m&-m;yield b.bit_length()-1;m^=b
    conflicts=[0]*n
    for i,b in enumerate(balls):
        for j in bits(b):conflicts[i]|=balls[j]
    @lru_cache(None)
    def rec(uncovered,avail):
        if not uncovered:return ((0,1),)
        best=None;bc=n+1
        for i in bits(uncovered):
            cand=balls[i]&avail;k=cand.bit_count()
            if k<bc:
                best,bc=cand,k
                if k<=1:break
        if not best:return ()
        out=collections.Counter()
        for i in bits(best):
            for k,c in rec(uncovered^balls[i],avail&~conflicts[i]):out[k+1]+=c
        return tuple(sorted(out.items()))
    return dict(rec((1<<n)-1,(1<<n)-1))

def main():
    local=0;local_states=0
    for d in range(1,13):
        for kind in ('v','c'):
            G=pole(kind,d);ctr=collections.Counter()
            for s in states(G,d,PORTS):
                p=tuple(r if r and w is None else -r for r,w in [s[v] for v in PORTS])
                ctr[p]+=1
            expect=({(r,r,r):2 if r<d else 1 for r in range(d+1)} if kind=='v' else
                    {p:1 for p in set(itertools.permutations([d,-d,-d]))})
            assert ctr==expect,(d,kind,ctr,expect)
            local+=1;local_states+=sum(ctr.values())
    print('local port profiles',local,'states',local_states,flush=True)
    whole=0;whole_states=0;literal=0;literal_states=0
    for m in (4,6,8,12):
        source=nx.circular_ladder_graph(m)
        for d in (1,2,3,4):
            H,kind=formula_host(source,d);vs=sorted(v for v in source if kind[v]=='v')
            sat=satisfying(source,kind);mult=2**(m if d>=2 else (2*m//3))
            # Skip only the large positive m=12 state enumeration; it adds no
            # new local profiles, and the precise tested scope is reported.
            if m==12 and d>=2:continue
            counts=collections.Counter();sums=set()
            for s in states(H,d):
                counts[tuple(s[v,1][0] for v in vs)]+=1;sums.add(sum(r for r,_ in s.values()))
            assert counts=={a:mult for a in sat},(m,d,counts,sat)
            assert sums==({(12*d-1)*m} if sat else set())
            assert collections.Counter(e['res'] for _,_,e in H.edges(data=True))=={0:19*m,d+1:14*m}
            whole+=1;whole_states+=sum(counts.values())
            print('whole',m,d,'sat',len(sat),'states',sum(counts.values()),flush=True)
            if (m,d) in ((4,1),(6,1),(6,2),(4,2)):
                # Choose minimum allowed lengths of the same parity.
                A=2;B=1 if (2*d+1+d+1)%2==0 else 2
                J,length=subdivide(H,d,A,B)
                assert nx.is_bipartite(J) and nx.is_biconnected(J)
                out=exact_covers(J,d);K=m*(2+19*A+14*B)
                assert out==({K:mult*len(sat)} if sat else {}),(m,d,out,K)
                literal+=1;literal_states+=sum(out.values())
                print('literal',m,d,len(J),out,flush=True)
    print('SUMMARY',local,local_states,whole,whole_states,literal,literal_states,flush=True)

if __name__=='__main__':main()
