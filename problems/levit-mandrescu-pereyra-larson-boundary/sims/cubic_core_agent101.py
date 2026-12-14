"""Exact local checks and explicit optimum/avoidance witnesses for cubic-core reduction.
Requires NetworkX. Does not use optimization of the transformed graph to prove
optimality: the all-order score bound in the manuscript gives that certificate.
"""
import itertools
from random import Random
import networkx as nx

PRIM = [(0,3),(0,4),(1,4),(1,5),(2,5),(2,3),(3,6),(4,7),(5,8),(6,7),(7,8),(8,6)]
CAP = [(0,2),(0,3),(1,2),(1,3),(2,3),(0,4),(1,4)]


def independent(G,S):
    return all(not(u in S and v in S) for u,v in G.edges)


def optsets(n,edges):
    G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(edges)
    best=-1;ans=[]
    for mask in range(1<<n):
        if mask.bit_count()<best:continue
        S={i for i in range(n) if mask>>i&1}
        if not independent(G,S):continue
        if len(S)>best:best=len(S);ans=[]
        ans.append(S)
    return best,ans


def local_choices():
    out={p:[] for p in range(8)}
    for m in range(512):
        S={i for i in range(9) if m>>i&1}
        if any(u in S and v in S for u,v in PRIM):continue
        p=m&7
        assert len(S)<=3+(p==7)
        if len(S)==3+(p==7):out[p].append(S)
    assert all(out.values())
    assert not set.intersection(*out[0])
    k,cap=optsets(5,CAP)
    assert k==2 and not set.intersection(*cap)
    return out,cap

LOCAL,CAPS=local_choices()


def twins(G,anchor):
    groups={v:[(v,0)] if v==anchor else [(v,0),(v,1)] for v in G}
    H=nx.Graph();H.add_nodes_from(itertools.chain.from_iterable(groups.values()))
    for grp in groups.values():H.add_edges_from(itertools.combinations(grp,2))
    for u,v in G.edges:H.add_edges_from(itertools.product(groups[u],groups[v]))
    return H,groups


def chain_graph(H):
    K=nx.Graph(); ports={};chains={};cap_for={}
    baseline=0
    for u in H:
        nbr_groups={}
        for v in sorted(H[u]):nbr_groups.setdefault(v[0],[]).append(v)
        order=[x[0] for x in nbr_groups.values()]+[x[1] for x in nbr_groups.values() if len(x)==2]
        d=len(order);k=d-2;assert k>=1
        free=[]
        for i in range(k):
            K.add_edges_from(((u,'p',i,a),(u,'p',i,b)) for a,b in PRIM)
            free.extend((u,'p',i,j) for j in range(3) if not(j==0 and i>0) and not(j==2 and i<k-1))
        assert len(free)==d
        for i in range(k-1):
            z=(u,'z',i,0)
            K.add_edge((u,'p',i,2),z);K.add_edge(z,(u,'p',i+1,0))
            cap=[(u,'c',i,j) for j in range(5)]
            K.add_edges_from((cap[a],cap[b]) for a,b in CAP)
            K.add_edge(z,cap[4]);cap_for[z]=cap
        ports[u]=dict(zip(order,free));chains[u]=(k,order,free)
        baseline+=3*k+3*(k-1) # one connector and two cap vertices per link
    for u,v in H.edges:K.add_edge(ports[u][v],ports[v][u])
    assert nx.is_connected(K) and not nx.is_bipartite(K) and all(d==3 for _,d in K.degree)
    return K,chains,cap_for,baseline


def representatives(Gmax,groups,avoid):
    chosen=set()
    for v in Gmax:
        candidates=[u for u in groups[v] if u not in avoid]
        if not candidates:return None
        chosen.add(candidates[0])
    return chosen


