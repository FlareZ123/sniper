"""Independent exact check of forest length formula, Python 3/SymPy/NetworkX."""
import itertools, math, time
import networkx as nx
import sympy as sp

def minimal(G,a,k):
    return all(a[u]+a[v]>=k for u,v in G.edges) and all(a[v]==0 or any(a[v]+a[w]==k for w in G[v]) for v in G)

def retained(G,a,k):
    return G.subgraph([v for v in G if 0<a[v]<k]).copy()

def product_length(G,a,k):
    H=retained(G,a,k)
    T=nx.Graph();T.add_nodes_from(H);T.add_edges_from((u,v) for u,v in H.edges if a[u]+a[v]==k)
    cs=list(nx.connected_components(T));i={v:j for j,C in enumerate(cs) for v in C}
    Q=nx.Graph();Q.add_nodes_from(range(len(cs)))
    for u,v in H.edges:
        if a[u]+a[v]>k:
            assert i[u]!=i[v] and not Q.has_edge(i[u],i[v])
            Q.add_edge(i[u],i[v],ends=(u,v))
    ans=1
    for C in nx.connected_components(Q):
        root=min(C);ans*=math.comb(k,a[min(cs[root])])
        for A,B in nx.bfs_edges(Q,root):
            u,v=Q[A][B]['ends']
            if i[u]!=A:u,v=v,u
            ans*=math.comb(a[u],k-a[v])
    return ans

def gb_length(G,a,k,p):
    H=retained(G,a,k);q={};variables=[]
    for v in H:
        q[v]=[sp.Symbol(f'q{v}_{j}') for j in range(a[v])];variables+=q[v];q[v].append(1)
    if not variables:return 1
    polys=[]
    for u,v in H.edges:
        f,g=q[u],q[v]
        polys.extend(sum(f[i]*g[d-i] for i in range(d+1) if i<len(f) and d-i<len(g)) for d in range(k))
    gb=sp.groebner(polys,*variables,order='grevlex',domain=sp.QQ if not p else sp.GF(p))
    lm=[tuple(poly.LM(order=gb.order).exponents) for poly in gb.polys]
    N=len(variables);zero=(0,)*N
    assert gb.is_zero_dimensional and zero not in lm
    # Count standard monomials by bounded exploration, independently of length formula.
    todo=[zero];seen={zero}
    while todo:
        a0=todo.pop()
        for i in range(N):
            a1=a0[:i]+(a0[i]+1,)+a0[i+1:]
            if a1 in seen or any(all(x<=y for x,y in zip(m,a1)) for m in lm):continue
            seen.add(a1);todo.append(a1)
    return len(seen)

def color_count(G,a,k):
    opts={v:[sum(1<<j for j in S) for S in itertools.combinations(range(k),a[v])] for v in G}
    order=sorted(G,key=lambda v:len(opts[v]));full=(1<<k)-1
    def rec(i,d):
        if i==len(order):return 1
        v=order[i];ans=0
        for m in opts[v]:
            if all(w not in d or (m|d[w])==full for w in G[v]):
                d[v]=m;ans+=rec(i+1,d);del d[v]
        return ans
    return rec(0,{})

if __name__=='__main__':
    t=time.time();total=covercases=0;slackcases=0
    for G in nx.graph_atlas_g():
        if len(G)>6:break
        if not len(G) or not nx.is_forest(G):continue
        for k in (1,2,3,4):
            if k==4 and len(G)>5:continue
            for a in itertools.product(range(k+1),repeat=len(G)):
                if not minimal(G,a,k):continue
                f=product_length(G,a,k);c=color_count(G,a,k)
                assert f==c,(G.edges,a,k,f,c)
                covercases+=1
                if any(a[u]+a[v]>k and a[u]<k and a[v]<k for u,v in G.edges):slackcases+=1
                for p in (0,2,3):
                    d=gb_length(G,a,k,p)
                    assert d==f,(list(G.edges),a,k,p,f,d)
                    total+=1
        print('n',len(G),'edges',len(G.edges),'cases',total,'time',round(time.time()-t,2),flush=True)
    print('PASS',total,'field checks',covercases,'minimal covers',slackcases,'with retained slack edges',round(time.time()-t,2),'seconds',flush=True)
