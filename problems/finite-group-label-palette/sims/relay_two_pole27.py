"""Constructive diagnostics for the two-pole absorber; Python 3 + NetworkX."""
from itertools import product
import random
import networkx as nx


def edge(u, v):
    return tuple(sorted((u, v)))


def safe(t, r, b):
    return t == 0 or r not in ((t + 2*b) % 4, (t + 1 + 2*b) % 4)


def response_ok(t0, t1, r0, r1, b0, b1, p):
    return (r0 ^ r1) & 1 == p or safe(t0, r0, b0) or safe(t1, r1, b1)


def complete(G, sign, q, fixed):
    """Fixed bits at the lower-numbered endpoint; return None if infeasible."""
    bits = dict(fixed)
    def at(e, v):
        return bits[e] ^ (sign.get(e, 0) if v == e[1] else 0)
    F = nx.Graph(); F.add_nodes_from(G)
    F.add_edges_from(edge(*e) for e in G.edges if edge(*e) not in bits)
    for C in nx.connected_components(F):
        T = nx.bfs_tree(F, min(C)); te = {edge(*e) for e in T.edges}
        for e in F.subgraph(C).edges:
            if edge(*e) not in te: bits[edge(*e)] = 0
        for v in reversed(list(T.nodes)[1:]):
            p = next(T.predecessors(v)); e = edge(p, v)
            b = q[v] ^ (sum(at(edge(v, w), v) for w in G[v] if w != p) & 1)
            bits[e] = b ^ (sign.get(e, 0) if v == e[1] else 0)
        root = min(C)
        if sum(at(edge(root, w), root) for w in G[root]) % 2 != q[root]: return None
    assert all(sum(at(edge(v,w),v) for w in G[v]) % 2 == q[v] for v in G)
    return bits


def solve(C, u, v, a, c, typ, port):
    """Return ordinary internal bits, two boundary bits, and all residues."""
    assert nx.is_connected(C) and c[u] != c[v]
    assert all(c[x] != c[y] for x,y in C.edges)
    assert all(a[x] % 2 == 1 for x in C)
    assert all(C.degree(x) == (2 if x in (u,v) else 3) for x in C)
    s = 1 ^ (sum(c[x] for x in C) & 1)
    if C.has_edge(u,v):
        x = next(w for w in C[u] if w != v)
        y = next(w for w in C[v] if w != u)
        R = C.copy(); R.remove_nodes_from([u,v])
        e0,e1 = edge(u,x),edge(v,y)
        bits,(i,j),r = solve(R,x,y,a,c,typ,(typ[e0],typ[e1]))
        assert i ^ j == 1 ^ s
        bits.update({e0:i,e1:j})
        b0,b1 = 0,s
        for w in (0,1):
            ru,rv=(a[u]+i+b0+w)%4,(a[v]+j+b1+w)%4
            if response_ok(typ[e0],typ[e0],ru,r[x],i,i,1) and response_ok(typ[e1],typ[e1],rv,r[y],j,j,1):
                bits[edge(u,v)]=w;r.update({u:ru,v:rv});break
        else: raise AssertionError('peeling')
    else:
        B=C.copy();B.add_edge(u,v);ve=edge(u,v);sign={ve:s}
        def t_at(x,y): return port[0 if x==u else 1] if edge(x,y)==ve else typ[edge(x,y)]
        def try_star(z, values, flips, g):
            q={w:c[w]^1^(w in flips)^g for w in B}
            fixed={}
            for (w,x),bit in values.items():
                e=edge(w,x); b=bit^(sign.get(e,0) if w==e[1] else 0)
                if e in fixed and fixed[e]!=b:return None
                fixed[e]=b
            return complete(B,sign,q,fixed)
        centers=[z for z in B if z not in (u,v) and (len(B)==6 or nx.is_connected(B.subgraph(set(B)-{z,*B[z]})))]
        assert centers
        out=None
        for z in centers:
            ns=list(B[z]);b=c[z];opts=[]
            for w in ns:
                t=t_at(z,w)
                opts.append((b,1-b) if safe(t,(a[z]+3*b)%4,b) else (1-b,) if t==a[w] else (b,))
            for ds in product(*opts):
                vals={(z,w):b for w in ns}
                vals.update({(w,x):d for w,d in zip(ns,ds) for x in B[w] if x!=z})
                out=try_star(z,vals,{z},0)
                if out is not None:break
            if out is not None:break
        if out is None:
            assert len(B)==6
            for z in (u,v):
                ns=list(B[z]);ts=[t_at(z,w) for w in ns]
                for bs in product((0,1),repeat=3):
                    if not all(safe(t,(a[z]+sum(bs))%4,b) for t,b in zip(ts,bs)):continue
                    g=c[z]^(sum(bs)&1)
                    out=try_star(z,dict(zip(((z,w) for w in ns),bs)),{z},g)
                    if out is not None:break
                if out is not None:break
        assert out is not None
        def at(x,y):
            e=edge(x,y);return out[e]^(sign.get(e,0) if x==e[1] else 0)
        r={x:(a[x]+sum(at(x,y) for y in B[x]))%4 for x in B}
        b0,b1=at(u,v),at(v,u);bits={e:b for e,b in out.items() if e!=ve}
    assert b0^b1==s
    assert response_ok(*port,r[u],r[v],b0,b1,1)
    assert all(r[x]==(a[x]+sum(bits[edge(x,y)] for y in C[x])+(b0 if x==u else b1 if x==v else 0))%4 for x in C)
    assert all(response_ok(typ[edge(x,y)],typ[edge(x,y)],r[x],r[y],bits[edge(x,y)],bits[edge(x,y)],1) for x,y in C.edges)
    return bits,(b0,b1),r


def sample_bipartite(n,rng):
    while True:
        G=nx.Graph();G.add_nodes_from(range(2*n))
        for _ in range(3):
            p=list(range(n,2*n));rng.shuffle(p);G.add_edges_from(zip(range(n),p))
        if all(d==3 for _,d in G.degree()) and nx.is_connected(G):return G


def replay():
    rng=random.Random(271208);cases=0;edges=0
    for n in range(3,14):
        for trial in range(100):
            C=sample_bipartite(n,rng);u,v=rng.choice(list(C.edges));C.remove_edge(u,v)
            for _ in range(trial%5):
                x,y=max(C)+1,max(C)+2;C.add_edges_from([(u,x),(v,y),(x,y)]);u,v=x,y
            c=nx.bipartite.color(C);a={x:rng.choice((1,3)) for x in C};typ={edge(*e):rng.choice((0,1,3)) for e in C.edges}
            if trial%4==0:typ={edge(*e):1 for e in C.edges};a={x:1 for x in C}
            port=(rng.choice((0,1,3)),rng.choice((0,1,3)))
            solve(C,u,v,a,c,typ,port);cases+=1;edges+=C.number_of_edges()
    # Deliberately force the exceptional K3,3 profile: nonports share offset,
    # ports have its opposite and every internal edge has nonport type.
    for a0 in (1,3):
        for pt in product((0,1,3),repeat=2):
            C=nx.complete_bipartite_graph(3,3);u,v=0,3;C.remove_edge(u,v)
            a={x:4-a0 if x in (u,v) else a0 for x in C};c=nx.bipartite.color(C)
            typ={edge(*e):a0 for e in C.edges};solve(C,u,v,a,c,typ,pt);cases+=1;edges+=C.number_of_edges()
    print('PASS',cases,'two-poles;',edges,'internal edge comparisons')

if __name__=='__main__':replay()
