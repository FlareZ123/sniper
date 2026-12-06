"""Diagnostic for independent degree-four palette theorem. Requires networkx."""
from collections import deque
from math import gcd
from random import Random
import networkx as nx


def rank(xs):
    basis={}
    for x in xs:
        while x:
            j=x.bit_length()-1
            if j in basis: x ^= basis[j]
            else:
                basis[j]=x
                break
    return len(basis)


def solve_ones(xs):
    basis={}
    for x in xs:
        rhs=1
        while x:
            j=x.bit_length()-1
            if j in basis:
                y,b=basis[j]; x^=y; rhs^=b
            else:
                basis[j]=(x,rhs); break
        else:
            assert not rhs
    out=0
    for j in sorted(basis):
        x,b=basis[j]
        if ((x&out).bit_count()&1)!=b: out|=1<<j
    assert all((x&out).bit_count()%2==1 for x in xs)
    return out


def two_independent_sets(rows):
    groups=[set(),set()]
    for start in range(len(rows)):
        parent={start:None}; queue=deque([start]); end=None
        while queue and end is None:
            x=queue.popleft()
            for i,S in enumerate(groups):
                if x in S: continue
                if rank([rows[y] for y in S]+[rows[x]])>len(S):
                    end=(x,i); break
                for y in S:
                    if y not in parent and rank([rows[z] for z in S if z!=y]+[rows[x]])==len(S):
                        parent[y]=(x,i); queue.append(y)
        assert end is not None, (start,rows,groups)
        x,i=end
        groups[i].add(x)
        while parent[x] is not None:
            y,i=parent[x]
            groups[i].remove(x); groups[i].add(y); x=y
        assert all(rank(rows[y] for y in S)==len(S) for S in groups)
        assert not groups[0]&groups[1]
        assert len(groups[0])+len(groups[1])==start+1
    return groups


def admissible(G):
    return len(G)>=3 and nx.is_connected(G) and max(dict(G.degree()).values())<=4 and all(not(G.degree(u)==G.degree(v)==4) for u,v in G.edges)


def palette(G):
    es=list(G.edges); m=len(es); stars={v:0 for v in G}
    for i,(u,v) in enumerate(es):
        stars[u]|=1<<i; stars[v]|=1<<i
    F=[stars[u]^stars[v] for u,v in es if (G.degree(u)-G.degree(v))%2==0]
    rows=[1<<i for i in range(m)]+F
    P,Q=two_independent_sets(rows)
    x=solve_ones([rows[i] for i in P]); y=solve_ones([rows[i] for i in Q])
    cs=[((x>>i)&1)+2*((y>>i)&1) for i in range(m)]
    assert all(1<=c<=3 for c in cs)
    cnt={v:[0,0,0] for v in G}
    for (u,v),c in zip(es,cs): cnt[u][c-1]+=1; cnt[v][c-1]+=1
    leaf_bad=0
    for u,v in es:
        d=[a-b for a,b in zip(cnt[u],cnt[v])]
        assert any(z%2 for z in d)
        if gcd(*d)!=1:
            assert {G.degree(u),G.degree(v)}=={1,4}
            leaf_bad+=1
    return leaf_bad


def exhaustive_rank(G):
    es=list(G.edges); m=len(es); stars={v:0 for v in G}
    for i,(u,v) in enumerate(es):
        stars[u]|=1<<i; stars[v]|=1<<i
    F=[stars[u]^stars[v] for u,v in es if (G.degree(u)-G.degree(v))%2==0]
    count=0
    for j in range(1<<m):
        for c in range(1<<len(F)):
            rhs=c.bit_count()+j.bit_count()-m
            if rhs>0:
                assert 2*rank(F[i]&j for i in range(len(F)) if c>>i&1)>=rhs,(list(G.edges),j,c)
            count+=1
    return count


def random_graph(rng,n):
    # First obtain a random connected graph by adding a spanning tree with
    # degree cap and no adjacent degree-four vertices, then densify legally.
    G=nx.Graph(); G.add_nodes_from(range(n))
    def legal(u,v):
        if G.has_edge(u,v) or G.degree(u)>=4 or G.degree(v)>=4: return False
        if G.degree(u)==3 and (G.degree(v)==3 or any(G.degree(w)==4 for w in G[u])): return False
        if G.degree(v)==3 and any(G.degree(w)==4 for w in G[v]): return False
        return True
    for v in range(1,n):
        opts=[u for u in range(v) if legal(u,v)]
        if not opts: return None
        G.add_edge(rng.choice(opts),v)
    pairs=[(u,v) for u in range(n) for v in range(u+1,n)]; rng.shuffle(pairs)
    for u,v in pairs:
        if rng.random()<.8 and legal(u,v): G.add_edge(u,v)
    return G


def main():
    atlas=[G for G in nx.graph_atlas_g() if admissible(G)]
    atlas_hi=[G for G in atlas if max(dict(G.degree()).values())==4]
    total=0; leaf_bad=0; eligible=0
    for G in atlas_hi:
        total+=exhaustive_rank(G); b=palette(G); leaf_bad+=b
        if not any({G.degree(u),G.degree(v)}=={1,4} for u,v in G.edges):
            eligible+=1; assert b==0
    print('atlas high-degree graphs:',len(atlas_hi),'rank subset pairs:',total,'leaf-safe graphs:',eligible,'bad leaf edges (not claimed):',leaf_bad,flush=True)
    rng=Random(341206); ngraphs=0; leaf_safe=0; edges=0
    for n in range(8,41):
        for _ in range(12):
            G=random_graph(rng,n)
            if G is None: continue
            assert admissible(G)
            b=palette(G); ngraphs+=1; edges+=G.number_of_edges()
            if not any({G.degree(u),G.degree(v)}=={1,4} for u,v in G.edges):
                leaf_safe+=1; assert b==0
    print('random constructions:',ngraphs,'edges checked:',edges,'leaf-safe:',leaf_safe,flush=True)


