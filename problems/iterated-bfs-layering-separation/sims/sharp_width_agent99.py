"""Finite diagnostics for the sparse-port block amplifier (A99).
No computation is a premise of the analytic asymptotic theorem.
"""
from dataclasses import dataclass
import math
import random
import networkx as nx


@dataclass
class BlockGraph:
    G: nx.Graph
    blocks: list
    caps: dict
    allowed: set
    connectors: list


def subdivide_edge(G, u, v, L, next_id):
    assert G.has_edge(u, v) and L >= 1
    G.remove_edge(u, v)
    path = [u] + list(range(next_id, next_id + L - 1)) + [v]
    nx.add_path(G, path)
    return path, next_id + L - 1


def make_block(kind):
    if kind == "ordinary":
        H = nx.complete_graph(4)
        path, _ = subdivide_edge(H, 0, 1, 4, 4)
        p, e, q = path[1:4]
        caps = {v: 3 for v in H}
        allowed = set(H)
        K = 3
    elif kind == "biregular":
        H = nx.complete_bipartite_graph(3, 3)
        path, _ = subdivide_edge(H, 0, 3, 7, 6)
        p, e, q = path[2], path[4], path[6]
        colors = nx.bipartite.color(H)
        caps = {v: 3 for v in H}
        allowed = {v for v in H if colors[v] == colors[e]}
        K = 4
    elif kind == "forest":
        # Start with a sparse-port cubic block, then make every edge a
        # four-edge path; only the original block vertices may be ports.
        H = nx.complete_graph(4)
        path, nxt = subdivide_edge(H, 0, 1, 4, 4)
        p, e, q = path[1:4]
        allowed = set(H)
        label = {v: 0 for v in H}
        for u, v in list(H.edges()):
            path, nxt = subdivide_edge(H, u, v, 4, nxt)
            label.update({x: j for x, j in zip(path[1:-1], (1, 2, 1))})
        caps = {v: 3 if v in allowed else 2 for v in H}
        K = 4
        nx.set_node_attributes(H, label, 'label')
    else:
        raise ValueError(kind)
    assert all(H.degree(v) <= caps[v] for v in H)
    assert all(v in allowed and H.degree(v) < caps[v] for v in (p,e,q))
    assert nx.shortest_path_length(H,e,p) == nx.shortest_path_length(H,e,q)
    return H, caps, allowed, (p,e,q), K


class Builder:
    def __init__(self, H, caps, allowed, triple, K):
        self.H, self.basecaps, self.baseallowed = H, caps, allowed
        self.triple, self.K = triple, K
        self.obj = BlockGraph(nx.Graph(), [], {}, set(), [])
        self.nxt = 0

    def block(self):
        mp = {v:self.nxt+i for i,v in enumerate(self.H)}
        self.nxt += len(mp)
        self.obj.G.add_nodes_from((mp[v],dict(self.H.nodes[v])) for v in self.H)
        self.obj.G.add_edges_from((mp[u],mp[v]) for u,v in self.H.edges())
        self.obj.blocks.append(mp)
        self.obj.caps.update({mp[v]:c for v,c in self.basecaps.items()})
        self.obj.allowed.update(mp[v] for v in self.baseallowed)
        return mp

    def link(self, u, v):
        assert u in self.obj.allowed and v in self.obj.allowed
        assert self.obj.G.degree(u) < self.obj.caps[u]
        assert self.obj.G.degree(v) < self.obj.caps[v]
        interior = list(range(self.nxt,self.nxt+self.K-1))
        self.nxt += self.K-1
        path = [u]+interior+[v]
        nx.add_path(self.obj.G,path)
        self.obj.caps.update({x:2 for x in interior})
        self.obj.connectors.append(path)
        if 'label' in self.obj.G.nodes[u] and 'label' in self.obj.G.nodes[v]:
            assert self.obj.G.nodes[u]['label'] == self.obj.G.nodes[v]['label'] == 0
            for i,x in enumerate(interior,1):
                self.obj.G.nodes[x]['label'] = min(i,self.K-i)
        return set(interior)

    def copy_old(self, old):
        mp={v:self.nxt+i for i,v in enumerate(old.G)}
        self.nxt+=len(mp)
        self.obj.G.add_nodes_from((mp[v],dict(old.G.nodes[v])) for v in old.G)
        self.obj.G.add_edges_from((mp[u],mp[v]) for u,v in old.G.edges())
        blocks=[{k:mp[v] for k,v in b.items()} for b in old.blocks]
        self.obj.blocks.extend(blocks)
        self.obj.caps.update({mp[v]:c for v,c in old.caps.items()})
        self.obj.allowed.update(mp[v] for v in old.allowed)
        self.obj.connectors.extend([[mp[v] for v in p] for p in old.connectors])
        return set(mp.values()),blocks

    def base(self):
        p,e,q=self.triple
        blocks=[self.block() for _ in range(4)]
        for i in range(4):
            self.link(blocks[i][q],blocks[(i+1)%4][p])
        return self.obj

    def amplify(self, old, r):
        p,e,q=self.triple
        N=r+1
        cells=[]; modules=[]; sockets=[]
        for i in range(N):
            before=set(self.obj.G)
            backbone=[self.block() for _ in range(N)]
            for k in range(N-1):
                self.link(backbone[k][q],backbone[k+1][p])
            sockets.append({j:backbone[k][e] for k,j in enumerate([i]+[x for x in range(N) if x!=i])})
            core, oldblocks=self.copy_old(old)
            ports=[]
            for b in oldblocks:
                choices=[v for v in b.values() if v in self.obj.allowed and self.obj.G.degree(v)<self.obj.caps[v]]
                assert choices
                ports.append(min(choices))
            depth=(len(ports)-1).bit_length()
            tree={}
            # Leaves are length-depth binary labels of 0..h-1.
            for leaf in range(len(ports)):
                for j in range(depth+1):
                    pref=(j,leaf>>(depth-j))
                    if pref not in tree:
                        tree[pref]=self.block()
            for (j,x),b in tree.items():
                if j:
                    parent=tree[(j-1,x>>1)]
                    self.link(parent[q if x&1 else p],b[e])
            for leaf,port in enumerate(ports):
                self.link(tree[(depth,leaf)][p],port)
            attach=self.link(sockets[i][i],tree[(0,0)][e])
            module=set(self.obj.G)-before-set().union(*(set(b.values()) for b in backbone))
            # Exclude backbone connector interiors from the body.
            for path in self.obj.connectors:
                if path[0] in set().union(*(set(b.values()) for b in backbone)) and path[-1] in set().union(*(set(b.values()) for b in backbone)):
                    module.difference_update(path[1:-1])
            modules.append((core,module,ports,tree[(0,0)][e],depth))
            cells.append(set(self.obj.G)-before)
        for i in range(N):
            for j in range(i+1,N):
                cells[i].update(self.link(sockets[i][j],sockets[j][i]))
        assert set().union(*cells)==set(self.obj.G)
        assert sum(map(len,cells))==len(self.obj.G)
        return self.obj,cells,modules


