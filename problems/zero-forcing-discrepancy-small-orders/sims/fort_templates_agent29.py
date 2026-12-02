"""Finite private-fort trigraph templates for the co-upper zero forcing number.
Python 3.10+; NetworkX required only for --atlas diagnostics.
Usage: python fort_templates_agent29.py --list 3 > templates3.json
       python fort_templates_agent29.py --atlas
"""
from itertools import combinations, permutations
from functools import lru_cache
import argparse,json,random

def cores(j):
    E=list(combinations(range(j),2))
    for mask in range(1<<len(E)):
        adj=[0]*j
        for i,(u,v) in enumerate(E):
            if mask>>i&1:adj[u]|=1<<v;adj[v]|=1<<u
        yield tuple(adj)

def types(core):
    j=len(core)
    # Isolates added separately. In a valid realization each other S and A is nonempty.
    return [(S,A) for S in range(1,1<<j) for A in range(1,1<<j)
            if all((core[w]&A).bit_count()+(S>>w&1)!=1
                   for w in range(j) if not(A>>w&1))]

def allowed(t,u):
    S,A=t;R,B=u
    x=(S&B).bit_count();y=(R&A).bit_count()
    return tuple(e for e in (0,1) if x+e!=1 and y+e!=1)

def requirements(core):
    return tuple(i for i in range(len(core))
                 if not any((core[h]&~((1<<i)-1))==1<<i for h in range(i)))

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

def max_cliques(adj):
    """Bron-Kerbosch with pivot, exact maximal cliques of bitset graph."""
    def visit(R,P,X):
        if not(P|X):yield tuple(bits(R));return
        pivot=max(bits(P|X),key=lambda u:(P&adj[u]).bit_count())
        for v in bits(P&~adj[pivot]):
            b=1<<v
            yield from visit(R|b,P&adj[v],X&adj[v]);P^=b;X|=b
    yield from visit(0,(1<<len(adj))-1,0)

@lru_cache(None)
def templates(core):
    T=types(core);adj=[0]*len(T)
    for i,k in combinations(range(len(T)),2):
        if allowed(T[i],T[k]):adj[i]|=1<<k;adj[k]|=1<<i
    req=requirements(core)
    return tuple(sorted(tuple(T[i] for i in I) for I in max_cliques(adj)
                        if all(any(T[i][0].bit_length()==h+1 for i in I) for h in req)))

def realize(core,K,counts,rng):
    """Produce adjacency bit masks and marked core W=0,...,j-1."""
    j=len(core);labels=list(range(j))
    for t,c in zip(K,counts):labels.extend([t]*c)
    a=[0]*len(labels)
    def edge(u,v):a[u]|=1<<v;a[v]|=1<<u
    for u,v in combinations(range(len(labels)),2):
        if v<j:e=core[u]>>v&1
        elif u<j:e=labels[v][0]>>u&1
        else:e=rng.choice(allowed(labels[u],labels[v]))
        if e:edge(u,v)
    return a

def feasible(a,W):
    """Independent greedy ordinary forcing."""
    while W:
        hit=0
        for v,N in enumerate(a):
            if W>>v&1:continue
            x=N&W
            if x and x&(x-1)==0:hit|=x
        if not hit:return False
        W^=hit
    return True

def template_match(a,ordered):
    j=len(ordered);W=set(ordered);B=[v for v in range(len(a)) if v not in W]
    core=tuple(sum(((a[u]>>v)&1)<<i for i,v in enumerate(ordered)) for u in ordered)
    S={v:sum(((a[v]>>u)&1)<<i for i,u in enumerate(ordered)) for v in B}
    if any(not a[u] for u in ordered):return False
    if any(S[v]==0 and a[v] for v in B):return False
    B=[v for v in B if S[v]]
    req=requirements(core)
    if not all(any(S[v].bit_length()==i+1 for v in B) for i in req):return False
    T=types(core);chosen=set()
    for v in B:
        A=next((A for R,A in T if R==S[v] and
                all((S[u]&A).bit_count()+(a[u]>>v&1)!=1 for u in B if u!=v)),None)
        if A is None:return False
        chosen.add((S[v],A))
    # Explicit lookup in maximal-template catalog, not just local conditions.
    return any(chosen.issubset(K) for K in templates(core))

def diagnostics():
    import networkx as nx
    rng=random.Random(2903);generated=0;atlas_masks=0;matched=0
    for j in range(1,4):
        total=0
        for core in cores(j):
            Klist=templates(core);total+=len(Klist)
            for K in Klist:
                for _ in range(4):
                    counts=[rng.randrange(4) for t in K]
                    for i in requirements(core):
                        inds=[h for h,t in enumerate(K) if t[0].bit_length()==i+1]
                        if not any(counts[h] for h in inds):counts[rng.choice(inds)]=1
                    a=realize(core,K,counts,rng);W=(1<<j)-1
                    assert feasible(a,W)
                    assert not any(feasible(a,W|1<<v) for v in range(j,len(a)))
                    generated+=1
        print('ordered core size',j,'maximal templates',total)
    for G in nx.graph_atlas_g():
        n=len(G)
        a=[sum(1<<v for v in G[u]) for u in range(n)]
        F=[feasible(a,w) for w in range(1<<n)]
        for j in range(min(n,3)+1):
            for W in combinations(range(n),j):
                w=sum(1<<v for v in W)
                truth=F[w] and not any(F[w|1<<v] for v in range(n) if not(w>>v&1))
                pred=not any(a) if j==0 else any(template_match(a,order) for order in permutations(W))
                assert truth==pred,(G.edges(),W,truth,pred)
                atlas_masks+=1;matched+=truth
    print('random template realizations',generated,'PASS')
    print('Atlas marked white sets',atlas_masks,'maximal',matched,'PASS')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--list',type=int);parser.add_argument('--atlas',action='store_true');args=parser.parse_args()
    if args.list is not None:
        j=args.list
        print(json.dumps([{'core':C,'required_indices_zero_based':requirements(C),'type_cliques':templates(C)} for C in cores(j)],indent=2))
    if args.atlas:diagnostics()
