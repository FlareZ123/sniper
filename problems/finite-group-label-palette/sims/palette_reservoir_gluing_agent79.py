"""Independent labelled-matrix checks and literal graph constructors.
Python 3 + NetworkX; the previous twin constructor is reused only for blowups.
"""
from itertools import combinations_with_replacement, product
from functools import lru_cache
import random
import networkx as nx
from palette_twin_reservoir_agent79 import solve as twin_solve


@lru_cache(None)
def masks(m,a):
    return tuple(b for b in range(1<<m) if b.bit_count()%4==a)


def full_steps(m,cols,witness=False):
    R={(0,)*m:None}; layers=[R]
    for a in cols:
        Q={}
        for t in R:
            for b in masks(m,a):
                u=tuple((x+((b>>i)&1))%4 for i,x in enumerate(t))
                Q[u]=(t,b)
        R=Q;layers.append(R)
    return layers if witness else set(R)


def half_steps(m,cols,witness=False):
    R={(0,0):None};layers=[R]
    for a in cols:
        Q={}
        for r,w in R:
            for b in masks(m,a):
                Q[((r+(b&1))%4,w^(b>>1))]=((r,w),b)
        R=Q;layers.append(R)
    return layers if witness else set(R)


def trace(layers,target):
    if target not in layers[-1]:return None
    bits=[]
    for L in reversed(layers[1:]):
        target,b=L[target];bits.append(b)
    return bits[::-1]


def half_target(m,cols,p,first):
    assert p[0]==first%2 and sum(p)%2==sum(cols)%2
    target=(first,sum(p[i]<<(i-1) for i in range(1,m)))
    B=trace(half_steps(m,cols,True),target)
    if B is None:return None
    assert [b.bit_count()%4 for b in B]==list(cols)
    rs=[sum((b>>i)&1 for b in B) for i in range(m)]
    assert rs[0]%4==first and [r%2 for r in rs]==list(p)
    return B


def half_universe(m,cols):
    return {(r,w) for r in range(4) for w in range(1<<(m-1))
            if (r+w.bit_count())%2==sum(cols)%2}


def two_reach(m,cols):
    R=half_steps(m,cols);S=half_steps(m,[(a+2)%4 for a in cols])
    return R|{((r+2)%4,w) for r,w in S}


def finite_checks():
    # Full K5,6: independent labelled states, not histogram transitions.
    full=0;half=0;profiles=0;twosector=0;twins=0
    all5=list(product(range(4),repeat=5))
    for a in combinations_with_replacement(range(4),6):
        R=full_steps(5,a)
        expected={r for r in all5 if sum(r)%4==sum(a)%4}
        assert R==expected;full+=len(R);profiles+=1
    assert (2,3,3,3,3) not in full_steps(5,[2]*5)
    for m,n in ((5,4),(6,3),(4,5)):
        for a in combinations_with_replacement(range(4),n):
            R=half_steps(m,a);expected=half_universe(m,a)
            if m==4 and a in ((0,)*5,(0,0,0,0,2)):
                assert R<expected
            else:assert R==expected
            half+=len(expected);profiles+=1
    for n in (3,4):
        for a in combinations_with_replacement(range(4),n):
            R=two_reach(4,a)
            expected={(r,w) for r,w in half_universe(4,a) if r<2}
            bad={(1,7)} if n==4 and a==(3,)*4 else set()
            assert expected-R==bad;twosector+=len(expected);profiles+=1
    for a in combinations_with_replacement(range(4),2):
        R=two_reach(4,a)
        for p in (0,1):
            w=7*(1-p)
            if (p+w.bit_count())%2==sum(a)%2:
                assert (p,w) in R;twins+=1
    return full,half,profiles,twosector,twins


def edge(u,v):return frozenset((u,v))


