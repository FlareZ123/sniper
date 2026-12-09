from fractions import Fraction as F
from itertools import combinations
import networkx as nx
import random

TAUS = [F(1,2),F(51,100),F(11,20),F(3,5),F(2,3),F(1)]
def jf(g):
    return sum((F(1,max(g.degree(u),g.degree(v))) for u,v in g.edges()), F(0))
def target(n,l,t):
    return t*(n-l)-t*t*F(2*n-3*l,2)
def clawfree(g):
    return all(any(g.has_edge(a,b) for a,b in combinations(c,2)) for v in g for c in combinations(g[v],3))
def simplicial(g,v):
    return all(g.has_edge(a,b) for a,b in combinations(g[v],2))

def check(g, counts):
    n=len(g); d=dict(g.degree()); l=sum(x==1 for x in d.values()); J=jf(g)
    assert nx.is_connected(g) and clawfree(g)
    for t in TAUS:
        assert J>target(n,l,t) or n==3 and t==1 and J==target(n,l,t)
    if n<=3: return
    for v in g:
        if d[v]==2 and not simplicial(g,v):
            a,b=g[v]
            if min(d[a],d[b])<=4:
                h=g.copy();h.remove_node(v);h.add_edge(a,b)
                assert nx.is_connected(h) and clawfree(h)
                assert sum(x==1 for _,x in h.degree())==l
                assert J-jf(h)==F(1,max(2,min(d[a],d[b])))
                counts['suppression']+=1
                return
    T={v for v in g if d[v]==2 and simplicial(g,v)}
    for t1,t2 in g.edges():
        if t1 in T and t2 in T:
            u=next(v for v in g[t1] if v!=t2)
            assert set(g[t2])=={u,t1}
            if n==4:
                assert J==F(3,2)
            else:
                h=g.copy();h.remove_nodes_from([t1,t2]);ll=sum(x==1 for _,x in h.degree());jj=jf(h)
                assert nx.is_connected(h) and clawfree(h)
                assert ll==l+(d[u]==3)
                assert J-jj>= (1 if d[u]==3 else F(1,2))
                assert all(J-jj>=target(n,l,t)-target(n-2,ll,t) for t in TAUS)
            counts['pair deletion']+=1
            return
    L={v for v in g if d[v]==1}
    X={v for v in g if d[v]==2 and not simplicial(g,v)}
    S={u for v in L|X for u in g[v]}
    C=g.subgraph(set(g)-L-X)
    assert len(S)==l+2*len(X)
    assert min(dict(C.degree()).values())>=2
    Q={v for v in C if v not in S|T and simplicial(g,v)}
    A={v for v in C if v not in S|T|Q and len(set(C[v])&T)==1}
    M={v for v in C if v not in S|T|Q and len(set(C[v])&T)>1}
    P=set(C)-S-T-Q-A-M
    assert all(not (set(C[v])&T) for v in P|Q)
    assert all(simplicial(C,v) for v in S|T|Q)
    assert all(d[v]>=3 for v in S|Q|A|P)
    for v in M:
        ts=set(C[v])&T
        assert len(ts)==2
        us=[next(w for w in C[t] if w!=v) for t in ts]
        if us[0]==us[1]:
            assert n==4 and J==F(5,3)
            counts['diamond']+=1
            return
        assert d[v]==4 and set(C[v])==ts|set(us)
    for v in S:
        assert len(set(C[v])&T)<=1
        if set(C[v])&T: assert d[v]==3
    x={v:(F(1,d[v]) if v in A|S else F(1,d[v]+1) if v in P|Q else F(1,2) if v in T else F(0)) for v in C}
    k={v:1 if v in S|Q|T else 2 for v in C}
    w={v:C.degree(v)+k[v] for v in C}
    s={v:sum((x[u] for u in C[v]),F(0)) for v in C}
    q={v:s[v]+k[v]*x[v] for v in C}
    gap={v:sum((x[u]**2 for u in C[v]),F(0))+2*sum((x[a]*x[b] for a,b in combinations(C[v],2) if C.has_edge(a,b)),F(0))-s[v]**2/k[v] for v in C}
    assert all(gap[v]>=0 for v in C)
    def key(u,v):return frozenset([u,v])
    R={key(u,v):F(1,max(d[u],d[v]))-(len(set(C[u])&set(C[v]))+2)*x[u]*x[v] for u,v in C.edges()}
    partners={key(*C[t]):t for t in T}
    assert len(partners)==len(T)
    for u,v in C.edges():
        r=R[key(u,v)]
        if u in T or v in T:
            t,a=(u,v) if u in T else (v,u)
            assert a in A|M|S and r==(F(1,4) if a in M else -x[a]/2)
        elif key(u,v) in partners:
            assert r>=(-x[u]*x[v] if u in A and v in A else 0)
        else: assert r>=0
    for tau in TAUS:
        b=tau-F(1,2)
        z={v:q[v]-tau*k[v] for v in C}
        cv={v:tau*(w[v]*x[v]-1)-w[v]*x[v]**2/2+(tau*tau/2 if v in T|Q else 0)+(x[v] if v in S else 0) for v in C}
        val={v:cv[v]+z[v]**2/(2*k[v])+gap[v]/2 for v in C}
        assert J-target(n,l,tau)==len(X)*(2*tau*tau-tau)+sum(val.values())+sum(R.values())
        for v in P:
            p=x[v]; nn=list(C[v]); a0=2*tau-2*p
            assert val[v]+sum(R[key(v,u)] for u in nn)/2>=0
            # Additional pointwise premises of the analytic ordinary-vertex proof.
            for u in nn:
                y=x[u]; c=len(set(C[v])&set(C[u])); rr=R[key(v,u)]
                if y>=p and rr<p*p: assert y==p and c==d[v]-1
                if y<p and c<d[v]-1: assert rr>=p*y>=y*y
            universal=[u for u in nn if len(set(C[v])&set(C[u]))==d[v]-1]
            mass=sum((x[u] for u in universal),F(0))
            assert gap[v]/2>=(2*mass*s[v]-mass**2)/4
            if d[v]==3: assert len(universal)<=1
        for t in T:
            u,v=C[t]; a=x[u]+x[v]
            sub=val[t]
            for h,j in [(u,v),(v,u)]:
                if h in A:
                    rr=sum((x[f] for f in C[h] if f not in {t,j}),F(0))
                    assert all(C.has_edge(f,f2) for f,f2 in combinations(set(C[h])-{t,j},2))
                    assert z[h]**2/4+gap[h]/2>=(a-b)**2/2
                    sub+=val[h]+R[key(t,h)]
                elif h in S:
                    sub+=cv[h]+R[key(t,h)]
                else:
                    assert h in M
                    sub-=b/2
            sub+=min(R[key(u,v)],F(0))
            assert sub>=0
            assert sub>0 or u in M or v in M
        assert all(cv[v]>=0 for v in Q|S)
    counts['core']+=1
    for name,V in [('S',S),('T',T),('Q',Q),('A',A),('M',M),('P',P)]: counts[name]+=len(V)

