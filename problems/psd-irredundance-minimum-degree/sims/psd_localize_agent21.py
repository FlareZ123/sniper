#!/usr/bin/env python3
"""Literal closure diagnostics for singleton detour-component localization.
No external solver. NetworkX only supplies finite graph families.
"""
from collections import Counter, deque
from itertools import combinations
import networkx as nx

def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit

def components(mask, adj):
    while mask:
        c=mask & -mask; q=c
        while q:
            x=q & -q; q^=x
            z=adj[x.bit_length()-1] & mask & ~c
            c|=z; q|=z
        yield c
        mask^=c

def closure(seed, adj):
    full=(1<<len(adj))-1
    while True:
        new=seed
        for c in components(full^seed,adj):
            for i in bits(seed):
                b=adj[i]&c
                if b and not b&(b-1): new|=b
        if seed==new: return seed
        seed=new

def data(adj):
    full=(1<<len(adj))-1
    cl=[closure(s,adj) for s in range(full+1)]
    for s,c in enumerate(cl):
        if s!=c: continue
        for x in bits(full^c):
            cx=cl[s|1<<x]
            for y in bits(cx&~c):
                if not cl[s|1<<y]>>x&1: return None
    p=[0]*(full+1)
    for s in range(1,full+1):
        b=s&-s; p[s]=p[s^b]+int(not cl[s^b]&b)
    r=[s.bit_count()+p[full^s]-p[full] for s in range(full+1)]
    cyc=[s for s in range(full+1) if cl[full^s]==full^s]
    return cl,r,cyc

def from_graph(g):
    g=nx.convert_node_labels_to_integers(g)
    return [sum(1<<j for j in g[i]) for i in g]

def anti(s,adj):
    z=(1<<len(adj))-1
    for i in bits(s): z&=~(adj[i]|1<<i)
    return z

def span(s,r):
    return s|sum(1<<i for i in range(len(r).bit_length()-1) if not s>>i&1 and r[s|1<<i]==r[s])

def basis(s,r):
    b=0
    for i in bits(s):
        if r[b|1<<i]>r[b]: b|=1<<i
    return b

def circuit_of(x,b,r):
    assert not b>>x&1 and r[b|1<<x]==r[b]
    return (1<<x)|sum(1<<i for i in bits(b) if r[(b^1<<i)|1<<x]==r[b])

def shortest_detour(u,v,s,adj):
    pred={u:None}; q=deque([u])
    while q:
        x=q.popleft()
        for y in bits(adj[x]&s):
            if {x,y}=={u,v} or y in pred: continue
            pred[y]=x
            if y==v:
                path=[v]
                while path[-1]!=u: path.append(pred[path[-1]])
                return path[::-1]
            q.append(y)
    return None

