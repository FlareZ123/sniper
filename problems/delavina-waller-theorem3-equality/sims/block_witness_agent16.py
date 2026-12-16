#!/usr/bin/env python3
"""Independent exact diagnostics for block recognition and chordal witness trees.

NetworkX is used only for graph operations and atlas generation.  Direct
invariants are enumerated by bit masks.  No finite diagnostic is a proof
premise.  Run with Python 3 and networkx.
"""
from itertools import combinations, product
from functools import lru_cache
import random
import networkx as nx


def invariants(g):
    n = len(g)
    g = nx.convert_node_labels_to_integers(g)
    nbr = [sum(1 << v for v in g[u]) for u in range(n)]
    full = (1 << n) - 1
    def independent(s):
        x = s
        while x:
            b = x & -x; x ^= b
            if nbr[b.bit_length()-1] & x:
                return False
        return True
    def bipartite(s):
        left = s; color = [-1]*n
        while left:
            b = left & -left; v = b.bit_length()-1
            color[v] = 0; todo = [v]; left ^= b
            while todo:
                u = todo.pop(); x = nbr[u] & s
                while x:
                    b = x & -x; x ^= b; w = b.bit_length()-1
                    if color[w] < 0:
                        color[w] = 1-color[u]; todo.append(w); left &= ~b
                    elif color[w] == color[u]:
                        return False
        return True
    def cds(s):
        if not s: return False
        todo = s & -s; seen = todo; dom = s
        while todo:
            b = todo & -todo; todo ^= b; u = b.bit_length()-1
            dom |= nbr[u]
            new = nbr[u] & s & ~seen
            seen |= new; todo |= new
        return seen == s and dom == full
    alpha = bmax = 0; gamma = n
    # Independent exhaustive enumeration; optimize only by current bound.
    for s in range(1, full+1):
        k = s.bit_count()
        if k > alpha and independent(s): alpha = k
        if k > bmax and bipartite(s): bmax = k
        if k < gamma and cds(s): gamma = k
    return alpha, bmax, n-gamma


