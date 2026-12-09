#!/usr/bin/env python3
"""Construct BFS/cotree dominating colorings of distance-hereditary graphs."""
import collections, random
import networkx as nx

def laminar(family):
    return all(not (a & b) or a <= b or b <= a for a in family for b in family)

def combine(nodes, join):
    assert nodes
    z = nodes[0]
    for y in nodes[1:]: z = (z[0] | y[0], join, (z,y))
    return z

def cotree(g, vertices, modules):
    vertices = frozenset(vertices)
    if len(vertices)==1: return vertices, False, ()
    h = g.subgraph(vertices)
    parts = [frozenset(c) for c in nx.connected_components(h)]
    join = len(parts)==1
    if join:
        parts = [frozenset(c) for c in nx.connected_components(nx.complement(h))]
        assert len(parts)>1, 'not a cograph'
    internal={p:[] for p in parts}; unions=set()
    for m in modules:
        if m==vertices: continue
        hit=[p for p in parts if m&p]
        if len(hit)==1:
            assert m<=hit[0]; internal[hit[0]].append(m)
        else:
            assert all(p<=m for p in hit), 'not a module'; unions.add(m)
    children={p:cotree(g,p,internal[p]) for p in parts}
    for m in sorted(unions,key=lambda a:(len(a),tuple(sorted(a)))):
        block=[t for s,t in children.items() if s<=m]
        assert frozenset().union(*(t[0] for t in block))==m
        for t in block: del children[t[0]]
        children[m]=combine(block,join)
    return combine(list(children.values()),join)

def palette_color(t,k,allowed,out):
    if len(t[0])<k:
        assert len(allowed)==len(t[0]); out.update(zip(sorted(t[0]),allowed));return
    assert set(allowed)==set(range(k))
    def fill_small(node,start):
        def order(a):
            if not a[2]: yield from a[0]
            else:
                for b in a[2]: yield from order(b)
        for j,v in enumerate(order(node)): out[v]=(start+j)%k
    def visit(node,seen):
        if not node[2]:
            assert k==1;out[next(iter(node[0]))]=0;return
        x,y=node[2];bigx,bigy=len(x[0])>=k,len(y[0])>=k;join=node[1]
        if not(bigx or bigy): fill_small(node,0)
        elif bigx and bigy:
            visit(x,k if join else seen);visit(y,k if join else seen)
        else:
            big,small=(x,y) if bigx else (y,x)
            fill_small(small,seen if join else 0)
            visit(big,min(k,seen+len(small[0])) if join else seen)
    visit(t,0)

def color(g,k,root=0,diagnostics=True):
    levels=nx.single_source_shortest_path_length(g,root);assert len(levels)==len(g)
    layer=collections.defaultdict(set)
    for v,d in levels.items():layer[d].add(v)
    groups=collections.defaultdict(dict)
    pred={v:frozenset(w for w in g[v] if levels[w]==levels[v]-1) for v in g}
    for i,vs in layer.items():
        for v in vs: groups[i].setdefault(pred[v],set()).add(v)
    out={}
    for i in sorted(layer):
        family=list(groups[i]);assert laminar(family)
        for s,vertices in groups[i].items():
            offset=sum(len(groups[i][a]) for a in family if s<a)
            allowed=[(offset+j)%k for j in range(min(k,len(vertices)))]
            modules=[a for a in groups.get(i+1,{}) if a<=vertices]
            if diagnostics:
                assert all(not a&vertices or a<=vertices for a in groups.get(i+1,{}))
                assert laminar(modules)
                for m in modules: assert all(len(set(g[w])&m) in (0,len(m)) for w in vertices-m)
            t=cotree(g,vertices,modules);palette_color(t,k,allowed,out)
            if diagnostics:
                stack=[t]
                while stack:
                    q=stack.pop();assert len({out[v] for v in q[0]})==min(k,len(q[0]));stack.extend(q[2])
                assert set(out[v] for v in vertices)==set(allowed)
    if diagnostics:
        for v in g:
            i=levels[v];nxt={u for u in g[v] if levels[u]==i+1};same={u for u in g[v] if levels[u]==i}|{v}
            assert len({out[u] for u in pred[v]})==min(k,len(pred[v]))
            assert len({out[u] for u in nxt})==min(k,len(nxt))
            if len(same)>=3*k-2: assert len({out[u] for u in same})==k
            if k>=2 and len(same)-1>=3*k-3: assert len({out[u] for u in same-{v}})==k
            if len(g[v])>=5*k-5: assert len({out[u] for u in set(g[v])|{v}})==k
            if len(g[v])>=max(1,5*k-5): assert len({out[u] for u in g[v]})==k
    return out

def is_dh(g):
    h=g.copy()
    while len(h)>1:
        for v in h:
            if h.degree(v)<=1 or any(set(h[v])-{w}==set(h[w])-{v} for w in h if v!=w):
                h.remove_node(v);break
        else:return False
    return True

def random_dh(n,rng):
    g=nx.Graph();g.add_node(0)
    for v in range(1,n):
        u=rng.randrange(v);mode=rng.randrange(3)
        ns=[u] if mode==0 else list(g[u])+([u] if mode==2 or v==1 else [])
        g.add_node(v);g.add_edges_from((v,w) for w in ns)
    return g

def main():
    rng=random.Random(250840);cases=0
    for g in nx.graph_atlas_g():
        if not len(g) or not nx.is_connected(g) or not is_dh(g):continue
        for r in g:
            for k in range(1,min(5,len(g))+1):color(g,k,r);cases+=1
    print('atlas cases',cases,flush=True)
    for _ in range(300):
        g=random_dh(rng.randint(10,100),rng)
        for k in (2,3,5,8):color(g,k,rng.choice(list(g)));cases+=1
    print('random extension cases',1200,flush=True)
    for _ in range(100):
        g=random_dh(rng.randint(3,14),rng)
        h=nx.Graph();bags={v:list(range(100*v,100*v+rng.randint(5,20))) for v in g}
        h.add_nodes_from(x for bag in bags.values() for x in bag)
        for u,v in g.edges:h.add_edges_from((a,b) for a in bags[u] for b in bags[v])
        if rng.randrange(2):
            for bag in bags.values():h.add_edges_from((a,b) for a in bag for b in bag if a<b)
        k=min(dict(h.degree()).values())//5+1;color(h,k,rng.choice(list(h)));cases+=1
    print('blowup cases',100,'all PASS',cases,flush=True)

if __name__=='__main__':main()
