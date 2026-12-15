"""Exact linear-time power domination for connected chordal Eulerian graphs of max degree 4.
See chordal-eulerian-block-dp-agent87.md for the activation theorem and proof.
NetworkX is used only for the linear biconnected decomposition and graph storage.
"""
from collections import defaultdict
from itertools import combinations, product
from math import inf
import random
import networkx as nx
from chordal_even_check import pclose, extremal

# Edge states are relative to the endpoint: seeded, incoming, outgoing.
SEED, IN, OUT, ROOT = range(4)
OPPOSITE = (SEED, OUT, IN)


def templates():
    return {'T':nx.complete_graph(3),'K':nx.complete_graph(5),
            'B':nx.Graph([(0,1)]+[(u,v) for u in (0,1) for v in (2,3,4)]),
            'S':nx.Graph([(0,1),(1,2),(2,0),(0,3),(1,3),(1,4),(2,4),(2,5),(0,5)]),
            'D':nx.Graph(list(combinations(range(4),2))+[(0,4),(1,4),(2,5),(3,5)])}


def block_data(g):
    if len(g) < 3 or not nx.is_connected(g) or any(d not in (2,4) for _,d in g.degree):
        raise ValueError('not a connected nontrivial even graph of max degree 4')
    blocks = list(nx.biconnected_components(g))
    kinds, reps, tree = [], [], [[] for _ in blocks]
    membership = defaultdict(list)
    base=templates()
    for i, block in enumerate(blocks):
        h=g.subgraph(block)
        signature=tuple(sorted(d for _,d in h.degree))
        kinds_by_signature = {(2,2,2):'T',(4,4,4,4,4):'K',
                              (2,2,2,4,4):'B',(2,2,2,4,4,4):'S',
                              (2,2,4,4,4,4):'D'}
        kind = kinds_by_signature.get(signature)
        # Bounded-size check of the actual block, not just its degree sequence.
        if kind is None or not nx.is_isomorphic(h, base[kind]):
            raise ValueError('block is not one of the five types')
        kinds.append(kind)
        reps.append(next(v for v in block if h.degree(v)==4) if kind != 'T' else None)
        for v in block: membership[v].append(i)
    for v, bs in membership.items():
        if len(bs) == 1:
            i = bs[0]
            if kinds[i] == 'T': reps[i] = v
        elif len(bs) == 2:
            i,j = bs
            tree[i].append((j,v)); tree[j].append((i,v))
        else: raise ValueError('too many blocks at cut')
    return kinds,reps,tree


def feasible(kind, node_seed, seeded, incoming):
    if kind == 'T': return bool(node_seed or seeded >= 1 or incoming >= 2)
    if kind == 'K': return bool(node_seed)
    if kind == 'D': return bool(node_seed or seeded >= 2)
    if kind in ('B','S'):
        return bool(node_seed or seeded >= 2 or (seeded == 1 and incoming >= 1))
    raise ValueError(kind)


def power_dp(g):
    """Returns a minimum seed set and the oriented nonseed block-tree edges.

    Node seed for triangle is allowed only if it has a noncut vertex.
    Edge seed cost is charged at parent exactly once. Every other edge is oriented.
    """
    kinds,reps,tree = block_data(g)
    m=len(kinds)
    parent = [-1]*m
    order = [0]
    children = [[] for _ in tree]
    for i in order:
        for j,v in tree[i]:
            if j == parent[i]: continue
            parent[j]=i
            children[i].append((j,v))
            order.append(j)
    assert len(order)==m
    dp=[{} for _ in tree]; choice=[{} for _ in tree]
    for i in reversed(order):
        ch=children[i]
        for prev in ([ROOT] if i==0 else [SEED,IN,OUT]):
            best=inf
            for xs in product((SEED,IN,OUT), repeat=len(ch)):
                c=sum(dp[j][OPPOSITE[s]] + (s==SEED) for (j,_),s in zip(ch,xs))
                k=xs.count(SEED)+(prev==SEED)
                t=xs.count(IN)+(prev==IN)
                for node_seed in (0,1) if reps[i] is not None else (0,):
                    if c+node_seed < best and feasible(kinds[i],node_seed,k,t):
                        best=c+node_seed; choice[i][prev]=(node_seed,xs)
            dp[i][prev]=best
    seeds=set(); directed=[]
    todo=[(0,ROOT)]
    while todo:
        i,prev=todo.pop()
        node_seed,xs=choice[i][prev]
        if node_seed: seeds.add(reps[i])
        for (j,v),s in zip(children[i],xs):
            if s==SEED: seeds.add(v)
            else: directed.append((j,i) if s==IN else (i,j))
            todo.append((j,OPPOSITE[s]))
    assert len(seeds)==dp[0][ROOT]
    return seeds,directed