def full_factor(rows,cols,target):
    """Linear-size construction for complete bipartite m,n>=5, max>=6."""
    rows=list(rows);cols=list(cols);t=dict(target);red=set()
    if len(cols)<6:rows,cols=cols,rows
    assert len(rows)>=5 and len(cols)>=6
    assert sum(t[u] for u in rows)%4==sum(t[u] for u in cols)%4
    while len(rows)>5:
        u=rows.pop();a=t[u]%4
        for v in cols[:a]:red.add(edge(u,v));t[v]=(t[v]-1)%4
    while len(cols)>6:
        v=cols.pop();a=t[v]%4
        for u in rows[:a]:red.add(edge(u,v));t[u]=(t[u]-1)%4
    B=trace(full_steps(5,[t[v]%4 for v in cols],True),tuple(t[u]%4 for u in rows))
    assert B is not None
    for v,b in zip(cols,B):
        for i,u in enumerate(rows):
            if (b>>i)&1:red.add(edge(u,v))
    actual=dict.fromkeys(target,0)
    for e in red:
        for u in e:actual[u]+=1
    assert all(actual[u]%4==a%4 for u,a in target.items())
    return red


def Hgraph(G):
    H=nx.Graph();H.add_nodes_from(G)
    H.add_edges_from((u,v) for u,v in G.edges if (G.degree[u]-G.degree[v])%2==0)
    return H


def elementary(H):
    if not nx.is_bipartite(H):return None
    c=nx.bipartite.color(H)
    if sum(c.values())%2:
        odd=next((C for C in nx.connected_components(H) if len(C)%2),None)
        if odd is None:return None
        for u in odd:c[u]^=1
    return c


def parity_outside(G,p,S):
    """Set all nonforest edges blue, forest rooted at every vertex of S."""
    S=set(S);order=list(S);parent={u:None for u in S};r=dict.fromkeys(G,0);red=set()
    for u in order:
        for v in G[u]:
            if v not in parent:parent[v]=u;order.append(v)
    assert len(order)==len(G)
    for u in reversed(order):
        v=parent[u]
        if v is not None and r[u]%2!=p[u]:
            red.add(edge(u,v));r[u]+=1;r[v]+=1
    assert all(r[u]%2==p[u] for u in G if u not in S)
    return red,r


def check_graph(G,red):
    W={u:sum(3 if edge(u,v) in red else 1 for v in G[u])%8 for u in G}
    assert all(W[u]!=W[v] for u,v in G.edges)
    return W


