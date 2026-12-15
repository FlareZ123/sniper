"""Independent exact regression for intrinsic gluing-block/tree recovery.
All words encode omitted ternary symbols, no grid enumeration needed.
"""
from itertools import product, combinations
from collections import defaultdict, Counter, deque
from random import Random

def line(): return [(0,), (1,), (2,)]
def cat(d):
    p=d-1
    return [(0,)+(0,)*p,(0,)+(1,)*p]+[(1,)+(1,)*i+(2,)+(0,)*(p-1-i) for i in range(p)]+[(2,)+(0,)*i+(2,)+(1,)*(p-1-i) for i in range(p)]
def simplex(): return [(a,b,(a+b)%3,(a+2*b)%3) for a,b in product(range(3),repeat=2)]

def recover(T):
    assert T and len(set(T)) == len(T)
    d=len(T[0]); n=len(T)
    assert all(len(w)==d and set(w)<=set(range(3)) for w in T)
    active=[i for i in range(d) if len({w[i] for w in T})>1]
    assert all(len({w[i] for w in T})==3 for i in active)
    cross={}; incompatible=defaultdict(set)
    for i,j in combinations(active,2):
        support={(w[i],w[j]) for w in T}
        opts=[(a,b) for a,b in product(range(3),repeat=2) if all(x==a or y==b for x,y in support)]
        assert len(opts)<=1
        if opts:
            cross[i,j]=opts[0]; cross[j,i]=opts[0][::-1]
        else:
            incompatible[i].add(j); incompatible[j].add(i)
    unseen=set(active); blocks=[]
    while unseen:
        i=min(unseen); B={i}; todo=[i]
        while todo:
            for j in incompatible[todo.pop()]-B:
                B.add(j);todo.append(j)
        assert all(j in incompatible[i] for i,j in combinations(B,2))
        unseen-=B; blocks.append(tuple(sorted(B)))
    projections=[tuple(tuple(w[i] for i in B) for w in T) for B in blocks]
    ports=[set(P) for P in projections]
    directions={}; edges=set(); edge_ports={}
    for u,v in combinations(range(len(blocks)),2):
        B,C=blocks[u],blocks[v]
        p=tuple(cross[i,C[0]][0] for i in B)
        q=tuple(cross[B[0],j][1] for j in C)
        assert all(cross[i,j]==(p[a],q[b]) for a,i in enumerate(B) for b,j in enumerate(C))
        assert p in ports[u] and q in ports[v]
        directions[u,v]=p;directions[v,u]=q
        assert all(x==p or y==q for x,y in zip(projections[u],projections[v]))
        adjacent=not any(x==p and y==q for x,y in zip(projections[u],projections[v]))
        if adjacent:
            edges.add((u,v));edge_ports[u,v]=p;edge_ports[v,u]=q
    # Independent betweenness test and complement test must agree.
    for u,v in combinations(range(len(blocks)),2):
        assert ((u,v) in edges) == all(directions[k,u]==directions[k,v] for k in range(len(blocks)) if k not in (u,v))
    assert len(edges)==len(blocks)-1
    for u,P in enumerate(projections):
        mult=Counter(P)
        used=[p for (i,j),p in edge_ports.items() if i==u]
        assert len(set(used))==len(used)
        assert set(used)=={p for p,c in mult.items() if c>=2}
    return blocks,ports,edges,edge_ports

def make_tree(rng, n):
    seeds=[rng.choice([line,lambda:cat(rng.randint(3,8)),simplex])() for _ in range(n)]
    avail=[list(V) for V in seeds]; neigh=[{} for _ in seeds]; edges=set()
    for v in range(1,n):
        u=rng.choice([u for u in range(v) if avail[u]])
        p=rng.choice(avail[u]);q=rng.choice(avail[v]);avail[u].remove(p);avail[v].remove(q)
        neigh[u][v]=p;neigh[v][u]=q;edges.add((u,v))
    offsets=[0]
    for V in seeds:offsets.append(offsets[-1]+len(V[0]))
    blocks=[tuple(range(offsets[i],offsets[i+1])) for i in range(n)]
    T=[]
    for home in range(n):
        toward={home:None}; todo=[home]
        while todo:
            u=todo.pop()
            for v in neigh[u]:
                if v not in toward:toward[v]=u;todo.append(v)
        for p in avail[home]:
            T.append(sum((p if v==home else neigh[v][toward[v]] for v in range(n)),()))
    # Scramble all coordinate and alphabet labels and add constant padding.
    d=offsets[-1]; h=rng.randint(0,3)
    pad=tuple(rng.randrange(3) for _ in range(h))
    perm=list(range(d+h));rng.shuffle(perm)
    inv={j:i for i,j in enumerate(perm)}
    syms=[]
    for _ in perm:
        s=list(range(3));rng.shuffle(s);syms.append(s)
    def trans(w):return tuple(syms[i][(w+pad)[j]] for i,j in enumerate(perm))
    Tp=[trans(w) for w in T];rng.shuffle(Tp)
    actual_blocks=[tuple(sorted(inv[j] for j in B)) for B in blocks]
    actual_edges={frozenset((actual_blocks[u],actual_blocks[v])) for u,v in edges}
    actual_port_sets=[];actual_port_edges={}
    for u,B in enumerate(blocks):
        def tport(p):
            return tuple(syms[i][p[perm[i]-offsets[u]]] for i in actual_blocks[u])
        actual_port_sets.append({tport(p) for p in seeds[u]})
        for v,p in neigh[u].items():actual_port_edges[actual_blocks[u],actual_blocks[v]]=tport(p)
    return Tp,actual_blocks,actual_edges,actual_port_sets,actual_port_edges

def main():
    rng=Random(13820261215); counts=Counter()
    for n in range(1,21):
        for rep in range(20):
            T,expected_blocks,expected_edges,expected_ports,expected_edge_ports=make_tree(rng,n)
            blocks,ports,edges,edge_ports=recover(T)
            assert set(blocks)==set(expected_blocks)
            assert {frozenset((blocks[u],blocks[v])) for u,v in edges}==expected_edges
            for u,B in enumerate(blocks): assert ports[u]==expected_ports[expected_blocks.index(B)]
            assert {(blocks[u],blocks[v]):p for (u,v),p in edge_ports.items()}==expected_edge_ports
            counts['trees']+=1;counts['blocks']+=n;counts['coordinates']+=sum(map(len,blocks));counts['words']+=len(T)
    print('PASS',dict(counts))
if __name__=='__main__':main()