def assemble(t,kinds):
    """Glue distinct degree-two vertices for tree adjacencies."""
    base=templates(); g=nx.Graph(); ids=[]
    for i,kind in enumerate(kinds):
        h=base[kind]; mapping={u:(i,u) for u in h}
        ids.append({j:mapping[v] for j,v in zip(t[i],(u for u in h if h.degree(u)==2))})
        assert len(ids[-1])==t.degree(i)
        g.add_edges_from((mapping[u],mapping[v]) for u,v in h.edges)
    # Each endpoint is used once, so contraction pairs are disjoint.
    replacement={ids[j][i]:ids[i][j] for i,j in t.edges}
    return nx.relabel_nodes(g,replacement,copy=True)


def exact_brute(g, full=False):
    kinds,reps,tree=block_data(g)
    candidates=list(g) if full else [v for v in reps if v is not None]+[v for i,ls in enumerate(tree) for j,v in ls if i<j]
    for k in range(len(candidates)+1):
        for ss in combinations(candidates,k):
            if len(pclose(g,ss))==len(g): return k
    raise AssertionError('no PDS')


def selftest():
    count=0; full=0
    for g in nx.graph_atlas_g():
        if len(g)<3 or not nx.is_connected(g) or not nx.is_eulerian(g) or max(dict(g.degree).values())>4 or not nx.is_chordal(g): continue
        s,_=power_dp(g); assert len(pclose(g,s))==len(g)
        assert len(s)==exact_brute(g,True); count+=1
    print('atlas exact comparisons:',count)
    for m in range(1,6):
        trees=[nx.empty_graph(1)] if m==1 else nx.nonisomorphic_trees(m)
        for t in trees:
            if max(dict(t.degree).values())>3: continue
            options=[('T','B','S','D') if t.degree(i)<=2 else ('T','B','S') for i in range(len(t))]
            for kinds in product(*options):
                g=assemble(t,kinds)
                s,_=power_dp(g)
                assert len(pclose(g,s))==len(g)
                assert len(s)==exact_brute(g,m<=3)
                count+=1; full+=m<=3
    print('all small typed tree comparisons (incl atlas):',count,'full vertex subset checks (excl atlas):',full)
    rng=random.Random(87)
    for m in [10,100,1000,10000]:
        t=nx.empty_graph(1); avail=[0]
        for i in range(1,m):
            j=rng.choice(avail); t.add_edge(i,j)
            if t.degree(j)==3: avail.remove(j)
            avail.append(i)
        kinds=[rng.choice(('T','B','S','D') if t.degree(i)<=2 else ('T','B','S')) for i in range(len(t))]
        g=assemble(t,kinds); s,_=power_dp(g)
        assert len(pclose(g,s))==len(g)
        assert 2*len(g)+3<=15*len(s)
        print('random blocks',m,'vertices',len(g),'minimum seeds',len(s))
    for p in range(1,101):
        g,_=extremal(p); s,_=power_dp(g)
        assert len(s)==p and len(pclose(g,s))==len(g)
    print('extremal family 100 exact optima; PASS')

if __name__=='__main__': selftest()
