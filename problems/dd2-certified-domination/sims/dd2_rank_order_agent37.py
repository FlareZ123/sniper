"""Finite diagnostics of the exact DD2 order/rank frontier."""
import itertools
import random
import networkx as nx
from dd2_absolute_gap_agent37 import residual_values, direct_residual_milp


def absolute(d):
    return min(4*d+3,(7*d+11)//2)


def lower(d,r):
    if r<=(d+1)//2:
        return 6*d+5-3*r
    if r<=d+1:
        return min(5*d+4-r,(11*d+15)//2-2*r)
    return absolute(d)


def arm(G,a,kind):
    v=len(G)
    if kind=='short': G.add_edges_from([(a,v),(v,v+1)])
    elif kind=='long': G.add_edges_from([(a,v),(v,v+1),(v+1,v+2),(v+2,v+3)])
    elif kind=='pair': G.add_edges_from([(a,v),(a,v+1),(v,v+2),(v+1,v+2),(v+2,v+3),(v+3,v+4)])
    elif kind=='tri': G.add_edges_from([(a,v),(a,v+1),(v,v+1)])
    else: raise ValueError(kind)


def one(d,r):
    assert 0<=r<=d+1
    p=min(r,d+1-r); tri=r-p; lo=d+1-2*p-tri
    G=nx.Graph();G.add_node(0)
    for typ,num in [('short',d),('pair',p),('tri',tri),('long',lo)]:
        for _ in range(num): arm(G,0,typ)
    assert nx.is_connected(G)
    assert G.number_of_edges()-len(G)+1==r
    assert len(G)==max(6*d+5-3*r,5*d+4-r)
    return G


def two_params(d,r):
    v=d+1-r; assert 0<=v<=(d+1)//2
    c=d+2-2*v;i=c//2;j=c-i
    pp=v//2;pq=v-pp
    bp=max(1,d+1-j-2*pq);bq=max(1,d+1-j-2*pp)
    assert bp+bq<=d
    bp+=d-bp-bq
    return i,j,pp,pq,bp,bq


def two(d,r):
    i,j,pp,pq,bp,bq=two_params(d,r)
    G=nx.Graph();G.add_nodes_from((0,1))
    for a,b,p in [(0,bp,pp),(1,bq,pq)]:
        for _ in range(b):arm(G,a,'short')
        for _ in range(p):arm(G,a,'pair')
    for _ in range(i):
        v=len(G);G.add_edges_from([(0,v),(1,v)])
    for _ in range(j):
        v=len(G);G.add_edges_from([(0,v),(v,v+1),(v+1,1)])
    assert nx.is_connected(G)
    assert G.number_of_edges()-len(G)+1==r
    assert len(G)==(11*d+15)//2-2*r
    return G


def exact_two_states(d,r):
    i,j,pp,pq,bp,bq=two_params(d,r)
    assert bp+bq==d
    ordinary=[];certified=[]
    for a,b in itertools.product((0,1),repeat=2):
        cross=i*(not(a or b))+j*(not(a and b))
        ordinary.append(a+b+cross+pp*(not a)+pq*(not b))
        certified.append(a+b+bp*a+bq*b+cross+2*pp*(not a)+2*pq*(not b))
    assert min(ordinary)==2
    assert min(certified)==d+2


def assert_bound(G):
    v=residual_values(G)
    if v:
        d=v[1]-v[0]
        if d:
            r=G.number_of_edges()-len(G)+1
            assert len(G)>=lower(d,r),(d,r,len(G),list(G.edges()))
    return v


def main():
    atlas=[G for G in nx.graph_atlas_g() if len(G)>=3 and nx.is_connected(G)]
    for G in atlas: assert_bound(G)
    rng=random.Random(3701);count=0
    for _ in range(2500):
        h=rng.randint(3,12);G=nx.gnp_random_graph(h,rng.uniform(.05,.9),seed=rng.randrange(2**32))
        if not nx.is_connected(G): continue
        for i in range(h):
            if rng.random()<.5: G.add_edge(i,len(G))
        assert_bound(G);count+=1
    ncheck=0
    for d in range(1,151):
        for r in range(d+2):
            if 2*r<=d+1 or d<6 or 5*d+4-r<= (11*d+15)//2-2*r:
                G=one(d,r)
                assert len(G)==lower(d,r)
            else:
                G=two(d,r)
                assert len(G)==lower(d,r)
                exact_two_states(d,r)
            ncheck+=1
            if len(G)<=23:
                v=assert_bound(G);assert v[1]-v[0]==d
            elif d<=11:
                v=direct_residual_milp(G);assert v[1]-v[0]==d
    print(f'PASS {len(atlas)} atlas; {count} connected random; {ncheck} exact rank/order constructions (subset and MILP small checks)')


if __name__=='__main__':main()
