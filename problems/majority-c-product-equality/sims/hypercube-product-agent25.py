#!/usr/bin/env python3
"""Independent exact tests for the hypercube-factor majority C-coloring formula.
Requires networkx. Run python hypercube-product-agent25.py.
"""
from functools import lru_cache
from itertools import combinations
from fractions import Fraction
from collections import Counter
import networkx as nx


def partition(G, k=0, star=False):
    """Exhaustive subset DP; k=0 gives ordinary majority C-number.
    k>=1 uses the weighted cube-factor formula. star=True tests strong stars.
    """
    G=nx.convert_node_labels_to_integers(G)
    n=len(G)
    N=[sum(1<<j for j in G[i]) for i in range(n)]
    d=[x.bit_count() for x in N]
    q=[(x+k+1)//2 for x in d]
    by=[[] for i in range(n)]
    for mask in range(1,1<<n):
        x=mask
        r=0
        while x:
            b=x&-x; i=b.bit_length()-1
            r=max(r,q[i]-(N[i]&mask).bit_count())
            if r>k: break
            x-=b
        else:
            if star:
                # Explicit test of induced star and degree-3 center condition.
                vs=[i for i in range(n) if mask>>i&1]
                if len(vs)<2 or not any(all((N[j]&mask)==1<<c for j in vs if j!=c)
                                        and (N[c]&mask).bit_count()==len(vs)-1 for c in vs):
                    continue
            by[(mask&-mask).bit_length()-1].append((mask,1<<(k-r)))
    @lru_cache(None)
    def f(mask):
        if not mask:return 0
        best=-10**9
        for s,w in by[(mask&-mask).bit_length()-1]:
            if s&mask==s:best=max(best,w+f(mask^s))
        return best
    return f((1<<n)-1)


def cube(k):
    return nx.hypercube_graph(k) if k else nx.empty_graph(1)


def packing(H):
    H=nx.convert_node_labels_to_integers(H)
    n=len(H); N=[sum(1<<j for j in H[i]) for i in range(n)]
    @lru_cache(None)
    def f(mask):
        if not mask:return 0
        b=mask&-mask; i=b.bit_length()-1
        z=mask^b; best=f(z)
        nbr=[j for j in range(n) if (N[i]&z)>>j&1]
        for j in nbr:
            best=max(best,1+f(z^(1<<j)))
        for j,l in combinations(nbr,2):
            if N[j]>>l&1:best=max(best,2+f(z^(1<<j)^(1<<l)))
        return best
    return f((1<<n)-1)


def star_partition_max(G):
    """Max strong star partition size in triangle-free connected G, 2<=d<=3.
    Returns -1 if infeasible. Solves the exact weighted-matching port gadget.
    """
    B={v for v in G if G.degree(v)==3}
    if not B: return len(G)//2
    D=set(G)-B
    H=nx.Graph(); req=set(); base=len(B)
    # Each center has two mandatory slots, one optional.
    for v in B:
        for i in range(3):
            s=('slot',v,i); H.add_node(s)
            if i<2:req.add(s)
    # Costs are doubled integers. Mandatory coverage takes lexicographic priority.
    def edge(u,v,c=0):H.add_edge(u,v,cost=c)
    for j,S in enumerate(nx.connected_components(G.subgraph(D))):
        S=set(S); l=len(S); base+=l//2
        ends=[(v,u) for v in S for u in G[v] if u in B]
        assert len(ends)==2
        p0,p1=('port',j,0),('port',j,1)
        ps=(p0,p1);req.update(ps)
        for p,(_,v) in zip(ps,ends):
            for i in range(3):edge(p,('slot',v,i),int(l==2 or l>=4))
        if l==1:
            d=('d',j);req.add(d)
            for p in ps:edge(p,d)
        elif l==2:edge(p0,p1)
        elif l==3:
            d=('d',j);e=('e',j);req.add(d)
            for p in ps:edge(p,d);edge(p,e)
        else:
            edge(p0,p1);d=('d',j)
            for p in ps:edge(p,d,1 if l%2==0 else -1)
    H.add_nodes_from(req)
    big=2*H.number_of_edges()+1
    for u,v,e in H.edges(data=True):
        e['weight']=big*((u in req)+(v in req))-e['cost']
    mat=nx.max_weight_matching(H,weight='weight')
    covered={v for e in mat for v in e}
    if not req<=covered:return -1
    cost=sum(H[u][v]['cost'] for u,v in mat)
    assert cost%2==0
    return base-cost//2


def independent(F):
    F=nx.convert_node_labels_to_integers(F);n=len(F)
    N=[sum(1<<j for j in F[i]) for i in range(n)]
    @lru_cache(None)
    def f(mask):
        if not mask:return 0
        b=mask&-mask;i=b.bit_length()-1
        return max(f(mask^b),1+f((mask^b)&~N[i]))
    return f((1<<n)-1)


def triangle_expansion(F):
    G=nx.Graph(); port={}
    for v in F:
        nb=list(F[v]);assert len(nb)==3
        vs=[('p',v,i) for i in range(3)];G.add_edges_from(combinations(vs,2))
        for i,u in enumerate(nb):port[v,u]=vs[i]
    for j,(u,v) in enumerate(F.edges()):
        e=('e',j);G.add_edge(e,port[u,v]);G.add_edge(e,port[v,u])
    return G


def triangle_packing_count(G):
    # In a subcubic graph, overlap components of triangles have <=4 vertices,
    # and hence at most one disjoint triangle per component.
    return len(list(nx.connected_components(nx.Graph([(u,v) for u,v in G.edges()
        if set(G[u]) & set(G[v])]))))


def subcubic_closed(G,k):
    d=dict(G.degree()); n=len(G)
    if n==1:return 1<<(k//2)
    L={v for v in G if d[v]==1};B={v for v in G if d[v]==3};H=G.subgraph(B)
    if k==1:return len(L)+packing(G.subgraph(set(G)-L))
    if k==2:return max(4 if min(d.values())>=2 else 0,n-len(B)+packing(H))
    if k%2:
        val=Fraction(n+len(L)+triangle_packing_count(G),2)
        if len(B)==n:val=max(val,4)
    else:
        val=Fraction(2*n-len(B)+triangle_packing_count(H),4)
        if min(d.values())>=2:val=max(val,2)
    return int(val*(1<<(k//2)))

def cubic_completion(G):
    G=G.copy()
    for i,v in enumerate(list(G)):
        if G.degree(v)!=2:continue
        a,b,c,d,t=[('fill',i,j) for j in range(5)]
        G.add_edges_from([(a,c),(a,d),(b,c),(b,d),(c,d),(a,t),(b,t),(t,v)])
    assert all(x==3 for _,x in G.degree())
    return G

def normalized(G,k):return Fraction(partition(G,k),1<<(k//2))


def main():
    stats=Counter(); atlas=nx.graph_atlas_g()
    for G in atlas:
        if not len(G) or not nx.is_connected(G):continue
        n=len(G); d=dict(G.degree()); M=partition(G)
        for k in range(1,4):
            if n*(1<<k)>16:continue
            direct=partition(nx.cartesian_product(G,cube(k)))
            assert direct==partition(G,k),(G.edges(),k,direct,partition(G,k))
            stats[f'direct cube {k}']+=1
        if n>1 and max(d.values())<=3:
            L={v for v in G if d[v]==1};H=G.subgraph(set(G)-L)
            W=partition(G,1)
            assert W==len(L)+packing(H)
            stats['subcubic packing']+=1
            for k in range(2,8):
                assert subcubic_closed(G,k)==partition(G,k),(G.edges(),k,subcubic_closed(G,k),partition(G,k))
                stats['subcubic all cube closed']+=1
                if k%2:
                    assert (normalized(G,k)==M)==(all(x==2 for x in d.values()) and n%2==0)
            tri=any(nx.triangles(G).values())
            if L or tri:assert W>M,(G.edges(),W,M)
            else:
                nu=len(nx.max_weight_matching(G,maxcardinality=True))
                assert W==nu
                s=star_partition_max(G);b=partition(G,star=True)
                assert s==(b if b>=0 else -1),(G.edges(),s,b)
                assert (W==M)==(s==nu)
                stats['star matching gadget']+=1
        if n<=7:
            for eps in (0,1):
                seq=[normalized(G,2*t+eps) for t in range(5)]
                assert seq==sorted(seq)
                bound=(max(d.values())+1)//2
                assert seq[bound]==seq[-1]
                stats['parity stabilization']+=1
    for n in range(2,12):
        for G in nx.nonisomorphic_trees(n):
            assert partition(G,1)>partition(G)
            stats['tree strict']+=1
    # Larger triangle-free subcubic tests against independent star subset DP.
    for n in range(8,15,2):
        for seed in range(20):
            G=nx.random_regular_graph(3,n,seed=seed)
            if not nx.is_connected(G):continue
            # Subdivide each edge in a deterministic seed-dependent pattern,
            # keeping order small enough for exact subset DP in selected cases.
            H=G.copy();j=n
            for i,(u,v) in enumerate(list(G.edges())):
                if (i+seed)%4==0:
                    H.remove_edge(u,v);H.add_edge(u,j);H.add_edge(j,v);j+=1
            if len(H)>17 or any(nx.triangles(H).values()):continue
            s=star_partition_max(H);b=partition(H,star=True)
            assert s==(b if b>=0 else -1)
            stats['larger star matching gadget']+=1
            for k in ((2,3,4,5) if len(H)<=12 else ()):
                assert subcubic_closed(H,k)==partition(H,k)
                stats['larger subcubic closed']+=1
    for n in (4,6,8):
        for seed in range(4):
            F=nx.random_regular_graph(3,n,seed=seed);G=triangle_expansion(F)
            assert packing(G)==2*n+independent(F)
            stats['hardness gadget']+=1
            if n==4:
                # Verify the local degree-completion gadget exhaustively, then
                # the global formula follows analytically by bridge replacement.
                J=nx.complete_graph(4);J.remove_edge(0,1);J.add_edges_from([(0,4),(1,4)])
                assert packing(J)==3 and packing(J.subgraph(range(4)))==2
                C=cubic_completion(G)
                assert len(C)==len(G)+5*F.number_of_edges()
                assert nx.is_connected(C)==nx.is_connected(F)
                assert nx.check_planarity(C)[0]==nx.check_planarity(F)[0]
                stats['cubic completion checks']+=1
    for r in range(1,11):
        G=nx.star_graph(r)
        for t in range(1,5):
            j=min(t,(r+1)//2)
            assert normalized(G,2*t)==Fraction(r-(r+1)//2+j,2)+Fraction(1,1<<j)
        for t in range(5):
            j=min(t,r//2)
            assert normalized(G,2*t+1)==r-r//2+j+Fraction(1,1<<j)
        stats['star formulas']+=9
    print(dict(stats))

if __name__=='__main__':main()
