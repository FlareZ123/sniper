"""Literal matrix/graph constructor; Python 3 + NetworkX. See accompanying proof."""
from itertools import product
import random
import networkx as nx


def distributions(d):
    for a in range(d+1):
        for b in range(d-a+1):
            for c in range(d-a-b+1):
                yield a,b,c,d-a-b-c


def sector(cols, ps, target):
    groups=[[i for i,a in enumerate(cols) if a==k] for k in range(4)]
    n0,n1,n2,n3=map(len,groups)
    p0,p1,p2=ps
    assert target%2==p0 and sum(cols)%2==sum(ps)%2
    width=n1+n2
    if width>=5:
        t=1+(target-n3-1)%4
        j=min(t,n2); i=t-j
        pairs=[(i,j)]  # interior, with >=1 flexible column
    elif len(cols)<9:
        pairs=product(range(n1+1),range(n2+1))
    else:
        return None   # the complementary sector has width >=5
    for i,j in pairs:
        if (n3+i+j)%4!=target: continue
        flex=n1-i+j; forced=n3+n2-j
        if not flex and not (forced%2==p1==p2): continue
        M=[[0,0,0] for _ in cols]
        for k in groups[3]: M[k]=[1,1,1]
        for k in groups[1][:i]: M[k]=[1,0,0]
        for k in groups[2][j:]: M[k]=[0,1,1]
        F=groups[1][i:]+groups[2][:j]
        t=(p1-forced)%2
        assert t<=len(F)
        for h,k in enumerate(F): M[k]=[int(cols[k]==2),int(h<t),int(h>=t)]
        assert [sum(c) for c in M]==list(cols)
        rr=[sum(c[h] for c in M) for h in range(3)]
        assert rr[0]%4==target and [r%2 for r in rr]==list(ps)
        return M
    return None


def matrix(cols, ps, free=()):
    """Returns sector 0/1 and column-major literal bits, or None."""
    starts=[list(cols)]
    # Only needed for the degree 2..4 special twin theorem.
    if len(cols)<5 and free:
        alt=list(cols); alt[free[0]]=(alt[free[0]]+2)%4; starts.append(alt)
    for a in starts:
        for s in (0,1):
            M=sector([(k+2*s)%4 for k in a],ps,ps[0]+2*s)
            if M is not None: return s,M
    return None


def complete(G, p, roots):
    """Fix exterior parities by a multisource spanning forest rooted at roots."""
    order=list(roots); parent={u:None for u in roots}; red=set(); r=dict.fromkeys(G,0)
    for u in order:
        for v in G[u]:
            if v not in parent:
                parent[v]=u;order.append(v)
    assert len(parent)==len(G)
    for u in reversed(order):
        v=parent[u]
        if v is not None and r[u]%2!=p[u]:
            red.add(frozenset((u,v)));r[u]+=1;r[v]+=1
    assert all(r[u]%2==p[u] for u in G if parent[u] is not None)
    return red,r