# Full simultaneous theorem: augment the row list by one pair inequality
# per degree-four vertex with one or two leaf neighbors. Reduce the
# three-leaf case by deleting two leaves and padding with a repeated color.
def robust_palette(G, rng=None):
    assert admissible(G)
    H=G.copy(); padding=[]
    if len(G)==5 and any(G.degree(u)==4 and all(G.degree(v)==1 for v in G[u]) for u in G):
        return {frozenset(e):1+i//2 for i,e in enumerate(G.edges)}
    for u in G:
        if G.degree(u)!=4: continue
        leaves=[v for v in G[u] if G.degree(v)==1]
        if len(leaves)==3:
            v=next(v for v in G[u] if G.degree(v)>1)
            padding.append((u,v,leaves[1:])); H.remove_nodes_from(leaves[1:])
    es=list(H.edges); m=len(es); stars={v:0 for v in H}
    ids={frozenset(e):i for i,e in enumerate(es)}
    for i,(u,v) in enumerate(es):
        stars[u]|=1<<i; stars[v]|=1<<i
    F=[stars[u]^stars[v] for u,v in es if (H.degree(u)-H.degree(v))%2==0]
    P=[]
    for u in H:
        if H.degree(u)!=4: continue
        if not any(H.degree(v)==1 for v in H[u]): continue
        others=[v for v in H[u] if H.degree(v)>1]
        if rng: rng.shuffle(others)
        assert len(others)>=2
        a,b=others[:2]
        P.append((1<<ids[frozenset((u,a))])^(1<<ids[frozenset((u,b))]))
    rows=[1<<i for i in range(m)]+F+P
    if max(dict(H.degree()).values())<=3 and 2*len(H)-m<4:
        # Prior subcubic theorem: only six dense isomorphism types, m<=9.
        from itertools import product
        for trial in product(range(1,4),repeat=m):
            cs=dict(zip(map(frozenset,es),trial))
            try: verify_robust(H,cs)
            except AssertionError: continue
            break
        else: raise AssertionError('subcubic finite base')
    else:
        P0,Q=two_independent_sets(rows)
        x=solve_ones([rows[i] for i in P0]); y=solve_ones([rows[i] for i in Q])
        cs={frozenset(e):((x>>i)&1)+2*((y>>i)&1) for i,e in enumerate(es)}
    assert all(1<=c<=3 for c in cs.values())
    for u,v,ls in padding:
        c=1+(cs[frozenset((u,v))]%3)
        for l in ls: cs[frozenset((u,l))]=c
    return cs


def verify_robust(G,cs):
    cnt={v:[0,0,0] for v in G}
    assert len(cs)==G.number_of_edges()
    for u,v in G.edges:
        c=cs[frozenset((u,v))]; assert 1<=c<=3
        cnt[u][c-1]+=1; cnt[v][c-1]+=1
    for u,v in G.edges:
        assert gcd(*(a-b for a,b in zip(cnt[u],cnt[v])))==1,(list(G.edges),cs,u,v)


def leaf_rich(rng,n):
    # Start with a connected subcubic graph and attach private leaves to
    # an independent subset of its vertices of degree 1, 2 or 3.
    G=nx.Graph(); G.add_nodes_from(range(n))
    for v in range(1,n):
        u=rng.choice([w for w in range(v) if G.degree(w)<3]); G.add_edge(u,v)
    pairs=[(u,v) for u in range(n) for v in range(u+1,n)]; rng.shuffle(pairs)
    for u,v in pairs:
        if not G.has_edge(u,v) and G.degree(u)<3 and G.degree(v)<3 and rng.random()<.3: G.add_edge(u,v)
    vertices=list(G); rng.shuffle(vertices); high=set(); k=n
    for u in vertices:
        if any(v in high for v in G[u]) or rng.random()>.7: continue
        high.add(u)
        for _ in range(4-G.degree(u)):
            G.add_edge(u,k); k+=1
    return G


def full_test():
    rng=Random(341207); atlas=0; leaf_cases=0; edges=0
    for G in nx.graph_atlas_g():
        if not admissible(G): continue
        verify_robust(G,robust_palette(G,rng)); atlas+=1; edges+=G.number_of_edges()
        leaf_cases+=any({G.degree(u),G.degree(v)}=={1,4} for u,v in G.edges)
    print('full atlas constructions:',atlas,'with 4-1:',leaf_cases,'edges:',edges,flush=True)
    count=0; edges=0; hs=0; pads=0
    for n in range(3,41):
        for _ in range(20):
            G=leaf_rich(rng,n); assert admissible(G)
            verify_robust(G,robust_palette(G,rng)); count+=1; edges+=G.number_of_edges()
            hs+=sum(G.degree(u)==4 and any(G.degree(v)==1 for v in G[u]) for u in G)
            pads+=sum(G.degree(u)==4 and sum(G.degree(v)==1 for v in G[u])==3 for u in G)
    print('leaf-rich constructions:',count,'edges:',edges,'high vertices with leaf:',hs,'three-leaf padding sites:',pads,flush=True)

if __name__=='__main__':
    main()
    full_test()
