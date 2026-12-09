"""Finite diagnostics for the clique-block geometric and lifetime charges.
Proof is analytic; these tests do not compute exact BFS rank."""
import itertools
import random
from collections import Counter
import networkx as nx

rng = random.Random(2026120706)
counts = Counter()

def quotient(H, block):
    Q = nx.Graph()
    Q.add_nodes_from(block[x] for x in H)
    Q.add_edges_from((block[x], block[y]) for x, y in H.edges if block[x] != block[y])
    return Q

def check(H, block, c, root):
    j = max(dict(H.degree()).values())
    d = nx.multi_source_dijkstra_path_length(H, root)
    B = {r: min(d[x] for x in H if block[x] == r) for r in set(block[x] for x in H)}
    assert sum(h <= 2 for h in d.values()) <= len(root) * (j+1+2*j*c+c+c*c)
    assert sum(h <= 3 for h in B.values()) <= len(root) * (1+c+c*c+c**3+j*(c+2*c*c))
    Q = quotient(H, block)
    R = block[root[0]]
    same = all(block[x] == R for x in root)
    covered = {block[y] for x in root for y in H[x] if block[y] != R}
    candidates = []
    for h in range(3, max(d.values())+1):
        for U in nx.connected_components(H.subgraph(x for x in H if d[x] == h)):
            part = {block[x] for x in U}
            assert all(B[t] in (h, h-1) for t in part)
            if same:
                assert R not in part and not (covered & part)
                if h >= 4:
                    assert not (set(Q[R]) & part)
            entry = {t for t in part if B[t] == h}
            charge = set()
            for t in entry:
                assert all(any(d[y] == h-1 and block[y] != t for y in H[x]) for x in U if block[x] == t)
            for t in part-entry:
                p = next(x for x in H if block[x] == t and d[x] == h-1)
                w = next(y for y in H[p] if d[y] == h-2)
                z = block[w]
                assert z != t and z not in part and Q.has_edge(t, z)
                charge.add(frozenset((t, z)))
            assert len(charge) == len(part)-len(entry)
            if same and h == 3:
                assert len(part-entry) <= Q.degree(R)+2*c*c
            counts['components'] += 1
            candidates.append((H.subgraph(U).copy(), entry, charge))
    counts['roots'] += 1
    return candidates

for trial in range(160):
    c = 1+trial % 4
    sizes = [rng.randint(2, 6) for _ in range(rng.randint(6, 14))]
    H = nx.Graph()
    block = {}
    groups = []
    n = 0
    for r,s in enumerate(sizes):
        group = list(range(n,n+s)); n += s
        groups.append(group)
        H.add_nodes_from(group)
        H.add_edges_from(itertools.combinations(group, 2))
        block.update({x:r for x in group})
    ext = Counter()
    def add(x,y):
        assert ext[x]<c and ext[y]<c and block[x]!=block[y] and not H.has_edge(x,y)
        H.add_edge(x,y); ext[x]+=1; ext[y]+=1
    for r in range(1,len(groups)):
        x = rng.choice([x for x in groups[r-1] if ext[x]<c]); y = rng.choice(groups[r]); add(x,y)
    for _ in range(trial % 30):
        x,y = rng.sample(list(H),2)
        if block[x]!=block[y] and ext[x]<c and ext[y]<c and not H.has_edge(x,y): add(x,y)
    for root in itertools.chain(((x,) for x in H), H.edges):
        check(H,block,c,root)
    Q0 = quotient(H,block); initial_q = len(Q0)
    cur=H; entries=Counter(); charged=set(); lives=Counter()
    while True:
        roots=list(itertools.chain(((x,) for x in cur),cur.edges)); rng.shuffle(roots)
        opts=[]
        for root in roots[:12]:
            opts.extend(check(cur,block,c,root))
        opts=[p for p in opts if len(p[0])>=2]
        if not opts: break
        child,en,ch=max(opts,key=lambda p: len(p[0]))
        assert not (ch & charged); charged.update(ch)
        assert all(Q0.has_edge(*edge) for edge in ch)
        entries.update(en)
        lives.update(set(block[x] for x in child))
        cur=child
        counts['descent_steps']+=1
    assert all(v<=c for v in entries.values()) and sum(entries.values())<=c*initial_q
    assert len(charged)>=sum(max(0,L-c) for L in lives.values())
    counts['chains']+=1
print(dict(counts))