def half_graph(G,rows,cols,mode):
    """mode fixed: <=1 exterior H-neighbor; mode two: none.
    mode free: four rows, >=2 free columns, <=1 exterior H-neighbor.
    """
    H=Hgraph(G);assert nx.is_bipartite(H);c=nx.bipartite.color(H)
    v=rows[0];S=set(rows)|set(cols);p={u:(c[u]-G.degree[u]//2)%2 for u in G}
    if sum(p.values())%2==0:
        red,r=parity_outside(G,p,[v]);check_graph(G,red);return False
    p[v]^=1;red,r=parity_outside(G,p,S)
    rp=[(p[u]-r[u])%2 for u in rows]
    out=set(H[v])-set(cols);assert len(out)<=1 and not (out&set(rows))
    ts=[rp[0],rp[0]+2]
    if out:
        u=next(iter(out));w=(G.degree[u]+2*r[u])%8
        ts=[a for a in ts if (G.degree[v]+2*(r[v]+a))%8!=w]
        assert len(ts)==1
    free=[j for j,u in enumerate(cols) if u not in H[v]]
    for t in ts:
        W=(G.degree[v]+2*(r[v]+t))%8
        a=[]
        for u in cols:
            q=(p[u]-r[u])%2
            if u in H[v]:
                z=(W+4-G.degree[u]-2*r[u])%8
                assert z%2==0 and z//2%2==q;a.append(z//2)
            else:a.append(q)
        opts=[a]
        if mode=='free':
            assert len(free)>=2
            opts=[]
            for b in product((0,2),repeat=2):
                z=a[:]
                for j,k in zip(free[:2],b):z[j]=(z[j]+k)%4
                opts.append(z)
        # For a two-sector theorem choose the free columns shifted along
        # with all other columns, as required by the finite matrix premise.
        if mode=='two' and t!=rp[0]:
            for j in free:a[j]=(a[j]+2)%4
        for aa in opts:
            B=half_target(len(rows),aa,rp,t)
            if B is None:continue
            for u,b in zip(cols,B):
                for i,w in enumerate(rows):
                    if (b>>i)&1:red.add(edge(u,w))
            check_graph(G,red);return True
    raise AssertionError('no reservoir witness')


def multicut(G,rows,cols,T=None):
    """Odd-set repair with full biclique reservoir and anchored defect comps."""
    H=Hgraph(G);assert nx.is_bipartite(H);c=nx.bipartite.color(H)
    S=set(rows)|set(cols);p={u:(c[u]-G.degree[u]//2)%2 for u in G}
    if sum(p.values())%2==0:
        red,r=parity_outside(G,p,[rows[0]]);check_graph(G,red);return 0
    if T is None:
        J=H.copy();J.remove_edges_from(list(H.subgraph(S).edges))
        T=next(C for C in nx.connected_components(J) if len(C)%2)
    T=set(T);assert len(T)%2
    for u in T:c[u]^=1;p[u]^=1
    D=nx.Graph();D.add_nodes_from(G);D.add_edges_from((u,v) for u,v in H.edges if c[u]==c[v])
    assert not list(D.subgraph(set(G)-S).edges)
    red,r=parity_outside(G,p,S)
    h=nx.bipartite.color(D);odd=None
    for C in nx.connected_components(D):
        A=C-S
        if len(A)>1:raise AssertionError('multiple exterior anchors')
        if A:
            u=next(iter(A));actual=((G.degree[u]+2*r[u])%8)//4
            if h[u]!=actual:
                for v in C:h[v]^=1
        elif len(C)%2:odd=C
    a={u:((G.degree[u]%2+2*c[u]+4*h[u]-G.degree[u]-2*r[u])%8)//2 for u in S}
    assert all(a[u]%2==(p[u]-r[u])%2 for u in S)
    balance=(sum(a[u] for u in rows)-sum(a[u] for u in cols))%4
    assert balance%2==0
    if balance:
        assert odd is not None
        for u in odd:a[u]=(a[u]+2)%4
    red|=full_factor(rows,cols,a);check_graph(G,red)
    return len(T)


def example():
    """All-odd 102-vertex example with >=2 H-neighbors outside S at each v."""
    rows=list(range(5));cols=list(range(5,11));G=nx.complete_bipartite_graph(5,6)
    side={u:0 for u in rows}|{u:1 for u in cols}
    def add3(v):
        k=len(G);A=[k,k+1];B=[k+2,k+3,k+4]
        G.add_edges_from((u,w) for u in [v]+A for w in B)
        side.update({u:side[v] for u in A});side.update({w:1-side[v] for w in B})
    for v in rows:add3(v)
    for v in cols:add3(v);add3(v)
    A=list(range(len(G),len(G)+3));B=list(range(len(G)+3,len(G)+6))
    G.add_edges_from((u,v) for i,u in enumerate(A) for j,v in enumerate(B) if not (i==j and i<2))
    G.add_edges_from((rows[0],v) for v in B[:2]);G.add_edges_from((cols[0],u) for u in A[:2])
    side.update({u:0 for u in A});side.update({v:1 for v in B})
    assert len(G)==102 and all(d%2 for _,d in G.degree)
    assert all(side[u]!=side[v] for u,v in G.edges)
    assert sum(side.values())%2==0 and sum(d//2 for _,d in G.degree)%2==1
    S=set(rows+cols);assert min(len(set(G[v])-S) for v in S)>=2
    assert multicut(G,rows,cols)>1
    return G,rows,cols


def main():
    full,half,profiles,two,twins=finite_checks();rng=random.Random(791207)
    for _ in range(300):
        m,n=rng.randrange(5,20),rng.randrange(6,20);rows=list(range(m));cols=list(range(m,m+n))
        t={u:rng.randrange(4) for u in rows+cols};t[cols[-1]]=(sum(t[u] for u in rows)-sum(t[u] for u in cols[:-1]))%4
        full_factor(rows,cols,t)
    graphs=bad=edges=0
    for m,n,mode in ((4,3,'two'),(4,5,'two'),(5,4,'fixed'),(6,3,'fixed'),(4,5,'free')):
        for _ in range(350):
            d=rng.randrange(n,n+5) if not (m==4 and n==3) else 3
            L=m+rng.randrange(0,5);R=d+rng.randrange(1,5)
            rows=list(range(m));cols=list(range(L,L+d));G=nx.Graph();G.add_nodes_from(range(L+R));G.add_edges_from((u,v) for u in rows for v in cols)
            for u in range(1,L):
                for v in range(L,L+R):
                    if rng.random()<.3:G.add_edge(u,v)
            if mode!='two' and rng.random()<.7:G.add_edge(0,L+d)
            if not nx.is_connected(G):continue
            H=Hgraph(G)
            if mode=='free' and len(set(cols)-set(H[0]))<2:continue
            bad+=half_graph(G,rows,cols,mode);graphs+=1;edges+=G.number_of_edges()
    G,rows,cols=example();mc=1;mc_bad=1
    # Random full reservoirs; use odd components of H minus S edges if present.
    for _ in range(450):
        m=5;n=6;L=m+rng.randrange(0,7);R=n+rng.randrange(0,7)
        rows=list(range(m));cols=list(range(L,L+n));G=nx.Graph();G.add_nodes_from(range(L+R));G.add_edges_from((u,v) for u in rows for v in cols)
        for u in range(L):
            for v in range(L,L+R):
                if rng.random()<.3:G.add_edge(u,v)
        if not nx.is_connected(G):continue
        H=Hgraph(G);c=nx.bipartite.color(H);S=set(rows+cols);J=H.copy();J.remove_edges_from(list(H.subgraph(S).edges))
        if sum((c[u]-G.degree[u]//2)%2 for u in G)%2 and not any(len(C)%2 for C in nx.connected_components(J)):continue
        t=multicut(G,rows,cols);mc+=1;mc_bad+=bool(t)
    # Doubled nonuniform blowups, including arbitrary base graphs.
    blowups=mod4=old=0
    for _ in range(1500):
        n=rng.randrange(2,10);B=nx.gnp_random_graph(n,rng.uniform(.25,.8),seed=rng.randrange(1<<30))
        if not nx.is_connected(B):continue
        s={u:rng.randrange(2,6) for u in B};G=nx.Graph();G.add_nodes_from((u,i) for u in B for i in range(s[u]));G.add_edges_from(((u,i),(v,j)) for u,v in B.edges for i in range(s[u]) for j in range(s[v]))
        H=Hgraph(G);c=elementary(H)
        if c is None:continue
        p={u:(c[u]-G.degree[u]//2)%2 for u in G};blowups+=1
        if sum(p.values())%2==0:
            red,r=parity_outside(G,p,[next(iter(G))]);check_graph(G,red);mod4+=1;continue
        cand=next((u for u in B if s[u]>=3 and (G.degree[(u,0)]>=5 or any(v not in H[(u,0)] for v in G[(u,0)]))),None)
        if cand is not None:
            rows=tuple((cand,i) for i in range(3));twin_solve(G,rows,list(G[rows[0]]));old+=1;continue
        # The structural lemma says no such bad example on base >=3.
        assert n==2
        a,b=s[0],s[1]
        if a!=b:red=set()
        else:red={edge((0,0),(1,j)) for j in range(b)}
        check_graph(G,red)
    print(f'PASS full_labelled_targets={full} fixed_targets={half} profiles={profiles} two_sector_targets={two} twin_targets={twins} random_full=300 graphs={graphs} mod4_bad={bad} literal_edges={edges} multicut_graphs={mc} multicut_bad={mc_bad} blowups={blowups} blowup_mod4={mod4} blowup_triple={old}')

if __name__=='__main__':main()