def make_witness(K,chains,cap_for,X,exception=None,omit=None):
    """Use full chains for X, empty port patterns elsewhere, except one cut side."""
    S=set()
    for u,(k,order,free) in chains.items():
        active=set(range(k)) if u in X else set()
        if exception and exception[0]==u:active=set(exception[1])
        for i in range(k):
            opts=LOCAL[7 if i in active else 0]
            local=next(a for a in opts if omit not in {(u,'p',i,j) for j in a})
            S.update((u,'p',i,j) for j in local)
        for i in range(k-1):
            z=(u,'z',i,0)
            if i not in active and i+1 not in active:S.add(z)
            cap=cap_for[z]
            loc=next(a for a in CAPS if (z not in S or 4 not in a) and omit not in {cap[j] for j in a})
            S.update(cap[j] for j in loc)
    assert independent(K,S)
    if omit is not None:assert omit not in S
    return S


def check(G,anchor):
    n=len(G);alpha,GM=optsets(n,list(G.edges))
    forced=all(anchor in A for A in GM)
    H,groups=twins(G,anchor)
    K,chains,cap_for,base=chain_graph(H)
    target=base+alpha
    X=representatives(GM[0],groups,set())
    assert len(make_witness(K,chains,cap_for,X))==target
    if forced:return len(K),True,1
    count=1
    # For every target vertex, construct an actual optimum avoiding it.
    for omit in K:
        u,kind,i,j=omit
        if kind=='p':
            X=next(X for A in GM if (X:=representatives(A,groups,{u})) is not None)
            S=make_witness(K,chains,cap_for,X,omit=omit)
        else:
            # Both a connector and any vertex in its cap can be omitted by
            # an optimum avoiding the connector. If u is possible, full mode.
            if any(u[0] in A for A in GM):
                A=next(A for A in GM if u[0] in A)
                X=representatives(A,groups,set())
                if u not in X:X.remove(next(v for v in X if v[0]==u[0]));X.add(u)
                S=make_witness(K,chains,cap_for,X,omit=omit)
            else:
                k,order,free=chains[u]
                # Cut after node i. At least one side uses no more than one
                # representative of each twin group.
                sides=[set(range(i+1)),set(range(i+1,k))]
                opts=[]
                for side in sides:
                    avoid={v for v,p in zip(order,free) if p[2] in side}
                    if len({v[0] for v in avoid})==len(avoid):opts.append((side,avoid))
                assert opts
                side,avoid=opts[0]
                A=next(A for A in GM if anchor not in A)
                X=representatives(A,groups,avoid)
                assert X is not None and u not in X
                S=make_witness(K,chains,cap_for,X,(u,side),omit)
        assert len(S)==target
        count+=1
    return len(K),False,count


def main():
    rng=Random(101)
    graphs=[G for G in nx.graph_atlas_g() if len(G)>0 and all(d==3 for _,d in G.degree) and nx.is_connected(G)]
    for n in [8,10,12,14]:
        for _ in range(4):
            G=nx.random_regular_graph(3,n,seed=rng.randrange(1<<30))
            if nx.is_connected(G):graphs.append(G)
    yes=no=vertices=witnesses=0
    for G in graphs:
        # Include every distinct anchor status; one representative per status.
        _,GM=optsets(len(G),list(G.edges))
        core=set.intersection(*GM);corona=set.union(*GM)
        for kind in [core,corona-core,set(G)-corona]:
            if kind:
                nv,forced,nw=check(G,min(kind));vertices+=nv;witnesses+=nw
                yes+=forced;no+=not forced
    print(f'PASS {yes} forced-anchor and {no} empty-core instances; {vertices} transformed cubic vertices; {witnesses} explicit optimum witnesses; seed=101')
    B=nx.heawood_graph();a,b=next(iter(B.edges));B.remove_edge(a,b);r=len(B);B.add_edge(a,r);B.add_edge(r,b)
    alpha,ma=optsets(len(B),list(B.edges))
    assert alpha==7 and not set.intersection(*ma) and any(r not in S for S in ma)
    print('PASS high-girth Heawood cap: alpha=7, empty core, root optional')

if __name__=='__main__':main()