def check(g, counts, examples):
    adj=from_graph(g); result=data(adj)
    if result is None:
        counts['nonmatroidal']+=1; return
    counts['positive_bases']+=1
    cl,r,cyc=result; full=(1<<len(adj))-1; d=r[full]
    for u,v in combinations(range(len(adj)),2):
        X=(1<<u)|(1<<v)
        if not adj[u]>>v&1 or (adj[u]|1<<u)==(adj[v]|1<<v):continue
        counts['cross_edges']+=1
        found=False; has_defect0=False; has_neighborhood=False
        for A in cyc:
            if A&X!=X or r[A]-r[A^X]!=1:continue
            path=shortest_detour(u,v,A,adj)
            if not path:continue
            found=True; counts['witnesses']+=1
            T=sum(1<<i for i in path[1:-1]); k=T.bit_count()
            W=A^X
            assert r[T]==k and k<=d-1
            L=next(c for c in components(W,adj) if c&T)
            assert T&L==T
            B=basis(W,r); C=circuit_of(v,B|1<<u,r)
            assert C&X==X
            F=span(L,r); H=anti(F,adj)
            assert not F&X and anti(L,adj)==H
            assert len(list(components(F,adj)))==1
            A1=F|C; W1=A1^X; E=C&~(F|X)
            assert cl[full^A1]==full^A1
            assert shortest_detour(u,v,A1,adj)
            assert r[A1]-r[W1]==1 and E&H==E and r[E]==E.bit_count()
            assert r[A1]==r[F]+E.bit_count()+1
            defect=d-r[F]-r[H]
            assert defect in (0,1)
            counts[f'defect_{defect}']+=1
            has_defect0|=defect==0
            if defect==0: assert anti(H,adj)==F
            else:
                D=anti(H,adj)
                assert D&F==F and r[D] in (r[F],r[F]+1)
                examples.setdefault('defect1',(nx.to_graph6_bytes(g,header=False).decode().strip(),u,v,list(bits(A)),list(bits(F)),r[F],r[H],d))
            K=full^cl[full^F]
            P=F^K
            D=C&~K
            assert D==(P|E|X)
            assert r[K|D]-r[K]==D.bit_count()-1
            assert all(r[K|(D^1<<i)]-r[K]==D.bit_count()-1 for i in bits(D))
            # Compression: choose a W basis containing the independent path interior.
            b=T
            for i in bits(W^T):
                if r[b|1<<i]>r[b]: b|=1<<i
            B=b|1<<u
            Cv=circuit_of(v,B,r)
            A2=Cv
            for t in bits(T&~Cv):
                z=next(z for z in bits(A&~B) if r[(B^1<<t)|1<<z]==r[B])
                A2|=circuit_of(z,B,r)
            assert A2&T==T and A2&X==X
            assert cl[full^A2]==full^A2 and r[A2]-r[A2^X]==1
            assert shortest_detour(u,v,A2,adj)
            assert A2.bit_count()<=2*d-1
            if k==d-1: assert A2.bit_count()<=d+2
        if found:
            counts['bad_cross_edges']+=1
            counts['bad_with_defect0']+=has_defect0
            for y in range(len(adj)):
                H=anti(1<<y,adj)
                if (adj[y]&X)!=X:continue
                A=full^cl[full^(H|X)]
                if A&X==X and r[A]-r[A^X]==1 and shortest_detour(u,v,A,adj):
                    has_neighborhood=True;break
            counts['bad_with_neighborhood_witness']+=has_neighborhood
            if not has_defect0: examples.setdefault('all_defect1',(nx.to_graph6_bytes(g,header=False).decode().strip(),u,v,d))
            if not has_neighborhood: examples.setdefault('no_neighborhood',(nx.to_graph6_bytes(g,header=False).decode().strip(),u,v,d))

def star_forest_subdivisions():
    # All unlabeled star-forest support types on K_m with at most 12 vertices after one subdivision.
    def parts(n,lo=1):
        if n==0:yield ()
        for k in range(lo,n+1):
            for rest in parts(n-k,k):yield (k,)+rest
    for m in range(4,9):
        for sizes in parts(m):
            if m+sum(s-1 for s in sizes)>12:continue
            g=nx.complete_graph(m);j=0;z=m
            for s in sizes:
                for v in range(j+1,j+s):
                    g.remove_edge(j,v);g.add_edges_from([(j,z),(z,v)]);z+=1
                j+=s
            yield g

def main():
    counts=Counter();examples={}
    for g in nx.graph_atlas_g():
        if len(g)>=3 and nx.is_biconnected(g):check(g,counts,examples)
    print('atlas',dict(counts),examples,flush=True)
    counts=Counter();examples={}
    for g in star_forest_subdivisions():check(g,counts,examples)
    # A true-twin-free rank-seven base previously used to disprove a contraction shortcut.
    g=nx.Graph([(0,5),(0,9),(1,3),(1,5),(1,6),(1,8),(1,11),(2,3),(2,4),(2,5),(2,6),(2,8),(3,4),(3,6),(3,10),(4,5),(4,6),(4,11),(5,7),(6,9),(7,10)])
    check(g,counts,examples)
    print('star-forest subdivisions and rank-seven base',dict(counts),examples,flush=True)
if __name__=='__main__':main()