if __name__=='__main__':
    from collections import Counter
    counts=Counter(); atlas=[]
    for g in nx.graph_atlas_g():
        if 3<=len(g) and nx.is_connected(g) and clawfree(g):
            check(g,counts);atlas.append(g)
    print('atlas',len(atlas),dict(counts))
    rng=random.Random(931228)
    test=0
    # Line graphs of random connected simple and loopless multigraph roots.
    for i in range(500):
        n=rng.randrange(4,20); root=nx.Graph();root.add_nodes_from(range(n));
        for v in range(1,n):root.add_edge(v,rng.randrange(v))
        for _ in range(rng.randrange(n)):root.add_edge(*rng.sample(range(n),2))
        if i%2:
            root=nx.MultiGraph(root)
            for _ in range(rng.randrange(n)):
                root.add_edge(*rng.choice(list(root.edges())))
        g=nx.Graph(nx.line_graph(root));g.remove_edges_from(nx.selfloop_edges(g))
        check(g,counts);test+=1
    # Non-line claw-free graphs: complements of triangle-free graphs, including odd cycles.
    for i in range(250):
        n=rng.randrange(5,19); h=nx.empty_graph(n)
        for u,v in rng.sample(list(combinations(range(n),2)),n*(n-1)//2):
            if rng.random()<.30 and not set(h[u])&set(h[v]):h.add_edge(u,v)
        g=nx.complement(h)
        if nx.is_connected(g):check(g,counts);test+=1
    # Chains/cycles of triangles with vertices meeting two simplicial degree-two vertices.
    for n in range(3,15):
        for iscycle in [False,True]:
            h=nx.cycle_graph(n) if iscycle else nx.path_graph(n)
            es=list(h.edges());h.add_nodes_from(range(n,n+len(es)))
            for t,(u,v) in enumerate(es,n):h.add_edge(t,u);h.add_edge(t,v)
            # Claw-free unless a path endpoint has a peculiar degree-one role (still fine).
            assert clawfree(h);check(h,counts);test+=1
    print('generated',test,'cumulative',dict(counts))
    print('PASS exact fractions, six parameter values; no finite test is a proof premise')
