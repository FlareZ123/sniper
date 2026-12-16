#!/usr/bin/env python3
"""Finite diagnostics: free-face pairs, terminal equality, GF2 homology,
chromatic beta and independent bipolar counts. Requires networkx."""
import itertools
import networkx as nx

def bits(mask):
    while mask:
        x=mask&-mask; yield x.bit_length()-1; mask^=x

def component(adj,allowed,root):
    seen=todo=1<<root
    while todo:
        i=(todo&-todo).bit_length()-1; todo^=1<<i
        add=adj[i]&allowed&~seen; seen|=add; todo|=add
    return seen

def closed(adj,mask):
    out=mask
    for i in bits(mask): out|=adj[i]
    return out

def line_adj(edges):
    return [sum(1<<j for j,f in enumerate(edges) if i!=j and (e[0] in f or e[1] in f)) for i,e in enumerate(edges)]

def non_cd_faces(adj):
    full=(1<<len(adj))-1
    return {0}|{s for s in range(1,full+1) if closed(adj,component(adj,s,(s&-s).bit_length()-1))!=full}

def remove_pairs(faces,pairs,universe):
    pairs.sort(key=lambda t:(t[0],t[1].bit_count()),reverse=True)
    for _,lo,hi in pairs:
        assert lo and lo in faces and hi in faces and (hi^lo).bit_count()==1
        cofaces=[lo|(1<<i) for i in bits(universe&~lo) if (lo|(1<<i)) in faces]
        assert cofaces==[hi], (lo,hi,cofaces)
        faces.remove(lo); faces.remove(hi)
    return len(pairs)

def clique_collapse(adj,faces,clique):
    full=(1<<len(adj))-1; remaining=full; count=0
    for v in bits(clique):
        pairs=[]
        for s in faces:
            if not (s>>v&1): continue
            c=component(adj,s,v); anti=full&~closed(adj,c)
            assert anti and not (anti&clique)
            a=anti&-anti
            if not (s&a): pairs.append((c.bit_count(),s,s|a))
        count+=remove_pairs(faces,pairs,remaining)
        assert not any(s>>v&1 for s in faces)
        remaining^=1<<v
    return count,remaining

def edge_component(n,edges,mask,root):
    adj=[0]*n
    for i in bits(mask):
        v,w=edges[i]; adj[v]|=1<<w; adj[w]|=1<<v
    return component(adj,(1<<n)-1,root)

def terminal_collapse(n,edges,faces,remaining,tset):
    root=(tset&-tset).bit_length()-1; pairs=[]; expected=set(); s=remaining
    while True:
        c=edge_component(n,edges,s,root)
        if c&tset!=tset:
            expected.add(s); assert s in faces
        elif s in faces:
            outside=[i for i in bits(remaining) if all(not(c>>v&1) for v in edges[i])]
            assert outside
            a=1<<outside[0]
            if not(s&a): pairs.append((c.bit_count(),s,s|a))
        if s==0: break
        s=(s-1)&remaining
    count=remove_pairs(faces,pairs,remaining); assert faces==expected
    return count

def rank_gf2(columns):
    basis={}
    for x in columns:
        while x:
            p=x.bit_length()-1
            if p not in basis: basis[p]=x; break
            x^=basis[p]
    return len(basis)

def betti(faces):
    d=max(f.bit_count() for f in faces); levels=[[] for _ in range(d+1)]
    for f in sorted(faces): levels[f.bit_count()].append(f)
    ranks=[0]*(d+2)
    for k in range(1,d+1):
        rows={f:i for i,f in enumerate(levels[k-1])}
        ranks[k]=rank_gf2(sum(1<<rows[f^(1<<i)] for i in bits(f)) for f in levels[k])
    return {k-1:len(levels[k])-ranks[k]-ranks[k+1] for k in range(d+1) if len(levels[k])-ranks[k]-ranks[k+1]}

def graphic_beta(n,edges):
    total=0
    for mask in range(1<<len(edges)):
        p=list(range(n)); c=n
        def find(x):
            while p[x]!=x: x=p[x]
            return x
        for i in bits(mask):
            u,v=edges[i]; a,b=find(u),find(v)
            if a!=b: p[a]=b; c-=1
        total+=(-1 if mask.bit_count()&1 else 1)*c
    return (-1 if (n-2)&1 else 1)*total

def bipolar_count(n,edges,source,sink):
    fixed=[]; free=[]
    for u,v in edges:
        if source in (u,v): fixed.append((source,v if u==source else u))
        elif sink in (u,v): fixed.append((v if u==sink else u,sink))
        else: free.append((u,v))
    ans=0
    for mask in range(1<<len(free)):
        adj=[[] for _ in range(n)]; indeg=[0]*n
        for u,v in itertools.chain(fixed,((v,u) if mask>>i&1 else (u,v) for i,(u,v) in enumerate(free))):
            adj[u].append(v); indeg[v]+=1
        if [i for i,d in enumerate(indeg) if not d]!=[source] or [i for i,a in enumerate(adj) if not a]!=[sink]: continue
        q=[source]; count=0
        while q:
            u=q.pop(); count+=1
            for v in adj[u]:
                indeg[v]-=1
                if indeg[v]==0: q.append(v)
        ans+=count==n
    return ans

def run():
    tested=subsets=pairs=0; by_order={}
    for g0 in nx.graph_atlas_g():
        n=len(g0)
        if n<2 or not nx.is_connected(g0) or (n==7 and g0.number_of_edges()>12): continue
        g=nx.convert_node_labels_to_integers(g0); edges=sorted(tuple(sorted(e)) for e in g.edges()); m=len(edges)
        adj=line_adj(edges); original=non_cd_faces(adj); star=max(dict(g.degree()).values())==m
        if star: assert original=={0}
        else:
            cuts=list(nx.articulation_points(g)); u=cuts[0] if cuts else max(g,key=g.degree)
            assert g.degree(u)>=2
            t=min(g[u]); clique=sum(1<<i for i,e in enumerate(edges) if u in e); tset=sum(1<<v for v in g[u])
            faces=original.copy(); c1,rem=clique_collapse(adj,faces,clique); c2=terminal_collapse(n,edges,faces,rem,tset); pairs+=c1+c2
            beta=graphic_beta(n,edges)
            assert beta==bipolar_count(n,edges,u,t)
            assert (beta>0)==nx.is_biconnected(g)
            expected={n-4:beta} if beta else {}
            assert betti(faces)==expected,(edges,betti(faces),expected)
            if m<=11: assert betti(original)==expected
        tested+=1; subsets+=1<<m; by_order[n]=by_order.get(n,0)+1
    print('connected graphs by order:',by_order)
    print('graphs:',tested,'edge subsets:',subsets,'elementary collapses:',pairs)
    print('PASS: direct CDS, terminal reduction, free-face pairs, beta, bipolar orientations, homology')
if __name__=='__main__': run()
