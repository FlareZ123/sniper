"""Signed quotient parity-factor witness, not a decision for unrestricted palette.
Requires Python 3 and NetworkX.  Edges are (u,v,negative_u,negative_v).
Normal vertices must have positive incidences.  Defects prescribe an integer
residue of their signed red degree modulo four, with compatible actual parity.
Returns None if the sufficient one-unit bridge-block budget does not hold.
"""
from itertools import combinations
import random
import networkx as nx


def parity_bits(n, edges, p):
    """One parity realization; edges may be parallel, no loops."""
    adj = [[] for _ in range(n)]
    for i, (u, v) in enumerate(edges):
        adj[u].append((v, i)); adj[v].append((u, i))
    rem = list(p); out = [0] * len(edges); seen = set()
    for root in range(n):
        if root in seen:
            continue
        order = [root]; seen.add(root); parent = {}
        for u in order:
            for v, i in adj[u]:
                if v not in seen:
                    seen.add(v); parent[v] = (u, i); order.append(v)
        for v in reversed(order[1:]):
            u, i = parent[v]; out[i] = rem[v]; rem[u] ^= rem[v]
        if rem[root]:
            raise ValueError('incompatible parity')
    return out


def parity_factor(n, edges, g, f):
    """Exact (g,f)-parity factor via the standard incidence matching gadget."""
    inc = [[] for _ in range(n)]; M = nx.Graph()
    for i, (u, v) in enumerate(edges):
        a, b = ('e', i, 0), ('e', i, 1)
        M.add_edge(a, b); inc[u].append(a); inc[v].append(b)
    for v in range(n):
        d = len(inc[v]); assert 0 <= g[v] <= f[v] <= d and (f[v]-g[v]) % 2 == 0
        mandatory = [('m', v, j) for j in range(d-f[v])]
        optional = [('o', v, j) for j in range(f[v]-g[v])]
        M.add_nodes_from(mandatory + optional)
        M.add_edges_from((a, b) for a in inc[v] for b in mandatory+optional)
        M.add_edges_from(combinations(optional, 2))
    P = nx.max_weight_matching(M, maxcardinality=True)
    if 2*len(P) != len(M):
        return None
    P = {frozenset(e) for e in P}
    ans = [int(frozenset((('e', i, 0), ('e', i, 1))) in P) for i in range(len(edges))]
    deg = [0]*n
    for z, (u,v) in zip(ans,edges):
        deg[u] += z; deg[v] += z
    assert all(g[v] <= deg[v] <= f[v] and (deg[v]-g[v]) % 2 == 0 for v in range(n))
    return ans


def signed_quotient(n, edges, p, residue):
    """Construct an exact signed factor under the one-unit block criterion.

    p: required actual degree parity at every node. residue: dict from
    constrained nodes to required signed degree residue mod 4.
    Normal nodes have no negative incidence; constrained can have either sign.
    """
    G=nx.MultiGraph(); G.add_nodes_from(range(n))
    deg=[0]*n; neg=[0]*n
    for i,(u,v,a,b) in enumerate(edges):
        assert u!=v and (a==0 or u in residue) and (b==0 or v in residue)
        G.add_edge(u,v,key=i); deg[u]+=1; deg[v]+=1; neg[u]+=a; neg[v]+=b
    assert all((residue[v]+neg[v])%2==p[v] for v in residue)
    init=parity_bits(n,[(u,v) for u,v,_,_ in edges],p)
    bridges={next(iter(G[u][v])) for u,v in nx.bridges(G)}
    out=[None]*len(edges); bp=[0]*n; bt=[0]*n; bd=[0]*n; R=G.copy()
    for i in bridges:
        u,v,a,b=edges[i]; x=init[i]; out[i]=x
        for w,s in [(u,a),(v,b)]:
            bp[w]^=x; bt[w]+=x^s; bd[w]+=1
        R.remove_edge(u,v,key=i)
    for C0 in nx.connected_components(R):
        C=sorted(C0); idx={v:j for j,v in enumerate(C)}; N=len(C)
        rs=[i for u,v,i in R.subgraph(C).edges(keys=True)]; local=[]; mapping={}
        gg=[0]*N; ff=[0]*N; budget=0
        for v in C:
            j=idx[v]; d=deg[v]-bd[v]; q=p[v]^bp[v]
            if v in residue:
                hlist=[h for h in range(d+1) if (h+bt[v]-residue[v])%4==0]
                if not hlist:
                    return None
                h=min(hlist,key=lambda h:(abs(2*h-d),h)); budget+=abs(2*h-d)
                gg[j]=ff[j]=h
            else:
                if d==0 and q!=0:
                    return None
                gg[j]=q; ff[j]=d-(d-q)%2
        if budget>2:
            return None
        for i in rs:
            u,v,a,b=edges[i]; u0,v0=idx[u],idx[v]
            mapping[i]=(len(local),a)
            if a==b:
                local.append((u0,v0))
            else:
                local.extend([(u0,N),(N,v0)]); gg.append(1); ff.append(1); N+=1
        assert sum(ff)%2==0
        F=parity_factor(N,local,gg,ff)
        assert F is not None, ('factor theorem failed', edges, p, residue, C)
        for i in rs:
            j,a=mapping[i]; out[i]=F[j]^a
    actual=[0]*n; signed=[0]*n
    for x,(u,v,a,b) in zip(out,edges):
        assert x is not None
        actual[u]^=x; actual[v]^=x; signed[u]+=x^a; signed[v]+=x^b
    assert actual==p and all((signed[v]-h)%4==0 for v,h in residue.items())
    return out