def solve(G, rows, N):
    """G connected, H bipartite; rows=(center, spare, spare), N contains N_H(center)."""
    v,w,z=rows; N=list(N); deg=dict(G.degree)
    assert len(set(rows))==3 and not set(rows)&set(N)
    assert all(G.has_edge(u,j) for u in rows for j in N)
    H=nx.Graph();H.add_nodes_from(G);H.add_edges_from((u,j) for u,j in G.edges if (deg[u]-deg[j])%2==0)
    assert nx.is_bipartite(H) and set(H[v])<=set(N)
    c=nx.bipartite.color(H);p={u:(c[u]+deg[u]//2)%2 for u in G}
    if sum(p.values())%2==0:
        red,r=complete(G,p,[v]);assert r[v]%2==p[v]
        bad=False
    else:
        bad=True;p[v]^=1
        red,r=complete(G,p,list(rows)+N)
        ps=tuple((p[u]-r[u])%2 for u in rows)
        a=[];free=[]
        W=(deg[v]+2*(r[v]+ps[0]))%8
        for i,u in enumerate(N):
            q=(p[u]-r[u])%2
            if H.has_edge(v,u):
                delta=(W+4-deg[u]-2*r[u])%8
                assert delta%2==0
                x=delta//2;assert x%2==q
            else:
                x=q;free.append(i)
            a.append(x)
        assert sum(a)%2==sum(ps)%2
        ans=matrix(a,ps,free);assert ans is not None
        _,M=ans
        for j,u in enumerate(N):
            for h,t in enumerate(rows):
                if M[j][h]:
                    e=frozenset((u,t));assert e not in red;red.add(e);r[u]+=1;r[t]+=1
        assert all(r[u]%2==p[u] for u in G)
    # Independent literal recomputation from actual red edge set.
    W={u:sum(3 if frozenset((u,j)) in red else 1 for j in G[u])%8 for u in G}
    assert all(W[u]!=W[j] for u,j in G.edges)
    return bad,len(G.edges)


def main():
    finite=0;free_cases=0;literal=0;graphs=0;bad_graphs=0;edges=0
    # Independently enumerate literal 3xD matrices for small widths.
    for d in range(1,5):
        actual=set()
        for M in product(range(8),repeat=d):
            cols=tuple(x.bit_count() for x in M)
            rs=tuple(sum((x>>h)&1 for x in M) for h in range(3))
            actual.add((cols,rs[0]%4,rs[1]%2,rs[2]%2));literal+=1
        for n in distributions(d):
            a=tuple(k for k in range(4) for _ in range(n[k]))
            for p,q in product(range(2),repeat=2):
                r=(sum(a)+p+q)%2
                for s in (0,1):
                    cols=tuple((x+2*s)%4 for x in a)
                    assert (sector(cols,(p,q,r),p+2*s) is not None)==((cols,p+2*s,q,r) in actual)
    for d in range(2,9):
        for n in distributions(d):
            a=[k for k in range(4) for _ in range(n[k])]
            for p,q in product(range(2),repeat=2):
                r=(sum(a)+p+q)%2
                if d>=6 or (d==5 and q==r==1-p):
                    assert matrix(a,(p,q,r)) is not None;finite+=1
                if d<=4 and q==r==1-p:
                    for k in range(4):
                        if n[k]:
                            assert matrix(a,(p,q,r),[a.index(k)]) is not None;free_cases+=1
    rng=random.Random(791206)
    for _ in range(5000):
        d=rng.randrange(9,201);a=[rng.randrange(4) for _ in range(d)]
        p,q=rng.randrange(2),rng.randrange(2);r=(sum(a)+p+q)%2
        assert matrix(a,(p,q,r)) is not None
    # Arbitrary bipartite reservoirs, including extra neighbors of spare rows.
    for _ in range(1500):
        L=rng.randrange(3,10);R=rng.randrange(6,16);d=rng.randrange(6,R+1)
        G=nx.Graph();G.add_nodes_from(range(L+R));N=list(range(L,L+d));rows=(0,1,2)
        G.add_edges_from((u,j) for u in rows for j in N)
        for u in range(1,L):
            for j in range(L,L+R):
                if rng.random()<0.3:G.add_edge(u,j)
        if not nx.is_connected(G):continue
        b,e=solve(G,rows,N);graphs+=1;bad_graphs+=b;edges+=e
    # Triple twins of small degree with a cross-parity neighbor, and general
    # nonbipartite ambient graphs where H itself is bipartite.
    for _ in range(3000):
        n=rng.randrange(6,16);d=rng.randrange(2,n-2);N=list(range(3,3+d));rows=(0,1,2)
        G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from((u,j) for u in rows for j in N)
        for u in range(3,n):
            for j in range(u+1,n):
                if rng.random()<0.2:G.add_edge(u,j)
        if not nx.is_connected(G):continue
        H=nx.Graph();H.add_nodes_from(G);H.add_edges_from((u,j) for u,j in G.edges if (G.degree[u]-G.degree[j])%2==0)
        if not nx.is_bipartite(H) or (d<5 and len(H[0])==d):continue
        b,e=solve(G,rows,N);graphs+=1;bad_graphs+=b;edges+=e
    # Sparse 30-vertex blowup example from proof.
    B=nx.cycle_graph(4);B.add_edges_from((v,4+v) for v in range(4));B.add_edges_from([(0,8),(0,9)])
    G=nx.Graph();G.add_nodes_from((v,i) for v in B for i in range(3));G.add_edges_from(((u,i),(v,j)) for u,v in B.edges for i in range(3) for j in range(3))
    rows=tuple((0,i) for i in range(3));b,e=solve(G,rows,list(G[rows[0]]));assert b
    graphs+=1;bad_graphs+=b;edges+=e
    print(f'PASS finite_profiles={finite} free_column_profiles={free_cases} literal_matrices={literal} large_profiles=5000 graphs={graphs} mod4_bad={bad_graphs} literal_edges={edges}')

if __name__=='__main__':main()
