import networkx as nx

def cube2():
    g=nx.Graph(); g.add_edges_from((x,x^(1<<i)) for x in range(8) for i in range(3))
    g.remove_edge(0,4)
    return g,(0,4),[tuple(range(4)),tuple(range(4,8))]

def attach(g,h,anchors,ports):
    mapping={u:len(g)+i for i,u in enumerate(h)}
    assert not (set(mapping.values()) & set(g))
    g.add_nodes_from(mapping.values()); g.add_edges_from((mapping[u],mapping[v]) for u,v in h.edges)
    g.add_edges_from((a,mapping[p]) for a,p in zip(anchors,ports))
    return mapping

def cap3():
    g=nx.Graph();g.add_node(0);ports=[];squares=[]
    for _ in range(3):
        a,b,c,d=range(len(g),len(g)+4)
        g.add_edges_from([(a,b),(b,c),(c,d),(d,a),(0,b)])
        ports.append(a);squares.append((a,b,c,d))
        h,t,s=cube2(); z=attach(g,h,(c,d),t)
        squares.extend(tuple(z[v] for v in x) for x in s)
    return g,tuple(ports),squares

def equality2():
    g=nx.Graph();g.add_edges_from((i,i+1) for i in (0,1,3,4));g.add_edges_from([(0,3),(2,5)])
    blocks=[tuple(range(6))]
    for a,b in [(0,3),(2,5)]:
        h,t,s=cube2();z=attach(g,h,(a,b),t);blocks.extend(tuple(z[v] for v in x) for x in s)
    return g,(1,4),blocks

def check_gadget(g,ports,blocks):
    assert nx.is_connected(g) and nx.is_bipartite(g) and nx.check_planarity(g)[0]
    assert all(g.degree(v)==(2 if v in ports else 3) for v in g)
    h=g.copy()
    if len(ports)==2:h.add_edge(*ports)
    else:h.add_edges_from((len(h),v) for v in ports)
    assert nx.check_planarity(h)[0]
    assert len(set().union(*map(set,blocks)))==sum(map(len,blocks))
    for b in blocks:assert min(dict(g.subgraph(b).degree()).values())>=2

def cubicize(F):
    assert set(F)==set(range(len(F))) and nx.is_connected(F) and set(dict(F.degree()).values())=={3}
    planar,em=nx.check_planarity(F);assert planar
    seen=set();faces=[];side={}
    for u,v in em.edges:
        if (u,v) not in seen:
            face=em.traverse_face(u,v,seen);i=len(faces);faces.append(face)
            for a,b in zip(face,face[1:]+face[:1]):side[a,b]=i
    g=nx.Graph();g.add_nodes_from(F);paths={};assign={};counts=[[0,0] for _ in faces];dual=nx.Graph();dual.add_nodes_from(range(len(faces)))
    for u,v in sorted(tuple(sorted(e)) for e in F.edges):
        a=tuple(range(len(g),len(g)+5));g.add_edges_from(zip((u,)+a,a+(v,)))
        paths[u,v]=a;paths[v,u]=a[::-1]
        f1,f2=side[u,v],side[v,u]
        for i,x in enumerate(a):assign[x]=(u,v);counts[f1][i%2]+=1
        if f1!=f2:dual.add_edge(f1,f2,edge=(u,v))
    assert nx.is_connected(dual)
    tree=nx.bfs_tree(dual,0)
    for child in reversed(list(tree)[1:]):
        parent=next(tree.predecessors(child));u,v=dual[child][parent]['edge'];a=paths[u,v]
        f1,f2=side[u,v],side[v,u]
        for parity in [0,1]:
            k=(counts[child][parity] if f1==child else -counts[child][parity])%3
            for x in a[parity::2][:k]:assign[x]=(v,u)
            counts[f1][parity]-=k;counts[f2][parity]+=k
    assert all(x%3==0 for c in counts for x in c)
    base=g.copy();colors=nx.bipartite.color(base);used=set();blocks=[];p=q=0
    for face in faces:
        seq=[]
        for u,v in zip(face,face[1:]+face[:1]):seq.extend(x for x in paths[u,v] if assign[x]==(u,v))
        while seq and len({colors[x] for x in seq})>1:
            i=next(i for i in range(len(seq)) if colors[seq[i]]!=colors[seq[(i+1)%len(seq)]])
            if i==len(seq)-1:seq=seq[-1:]+seq[:-1];i=0
            group=seq[i:i+2];del seq[i:i+2]
            h,t,s=cube2();z=attach(g,h,group,t);blocks.extend(tuple(z[v] for v in b) for b in s);p+=1
            assert not used.intersection(group);used.update(group)
        assert len(seq)%3==0
        for i in range(0,len(seq),3):
            group=seq[i:i+3];h,t,s=cap3();z=attach(g,h,group,t);blocks.extend(tuple(z[v] for v in b) for b in s);q+=1
            assert not used.intersection(group);used.update(group)
    assert used==set(base)-set(F)
    assert nx.is_connected(g) and nx.is_bipartite(g) and nx.check_planarity(g)[0]
    assert set(dict(g.degree()).values())=={3}
    assert len(blocks)==2*p+9*q and len(set().union(*map(set,blocks)))==4*len(blocks)
    assert not (set(base)&set().union(*map(set,blocks)))
    return g,p,q

if __name__=='__main__':
    for builder in [cube2,cap3,equality2]:
        g,t,b=builder();check_gadget(g,t,b);print(builder.__name__,len(g),len(t),len(b))
    F1=nx.complete_graph(4);F2=nx.cubical_graph();F3=nx.circular_ladder_graph(3);F4=nx.dodecahedral_graph()
    F5=nx.disjoint_union(F1,F1);F5.remove_edges_from([(0,1),(4,5)]);F5.add_edges_from([(0,8),(8,1),(4,9),(9,5),(8,9)])
    roots=[F1,F2,F3,F4,F5]+[nx.circular_ladder_graph(k) for k in range(4,10)]
    for F in roots:
        H,p,q=cubicize(F);print('root',len(F),'cubicized',len(H),'caps',p,q,'offset',2*p+9*q)
    print('PASS')