def structural_partition(g, A):
    A = set(A); B = set(g)-A
    if not B or any(v in A for u in A for v in g[u]): return None
    cuts = set(nx.articulation_points(g))
    if not B <= cuts: return None
    C = [tuple(sorted(c)) for c in nx.connected_components(g.subgraph(B))]
    if any(g.subgraph(c).number_of_edges() != len(c)*(len(c)-1)//2 for c in C): return None
    ci = {v:i for i,c in enumerate(C) for v in c}
    support = {a: set(ci[v] for v in g[a]) for a in A}
    if any(not 1 <= len(s) <= 2 for s in support.values()): return None
    Q = nx.MultiGraph(); Q.add_nodes_from(range(len(C)))
    for a,s in support.items():
        if len(s)==2:
            i,j = sorted(s); Q.add_edge(i,j,key=a)
    assert nx.is_connected(Q)
    return C,ci,support,Q


def candidate_partition(g):
    cuts = set(nx.articulation_points(g)); U = set(g)-cuts
    if any(v in U for u in U for v in g[u]): return None
    h = g.subgraph(cuts).copy(); order=[]
    while h:
        v = next((v for v in h if all(h.has_edge(x,y) for x,y in combinations(h[v],2))),None)
        if v is None: return None
        order.append(v); h.remove_node(v)
    avail=cuts-{v for u in U for v in g[u]}; A=set(U)
    for v in order:
        if v in avail:
            A.add(v); avail.discard(v); avail.difference_update(g[v])
    return A if structural_partition(g,A) is not None else None


def witness_data(g,A):
    C,ci,support,Q=structural_partition(g,A)
    assert Q.number_of_edges() == len(C)-1
    tree=nx.Graph(Q)
    conn={frozenset((i,j)):a for i,j,a in Q.edges(keys=True)}
    pairs=[list(combinations(c,2)) for c in C]
    W=[{p:set(g[p[0]]) & set(g[p[1]]) & A for p in P} for P in pairs]
    return C,support,tree,conn,pairs,W


def witness_core(g,A):
    C,support,Q,conn,pairs,W=witness_data(g,A)
    alive=[{p for p in P if all(len(support[a])==2 for a in W[i][p])} for i,P in enumerate(pairs)]
    while True:
        kill=[]
        for i,P in enumerate(alive):
            for p in P:
                for a in W[i][p]:
                    j=next(iter(support[a]-{i}))
                    if not any(a in W[j][q] for q in alive[j]):
                        kill.append((i,p)); break
        if not kill: break
        for i,p in kill: alive[i].discard(p)
    return alive


def tree_score(g,A):
    C,support,Q,conn,pairs,W=witness_data(g,A)
    def visit(i,parent):
        child = [(j,visit(j,i)) for j in Q[i] if j!=parent]
        base=0; delta={}
        for j,(no,yes) in child:
            val=max(no,yes); base+=val
            delta[conn[frozenset((i,j))]]=max(no,yes+1)-val
        rows={None:base}
        for p in pairs[i]:
            rows[p]=1-len(W[i][p])+base+sum(delta.get(a,0) for a in W[i][p])
        if parent is None: return max(rows.values())
        a=conn[frozenset((i,parent))]
        return (max(v for p,v in rows.items() if p is None or a not in W[i][p]),
                max((v for p,v in rows.items() if p is not None and a in W[i][p]),default=-10**9))
    return visit(0,None)


def brute_pair_score(g,A):
    C,support,Q,conn,pairs,W=witness_data(g,A)
    score=packing=0
    for choices in product(*[[None]+P for P in pairs]):
        T={i for i,p in enumerate(choices) if p is not None}
        witness=set().union(*(W[i][choices[i]] for i in T)) if T else set()
        score=max(score,len(T)-len(witness))
        F=nx.Graph(); F.add_nodes_from(T)
        for i,j in Q.edges:
            a=conn[frozenset((i,j))]
            if i in T and j in T and a in W[i][choices[i]] and a in W[j][choices[j]]: F.add_edge(i,j)
        closed=0; decomposition=0
        for comp in nx.connected_components(F):
            ww=set().union(*(W[i][choices[i]] for i in comp))
            u=len(ww)-(len(comp)-1)
            decomposition+=1-u
            closed+=u==0
        assert decomposition==len(T)-len(witness)
        packing=max(packing,closed)
    assert score==packing
    return score


# Local resource state: (0=A or 1=B, components met or BB-active, representative use).
STATES=((0,1,0),(0,1,1),(0,2,0),(0,2,1),(1,0,0),(1,1,0))


def block_class(h):
    if nx.is_bipartite(h): return 'bip'
    if len(h)>=5 and all(d==2 for _,d in h.degree()): return 'odd'
    # Complete split, including complete clique (one A to be chosen).
    u={v for v,d in h.degree() if d==len(h)-1}
    if len(u)==len(h): return 'clique'
    if len(u)>=2 and all(h.degree(v)==len(u) for v in set(h)-u): return 'split'
    return 'other'


def in_promised_class(g):
    for C in nx.biconnected_components(g):
        h=g.subgraph(C)
        if nx.is_bipartite(h) or (len(h)>=5 and all(d==2 for _,d in h.degree())): continue
        co=nx.complement(h)
        if not all(co.subgraph(c).number_of_edges()==len(c)*(len(c)-1)//2 for c in nx.connected_components(co)): return False
    return True


def block_recognition(g):
    cuts=set(nx.articulation_points(g)); blocks=[g.subgraph(c).copy() for c in nx.biconnected_components(g)]
    cls=[block_class(h) for h in blocks]
    if 'other' in cls: return False
    inc={v:[] for v in g}
    for i,h in enumerate(blocks):
        for v in h: inc[v].append(i)
    if any(cls[i]=='odd' and any(sum(cls[j]!='bip' for j in inc[v])>1 for v in blocks[i]) for i in range(len(blocks))): return False
    # All local block feasibility tests are O(size of block).
    def block_feasible(i,dom):
        h=blocks[i]; typ=cls[i]
        if typ=='bip':
            col=nx.bipartite.color(h)
            return any(all(((0,h.degree(v),0) if col[v]==flip else (1,0,0)) in dom[v] for v in h) for flip in [0,1])
        if typ=='odd':
            A=set(h)-cuts; B=set(h)&cuts
            if any(u in A and v in A for u,v in h.edges): return False
            bb=[(u,v) for u,v in h.edges if u in B and v in B]
            if len(bb)!=1: return False
            active=set(bb[0])
            return all(((0,2,0) if v in A else (1,int(v in active),0)) in dom[v] for v in h)
        if typ=='clique':
            choices=[((1,1,0),(0,1,1),dom[v]) for v in h]
        else:
            B={v for v,d in h.degree() if d==len(h)-1}
            if any((1,1,0) not in dom[v] for v in B): return False
            choices=[((0,1,0),(0,1,1),dom[v]) for v in h if v not in B]
        possible={0}
        for no,yes,allowed in choices:
            possible={k+d for k in possible for d,s in [(0,no),(1,yes)] if s in allowed and k+d<=1}
        return 1 in possible
    def block(i,parent):
        dom={v:vertex(v,i) for v in blocks[i] if v!=parent}
        out=set()
        for s in STATES:
            dom[parent]={s}
            if block_feasible(i,dom): out.add(s)
        return out
    def vertex(v,parent):
        rows={(0,0,0)} | ({(1,0,0)} if v in cuts else set())
        for i in inc[v]:
            if i==parent: continue
            child=block(i,v)
            rows={(a,r+s,w+t) for a,r,w in rows for b,s,t in child if a==b and r+s<=(2 if a==0 else 1) and w+t<=(1 if a==0 else 0)}
        if parent is None: return bool(rows)
        return {s for s in STATES if any(a==s[0] and r+s[1]<=(2 if a==0 else 1) and w+s[2]<=(1 if a==0 else 0) for a,r,w in rows)}
    return vertex(next(iter(g)),None)


def block_tau_formula(g,A):
    """For a structural partition with local tightness and odd disjointness.
    Return exact tau, number of closed components, or None outside hypotheses.
    """
    part=structural_partition(g,A)
    if part is None: return None
    C,ci,support,Q=part
    blocks=[g.subgraph(c) for c in nx.biconnected_components(g)]
    As=[]; cost=0; odds=[]; nonbip=[]
    for h in blocks:
        typ=block_class(h); B=set(h)-A
        ex=len(B)-nx.number_connected_components(h.subgraph(B))
        if typ=='bip':
            if ex!=0: return None
        elif typ=='odd':
            if ex!=1: return None
            cost+=1; odds.append(set(h)); nonbip.append(set(h))
        elif typ in ('clique','split'):
            if typ=='clique': expected=len(h)-2
            else: expected=sum(d==len(h)-1 for _,d in h.degree())-1
            if ex!=expected: return None
            cost+=expected; As.append(set(h)&A); nonbip.append(set(h))
        else: return None
    if any(sum(v in h for h in nonbip)>1 for H in odds for v in H): return None
    F=nx.Graph(); F.add_nodes_from(range(len(As)))
    for i,j in combinations(range(len(As)),2):
        shared=As[i]&As[j]
        assert len(shared)<=1
        if shared: F.add_edge(i,j)
    assert not F or nx.is_forest(F)
    closed=sum(all(len(As[i])==F.degree(i) for i in comp) for comp in nx.connected_components(F))
    deficiency=max((len(T)-len(set().union(*(As[i] for i in T))) for r in range(len(As)+1) for T in combinations(range(len(As)),r)),default=0)
    assert closed==deficiency
    assert cost==len(g)-len(A)-len(C)
    return cost-closed,closed


def glue(g,h,root):
    mapping={0:root}; k=max(g,default=-1)+1
    for v in h:
        if v!=0: mapping[v]=k; k+=1
    g.add_edges_from((mapping[u],mapping[v]) for u,v in h.edges)


def split_block(t,p):
    h=nx.complete_graph(t+p)
    h.remove_edges_from(combinations(range(t,t+p),2))
    return h


def random_blocks(rng,limit):
    g=nx.Graph(); g.add_node(0)
    while len(g)<limit:
        kind=rng.randrange(6)
        h=[nx.path_graph(2),nx.cycle_graph(4),nx.cycle_graph(5),nx.complete_bipartite_graph(2,3),split_block(2,2),nx.complete_graph(3)][kind]
        if len(g)+len(h)-1>limit: h=nx.path_graph(2)
        glue(g,h,rng.choice(list(g)))
        if len(g)>=3 and rng.random()<0.3: break
    return g


def random_quotient_tree(rng,k):
    C=[]; g=nx.Graph(); A=set(); nextv=0
    for i in range(k):
        c=list(range(nextv,nextv+rng.randint(1,3))); nextv+=len(c); C.append(c)
        g.add_nodes_from(c); g.add_edges_from(combinations(c,2))
    def add(N):
        nonlocal nextv
        a=nextv; nextv+=1; A.add(a); g.add_edges_from((a,v) for v in N)
    for c in C:
        for v in c: add([v])
        for _ in range(rng.randrange(3)):
            add(rng.sample(c,rng.randint(1,len(c))))
    for i in range(1,k):
        j=rng.randrange(i)
        add(rng.sample(C[i],rng.randint(1,len(C[i])))+rng.sample(C[j],rng.randint(1,len(C[j]))))
    if len(g)<3: add([C[0][0]])
    return g,A


def overlap_example(open_component):
    # Two split blocks meet at a shared A vertex 0; all B have private leaves.
    g=nx.Graph(); g.add_node(0)
    # First block triangle on A0 and B1,B2.
    g.add_edges_from([(0,1),(0,2),(1,2)])
    # Second triangle, or book with a free A5.
    g.add_edges_from([(0,3),(0,4),(3,4)])
    A={0}; B={1,2,3,4}
    if open_component: g.add_edges_from([(5,3),(5,4)]); A.add(5)
    for v in B:
        a=max(g)+1; g.add_edge(v,a); A.add(a)
    return g,A


def main():
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=3 and nx.is_connected(g)]
    nc=ne=nb=nbe=0
    for g in atlas:
        a,b,L=invariants(g); eq=L==2*a-b+1
        if nx.is_chordal(g):
            nc+=1; ne+=eq
            A=candidate_partition(g)
            pred=False
            if A is not None:
                q=structural_partition(g,A)[-1]; assert q.number_of_edges()==len(q)-1
                val=tree_score(g,A); assert val==brute_pair_score(g,A)==b-len(A)-len(q)
                pred=not any(witness_core(g,A)); assert pred==(val==0)
            assert pred==eq,(g.edges,A,pred,eq)
        if in_promised_class(g):
            nb+=1; nbe+=eq
            assert block_recognition(g)==eq,(g.edges,eq)
            A=candidate_partition(g)
            if A is not None:
                z=block_tau_formula(g,A)
                if z is not None: assert z[0]==len(g)-b,(g.edges,A,z,b)
    print('atlas:',len(atlas),'chordal',nc,'equality',ne,'promised-block',nb,'equality',nbe)
    rng=random.Random(16122026)
    count=pos=0
    for _ in range(500):
        g=random_blocks(rng,rng.randint(3,12))
        assert in_promised_class(g)
        a,b,L=invariants(g); eq=L==2*a-b+1
        assert block_recognition(g)==eq,(g.edges,eq)
        A=candidate_partition(g)
        if A is not None:
            z=block_tau_formula(g,A)
            if z is not None: assert z[0]==len(g)-b
        count+=1; pos+=eq
    print('random promised blocks:',count,'equality',pos)
    for op in [False,True]:
        g,A=overlap_example(op); a,b,L=invariants(g); z=block_tau_formula(g,A)
        assert z==(2-int(not op),int(not op))
        assert len(g)-b==z[0] and (L==2*a-b+1)==op and block_recognition(g)==op
    print('open/closed split-overlap controls PASS')
    count=pos=0
    for _ in range(350):
        g,A=random_quotient_tree(rng,rng.randint(1,5)); assert nx.is_chordal(g)
        score=tree_score(g,A); assert score==brute_pair_score(g,A)
        assert (score==0)==(not any(witness_core(g,A)))
        if len(g)<=12:
            a,b,L=invariants(g)
            assert a==len(A) and b==len(A)+len(structural_partition(g,A)[-1])+score
            assert (L==2*a-b+1)==(score==0)
        count+=1; pos+=score==0
    print('random chordal quotient trees:',count,'zero score',pos)
    # Cycle quotient (parallel connectors and simple cycles) must create induced holes.
    for k in range(2,8):
        g=nx.Graph(); g.add_nodes_from(range(k)); A=set()
        for i in range(k):
            a=k+i; A.add(a); g.add_edges_from([(a,i),(a,(i+1)%k)])
        for v in range(k):
            a=2*k+v; A.add(a); g.add_edge(a,v)
        assert structural_partition(g,A) is not None and not nx.is_chordal(g)
    print('quotient-cycle negative controls PASS')
    print('PASS')

if __name__=='__main__': main()
