"""Exact signed trail-parity constructor for the C8 {1,3} palette.
Python 3 + NetworkX 3.x. Edge IDs, not endpoint pairs, distinguish parallels.
All arithmetic in the linear system is over F2; no SAT or floating point.
"""
from collections import defaultdict, Counter
from itertools import product
import random
import networkx as nx


def degrees(edges):
    d=Counter()
    for u,v in edges: d[u]+=1; d[v]+=1
    return d


def solve_linear(rows, n):
    """Rows are (bit mask, RHS); return a solution bit mask or None."""
    piv={}
    for a,b in rows:
        while a:
            i=a.bit_length()-1
            if i not in piv:
                piv[i]=(a,b); break
            x,y=piv[i]; a^=x; b^=y
        else:
            if b: return None
    x=0
    for i,(a,b) in sorted(piv.items()):
        if ((a&x).bit_count()&1)^b: x|=1<<i
    return x


def pair_decompose(edges, K, rng=None):
    """Pair all halfedges except one per odd root, producing oriented trails.
    A trail is (vertex sequence, edge-ID sequence), including closing vertex.
    """
    inc=defaultdict(list)
    for i,(u,v) in enumerate(edges):
        assert u!=v
        inc[u].append((i,0)); inc[v].append((i,1))
    mate={}; ends=[]
    for v,L in inc.items():
        if rng: rng.shuffle(L)
        assert len(L)%2==(v in K)
        if v in K: ends.append(L.pop())
        for a,b in zip(L[::2],L[1::2]): mate[a]=b;mate[b]=a
    used=set(); out=[]
    def walk(h):
        start=h; ids=[]; vs=[edges[h[0]][h[1]]]
        while h[0] not in used:
            i,j=h; used.add(i); ids.append(i); vs.append(edges[i][1-j]);
            h=mate.get((i,1-j))
            if h is None: break
        return vs,ids
    for h in ends:
        if h[0] not in used: out.append(walk(h))
    for i in range(len(edges)):
        if i not in used: out.append(walk((i,0)))
    assert len(used)==len(edges)
    return out


def splice_cycles(trails):
    """Splice all closed trails into open trails of a connected graph."""
    opened=[(v[:],e[:]) for v,e in trails if v[0]!=v[-1]]
    closed=[(v[:],e[:]) for v,e in trails if v[0]==v[-1]]
    assert opened
    while closed:
        done=False
        for a,(v,e) in enumerate(opened):
            vi={x:i for i,x in enumerate(v)}
            for b,(w,f) in enumerate(closed):
                common=set(vi).intersection(w[:-1])
                if not common: continue
                x=next(iter(common)); i=vi[x];j=w.index(x)
                nw=w[j:-1]+w[:j+1];nf=f[j:]+f[:j]
                opened[a]=(v[:i]+nw+v[i+1:],e[:i]+nf+e[i:])
                del closed[b];done=True;break
            if done:break
        assert done,"disconnected union of open and closed trails"
    return opened


def hub_trails(edges,K,hub):
    """Find edge-disjoint root-to-hub paths by integral max flow, then splice.
    Unit-capacity undirected edges are represented by two unit directed arcs;
    cancel opposing flows before extracting paths, with edge IDs preserved.
    """
    D=nx.DiGraph(); src=object(); bundles=defaultdict(list)
    for i,(u,v) in enumerate(edges):
        bundles[u,v].append(i);bundles[v,u].append(i)
    for (u,v),L in bundles.items(): D.add_edge(u,v,capacity=len(L))
    for k in K:D.add_edge(src,k,capacity=1)
    val,F=nx.maximum_flow(D,src,hub)
    if val!=len(K):return None
    R=nx.DiGraph()
    for (u,v),L in bundles.items():
        amount=max(0,F[u].get(v,0)-F[v].get(u,0))
        if amount:R.add_edge(u,v,ids=L[:amount])
    paths=[];used=set()
    for k in sorted(K):
        v=nx.shortest_path(R,k,hub);e=[]
        for a,b in zip(v,v[1:]):
            L=R[a][b]['ids'];i=L.pop();e.append(i);used.add(i)
            if not L:R.remove_edge(a,b)
        paths.append((v,e))
    out=[]
    for (v,e),(w,f) in zip(paths[::2],paths[1::2]):
        out.append((v+w[-2::-1],e+f[::-1]))
    rest=[i for i in range(len(edges)) if i not in used]
    for v,e in pair_decompose([edges[i] for i in rest],set()):
        out.append((v,[rest[j] for j in e]))
    return splice_cycles(out)