def example():
    D=[(i,14+i) for i in range(3)]
    G=nx.Graph(); G.add_edges_from(D)
    G.add_edges_from((i,5) for i in range(3)); G.add_edges_from((i,6+i) for i in range(3))
    G.add_edges_from((i,j) for i in [3,4] for j in [6,7,8] if (i,j)!=(3,6))
    rows=[[14,15,16,18,19,20,21],[14,15,16,17,18],[14,15,19,20,21],
          [16,17,18,19,20],[14,15,16,17,21]]
    G.add_edges_from((i+9,j) for i,row in enumerate(rows) for j in row)
    G.add_edges_from((i+22,j+26) for i in range(4) for j in range(4) if i!=j and (i,j)!=(0,1))
    G.add_edges_from([(3,27),(22,6)])
    A=set(range(5))|set(range(9,14))|set(range(22,26))
    U=set(range(9))|set(range(22,30)); V=set(G)
    assert len(V)==30 and G.number_of_edges()==54 and len(A)==14 and len(U)==17
    assert all((u in A)!=(v in A) for u,v in G.edges())
    assert all(G.degree(v)%2==1 for v in V) and sum(G.degree(v)//2 for v in V)%2==1
    assert {tuple(sorted(e)) for e in G.edges() if (e[0] in U)!=(e[1] in U)}==set(D)
    assert nx.edge_connectivity(G)==2 and not list(nx.bridges(G))
    comps=list(nx.connected_components(G.subgraph(V-{v for e in D for v in e})))
    assert sorted(map(len,comps))==[1,10,13]
    clusters=[set(e) for e in D]+comps; idx={v:i for i,C in enumerate(clusters) for v in C}
    p=[(int(v in A)^int(v in U)^((G.degree(v)//2)%2)) for v in range(30)]
    E=[]; original=[]
    for u,v in G.edges():
        if idx[u]!=idx[v]:
            E.append((idx[u],idx[v],int(u in {14,15,16}),int(v in {14,15,16})))
            original.append((u,v))
    P=[sum(p[v] for v in C)%2 for C in clusters]
    res={i:sum(G.degree(v) for v in clusters[i])//2-1 for i in range(3)}
    X=signed_quotient(len(clusters),E,P,res); assert X is not None
    red={tuple(sorted(e)):x for e,x in zip(original,X)}; residual=p[:]
    for (u,v),x in red.items():
        residual[u]^=x; residual[v]^=x
    for C in clusters:
        W=sorted(C); I={v:i for i,v in enumerate(W)}; internal=list(G.subgraph(C).edges())
        z=parity_bits(len(W),[(I[u],I[v]) for u,v in internal],[residual[v] for v in W])
        red.update({tuple(sorted(e)):x for e,x in zip(internal,z)})
    w=[(G.degree(v)+2*sum(red[tuple(sorted((v,u)))] for u in G[v]))%8 for v in range(30)]
    assert all(w[u]!=w[v] for u,v in G.edges())
    assert all((w[u]-w[v])%8==4 for u,v in D)
    print('literal 30-vertex example:', sorted(e for e,x in red.items() if x), 'weights',w)


def random_diagnostics():
    rng=random.Random(520712); passed=0; with_bridges=0; nonzero=0
    for _ in range(1400):
        n=rng.randrange(2,10); Q=nx.MultiGraph(); Q.add_nodes_from(range(n))
        for v in range(1,n): Q.add_edge(v,rng.randrange(v))
        for j in range(rng.randrange(13)): Q.add_edge(*rng.sample(range(n),2))
        # Normal nodes may be odd.  Select constrained even nodes and signs.
        D={v for v in Q if Q.degree(v)%2==0 and rng.random()<0.65}
        edges=[(u,v,rng.randrange(2) if u in D else 0,rng.randrange(2) if v in D else 0) for u,v in Q.edges()]
        neg=[0]*n
        for u,v,a,b in edges: neg[u]+=a; neg[v]+=b
        res={v:Q.degree(v)//2 for v in D}; p=[(res[v]+neg[v])%2 if v in D else rng.randrange(2) for v in Q]
        if sum(p)%2:
            free=[v for v in Q if v not in D]
            if not free: continue
            p[free[0]]^=1
        out=signed_quotient(n,edges,p,res)
        br=list(nx.bridges(Q))
        if not br: assert out is not None
        if out is not None:
            passed+=1; with_bridges+=bool(br)
            if br and any(v in D for e in br for v in e): nonzero+=1
    print('random exact factor witnesses:',passed,'with bridges:',with_bridges,'with constrained bridge incidences:',nonzero)
    # Sharpness of the abstract one-unit half-offset budget (not a G counterexample).
    assert parity_factor(4,[(0,1),(1,2),(2,3),(3,0)],[0,2,1,1],[0,2,1,1]) is None


if __name__=='__main__':
    example(); random_diagnostics()