def diagnostic():
    rng=random.Random(9920261207)
    captures=0; states=0; graphs=0
    for kind in ('ordinary','biregular','forest'):
        H,caps,allowed,triple,K=make_block(kind)
        R=sum(caps[v]-H.degree(v) for v in allowed)
        assert R==3
        l=nx.diameter(H)+K//2+1
        old=Builder(H,caps,allowed,triple,K).base()
        obj,cells,modules=Builder(H,caps,allowed,triple,K).amplify(old,2)
        G=obj.G
        graphs+=1
        assert nx.is_connected(G)
        assert all(G.degree(v)<=obj.caps[v] for v in G)
        assert all(G.degree(v)==2 for path in obj.connectors for v in path[1:-1])
        if kind!='ordinary':
            assert nx.is_bipartite(G)
        if kind=='forest':
            assert all(abs(G.nodes[u]['label']-G.nodes[v]['label'])<=1 for u,v in G.edges())
            for j in range(-1,4):
                W=[v for v in G if j<=G.nodes[v]['label']<j+2]
                assert not W or nx.is_forest(G.subgraph(W))
        for d in range(3):
            for _ in range(4):
                Z=set(rng.sample(list(G),d)); J=G.copy();J.remove_nodes_from(Z)
                intact=[i for i,C in enumerate(cells) if not C&Z]
                assert len(intact)>=3-d
                comp=nx.node_connected_component(J,next(iter(cells[intact[0]])))
                assert all(cells[i]<=comp for i in intact)
                J=J.subgraph(comp)
                states+=1
                for i in intact:
                    core,body,ports,entry,depth=modules[i]
                    candidates=list(set(J)-body)
                    for x in rng.sample(candidates,min(15,len(candidates))):
                        dist=nx.single_source_shortest_path_length(J,x)
                        D=min(dist[v] for v in core)
                        delta=nx.shortest_path_length(H,triple[1],triple[0])
                        assert D==dist[entry]+(depth+1)*(delta+K)
                        assert all(dist[v]==D for v in ports)
                        assert max(dist[v] for v in core)<D+l
                        W=J.subgraph([v for v in J if D<=dist[v]<D+l])
                        assert nx.node_connected_component(W,next(iter(core)))==core
                        captures+=1
        print(kind,'block',len(H),'degree capacity',R,'width',l,'amplified order',len(G))
    print('PASS',graphs,'amplified graphs;',states,'damage states;',captures,'exact exterior captures')

if __name__=='__main__':
    diagnostic()