def exact_trail_solve(edges,K,P,c,trails):
    """Exact feasibility for this transition decomposition; return red bits.
    P maps even normal vertices to desired red parity. c is proper K-color.
    """
    d=degrees(edges);N=set(P);assert set(d)==set(K)|N
    assert all(d[v]%2==1 for v in K) and all(d[v]%2==0 for v in N)
    B={v:(d[v]//2)%2 for v in K}
    J=nx.Graph();J.add_nodes_from(K)
    for u,v in edges:
        if u in K and v in K:
            assert c[u]!=c[v]
            if B[u]==B[v]:J.add_edge(u,v)
    comp={v:i for i,C in enumerate(nx.connected_components(J)) for v in C}
    occ=defaultdict(list); H=nx.Graph(); dem={}; closed=[]
    for v in N:
        H.add_node(('n',v));dem['n',v]=(0,P[v]^(d[v]//2%2))
    seen=[]; endpoints=[]
    for j,(vs,es) in enumerate(trails):
        assert len(vs)==len(es)+1 and es
        for u,v,i in zip(vs,vs[1:],es):assert set(edges[i])=={u,v}
        seen+=es;t=('t',j);H.add_node(t);cl=vs[0]==vs[-1];closed.append(cl)
        if cl: demand=(0,len(es)%2);positions=range(len(es))
        else:
            u,v=vs[0],vs[-1];assert u in K and v in K;endpoints += [u,v]
            demand=((1<<comp[u])^(1<<comp[v]),(len(es)-1+c[u]+c[v])%2)
            positions=range(1,len(es))
        dem[t]=demand
        for i in positions:
            v=vs[i]
            if v in N:
                n=('n',v);H.add_edge(t,n);occ[t,n].append(i)
    assert sorted(seen)==list(range(len(edges))) and sorted(endpoints)==sorted(K)
    rows=[]
    for C in nx.connected_components(H):
        a=b=0
        for t in C:x,y=dem[t];a^=x;b^=y
        rows.append((a,b))
    X=solve_linear(rows,len(set(comp.values())))
    if X is None:return None
    rhs={t:((a&X).bit_count()%2)^b for t,(a,b) in dem.items()}
    # Solve incidence parity on each component by a spanning tree; at most
    # one visit on each used normal-trail pair needs the equal-spin relation.
    marks=defaultdict(set)
    for C in nx.connected_components(H):
        root=next(iter(C));tree=list(nx.bfs_edges(H,root))
        for a,b in reversed(tree):
            if rhs[b]:
                t,n=(a,b) if a[0]=='t' else (b,a)
                marks[t[1]].add(occ[t,n][0]);rhs[a]^=1;rhs[b]=0
        assert rhs[root]==0
    x=[None]*len(edges)
    for j,(vs,es) in enumerate(trails):
        cl=closed[j];z=0 if cl else c[vs[0]]^((X>>comp[vs[0]])&1)
        first=z
        for i,e in enumerate(es):
            if i:z^=(i not in marks[j])
            x[e]=z
        if cl:assert z^(0 not in marks[j])==first
        else:assert z==c[vs[-1]]^((X>>comp[vs[-1]])&1)
    r=Counter()
    for (u,v),b in zip(edges,x):r[u]+=b;r[v]+=b
    for v in N:assert r[v]%2==P[v]
    for v in K:assert abs(2*r[v]-d[v])==1
    for u,v in edges:
        if u in K and v in K:assert (d[u]+2*r[u]-d[v]-2*r[v])%8!=0
    return x


def brute_fixed(edges,K,P,c,trails):
    d=degrees(edges);N=set(P)
    for x in product(range(2),repeat=len(edges)):
        r=Counter()
        for (u,v),b in zip(edges,x):r[u]+=b;r[v]+=b
        if any(abs(2*r[v]-d[v])!=1 for v in K):continue
        if any(r[v]%2!=P[v] for v in N):continue
        if any((d[u]+2*r[u]-d[v]-2*r[v])%8==0 for u,v in edges if u in K and v in K):continue
        okay=True
        for vs,es in trails:
            cl=vs[0]==vs[-1]
            for i in (range(len(es)) if cl else range(1,len(es))):
                if vs[i] in K and x[es[i-1]]==x[es[i]]:okay=False;break
            if not okay:break
        if okay:return True
    return False


def lift_family(a,b):
    assert a>=3 and b>=3 and a%2==b%2==1 and (a+b)%4==0
    n=a+b;K=set(range(n));A=set(range(a));B=K-A
    h=n;c={v:int(v in B) for v in K}
    base=[(u,v) for u in sorted(A) for v in sorted(B)]
    attach=[(i,n+j) for j in range(n) for i in [j,(j+1)%n]]
    attach += [(i,n+j) for j in [n,n+1] for i in [0,1]]
    outer=[(n+j,n+(j+1)%(n+2)) for j in range(n+2)]
    edges=base+attach+outer;d=degrees(edges)
    assert len(set(map(frozenset,edges)))==len(edges)
    assert all(d[v]%2==1 for v in K) and all(d[v]==4 for v in range(n,2*n+2))
    assert sum(d[v]//2 for v in K)%2==1
    cc={n+j:j%2 for j in range(n+2)}
    assert (sum(c.values())+sum(cc.values()))%2==0
    p={v:(cc[v]+d[v]//2)%2 for v in cc}
    q=base+[(u,h) for u,v in attach]
    trails=hub_trails(q,K,h);assert trails
    red=exact_trail_solve(q,K,{h:sum(p.values())%2},c,trails);assert red is not None
    red=list(red)+[0]*len(outer)
    # Literal tree lift within the cycle: use all but the last edge.
    rem=dict(p)
    for (u,v),x in zip(edges,red):
        if v in p and u in K:rem[v]^=x
    off=len(base)+len(attach)
    for j in reversed(range(n+1)):
        u,v=outer[j];red[off+j]=rem[v];rem[u]^=rem[v]
    assert rem[n]==0
    r=Counter()
    for (u,v),x in zip(edges,red):r[u]+=x;r[v]+=x
    assert all((d[u]+2*r[u]-d[v]-2*r[v])%8 for u,v in edges)
    assert all(r[v]%2==p[v] for v in p)
    J=nx.Graph();J.add_edges_from((u,v) for u,v in base if (d[u]-d[v])%4==0)
    assert max(dict(J.degree()).values())>=3
    return len(edges)


def main():
    rng=random.Random(2104112);cases=0;good=bad=0;hubgood=0
    # Small arbitrary quotients with a prescribed bipartition. Parallel edges
    # are allowed to normals. Filter for odd roots, even normals, connectedness.
    for _ in range(12000):
        k=rng.choice([2,4,6]);n=rng.choice([1,2]);K=set(range(k));N=set(range(k,k+n))
        c={v:v%2 for v in K};poss=[(u,v) for u in K for v in K if u<v and c[u]!=c[v]]
        poss += [(u,v) for u in K for v in N]
        edges=[rng.choice(poss) for _ in range(rng.randrange(2,12))]
        d=degrees(edges);G=nx.Graph();G.add_nodes_from(K|N);G.add_edges_from(edges)
        if not nx.is_connected(G) or any(d[v]%2!=(v in K) for v in K|N):continue
        P={v:rng.randrange(2) for v in N};trails=pair_decompose(edges,K,rng)
        x=exact_trail_solve(edges,K,P,c,trails);truth=brute_fixed(edges,K,P,c,trails)
        assert (x is not None)==truth
        cases+=1;good+=truth;bad+=not truth
        if sum(d[v]//2 for v in K)%2:
            for h in N:
                t=hub_trails(edges,K,h)
                if t is not None:
                    assert exact_trail_solve(edges,K,P,c,t) is not None;hubgood+=1
    families=[]
    for a in range(3,30,2):
        for b in range(3,30,2):
            if (a+b)%4==0:families.append(lift_family(a,b))
    print(dict(seed=2104112,fixed_cases=cases,feasible=good,infeasible=bad,hub_cases=hubgood,literal_families=len(families),literal_edges=sum(families)))

if __name__=='__main__':main()
