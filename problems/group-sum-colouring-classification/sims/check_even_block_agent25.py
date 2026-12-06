"""Exact diagnostics for parity-marked chromatic specialization, Python 3 + networkx."""
import itertools as it
import math
from functools import lru_cache
import networkx as nx


def chromatic_values(g,kmax):
    n=len(g); N=1<<n
    masks=[sum(1<<j for j in g[i]) for i in range(n)]
    ind=[True]*N
    for s in range(1,N):
        b=s&-s; i=b.bit_length()-1
        ind[s]=ind[s^b] and not (masks[i]&s)
    prev=[1]+[0]*(N-1); result=[prev]
    for _ in range(kmax):
        cur=prev.copy()
        for s in range(1,N):
            t=s
            while t:
                if ind[t]:cur[s]+=prev[s^t]
                t=(t-1)&s
        result.append(cur); prev=cur
    return result


def signed_all(g,h):
    g=nx.convert_node_labels_to_integers(g,ordering='sorted')
    C=chromatic_values(g,h//2)[-1]; N=len(C)
    f=[C[s]*C[N-1-s] for s in range(N)]
    k=1
    while k<N:
        for i in range(0,N,2*k):
            for j in range(i,i+k):f[j],f[j+k]=f[j]+f[j+k],f[j]-f[j+k]
        k*=2
    return f


def block_marks(g,B,S):
    t=g.copy(); t.remove_edges_from(g.subgraph(B).edges())
    return sum(1<<i for i,v in enumerate(sorted(B))
               if len(nx.node_connected_component(t,v)&S)%2)


def nbc_profile(g,S):
    edges=sorted(tuple(sorted(e)) for e in g.edges()); n=len(g)
    coeff=[0]*n
    for es in it.combinations(range(len(edges)),n-1):
        T=nx.Graph();T.add_nodes_from(g);T.add_edges_from(edges[i] for i in es)
        if not nx.is_tree(T):continue
        es=set(es)
        if any(all(edges.index(tuple(sorted(e)))>i for e in zip(path,path[1:]))
               for i,(u,v) in enumerate(edges) if i not in es
               for path in [nx.shortest_path(T,u,v)]):continue
        k=0
        for i in es:
            u,v=edges[i];T.remove_edge(u,v)
            C=nx.node_connected_component(T,u)
            if not len(C&S)%2 and all(j>=i for j,(x,y) in enumerate(edges)
                                      if (x in C)!=(y in C)):k+=1
            T.add_edge(u,v)
        coeff[k]+=1
    return coeff


def cycle_value(g,S,h):
    cyc=nx.cycle_basis(g)[0]; p=a=0
    for v in cyc:
        p^=int(v in S);a+=p
    assert p==0
    b=len(cyc)-a
    return (-1)**len(cyc)*((1-h)**a+(1-h)**b+h-2)


def fall(a,k):return math.prod(range(a-k+1,a+1)) if a>=k else 0


def make_root(h):
    a=math.isqrt(h+1);b=(h+a)//a;t=a*b-(h+1)
    r,s=a-1,b-1;k=r+s-t
    U=list(range(r));V=list(range(r-t,k))
    assert len(V)==s and len(set(U)&set(V))==t
    g=nx.complete_graph(k)
    for i in range(1,k):g.add_edges_from([(0,k+i-1),(i,k+i-1)])
    x,y,z=2*k-1,2*k,2*k+1
    g.add_edges_from([(x,y),(0,z)])
    g.add_edges_from((x,u) for u in U);g.add_edges_from((y,v) for v in V)
    assert k<=h//2 and r*s+k==h and len(g)==2*k+2
    return g,k,r,s


def build_formula(h,phi,psi,nxvar,nyvar):
    # CNFs use signed 1-based literals. Selector last.
    z=nxvar+nyvar+1
    clauses=[[-z]+C for C in phi]
    clauses += [[z]+[(1 if l>0 else -1)*(abs(l)+nxvar) for l in C] for C in psi]
    clauses += [[-z,-j] for j in range(nxvar+1,z)] + [[z,-j] for j in range(1,nxvar+1)]
    g=nx.complete_graph(h);m=h//2;a=0;b=m;c=m+1;S=set();nv=h
    def listvertex(L):
        nonlocal nv
        u=nv;nv+=1;g.add_node(u);g.add_edges_from((u,i) for i in range(h) if i not in L);return u
    for i in range(1,m):
        u=nv;nv+=1;g.add_edges_from([(0,u),(i,u)]);S.add(u)
    vars={}
    for i in range(1,z+1):
        u=listvertex({a,c});v=listvertex({a,c});g.add_edge(u,v);vars[i]=u;vars[-i]=v
    S.add(vars[z])
    for C in clauses:
        u=listvertex({a,b});S.add(u);g.add_edges_from((u,vars[l]) for l in C)
    if len(S)%2:S.add(a)
    orig=len(g);U=set(g)-S
    for v in sorted(U):g.add_edge(v,nv);nv+=1
    assert len(g)%2==0 and nx.is_connected(g)
    const=(-1)**len(U)*2*math.factorial(m)**2*(-2)**(m-1)*(-1)**len(clauses)
    return g,const,orig


def literal_signed(g,h):
    # Generic elimination recursion: no gadget-specific identity. Eliminate degree-one
    # vertices by summing their allowed signs, and then branch on actual proper colours.
    g=g.copy();marks={v:1 for v in g};factor=1
    while len(g)>1:
        leaf=next((v for v in g if g.degree(v)==1),None)
        if leaf is None:break
        w=next(iter(g[leaf]));g.remove_node(leaf)
        if marks[leaf]:factor=-factor;marks[w]^=1
        else:factor*=h-1
    # Most-constrained variable ordering; cache components with the same available sets.
    neigh={v:set(g[v]) for v in g};sgn=[1]*(h//2)+[-1]*(h//2)
    @lru_cache(None)
    def rec(state):
        if not state:return 1
        avail=dict(state);v=min(avail,key=lambda x:(avail[x].bit_count(),-len(neigh[x]&avail.keys()),x))
        mask=avail.pop(v);total=0
        while mask:
            bit=mask&-mask;mask^=bit;col=bit.bit_length()-1
            nxt=tuple((u,M&~bit if u in neigh[v] else M) for u,M in avail.items())
            if all(M for _,M in nxt):total+=(sgn[col] if marks[v] else 1)*rec(nxt)
        return total
    return factor*rec(tuple((v,(1<<h)-1) for v in sorted(g)))


def sat_count(cnf,n):
    return sum(all(any(vals[abs(l)-1]==(l>0) for l in C) for C in cnf) for vals in it.product([False,True],repeat=n))


def main():
    blocks=noncancel=nbc=cycles=roots=literal=0
    for g in nx.graph_atlas_g():
        if not len(g) or not nx.is_connected(g):continue
        n=len(g);Bs=list(nx.biconnected_components(g))
        for h in (4,6,8):
            F=signed_all(g,h);Bvals=[signed_all(g.subgraph(B),h) for B in Bs]
            for mask in range(1<<n):
                if mask.bit_count()%2:continue
                S={i for i in range(n) if mask>>i&1}
                if Bs:
                    prod=math.prod(V[block_marks(g,B,S)] for B,V in zip(Bs,Bvals))
                    assert F[mask]*h**(len(Bs)-1)==prod
                    blocks+=1
                if nx.is_bipartite(g):assert F[mask]//h%2==1;noncancel+=1
                if n>=3 and all(g.degree(v)==2 for v in g):assert F[mask]==cycle_value(g,S,h);cycles+=1
                if h==4 and n<=5:
                    p=nbc_profile(g,S)
                    assert F[mask]==(-1)**(n-1)*h*sum(c*(1-h)**k for k,c in enumerate(p));nbc+=1
    for h in range(4,10002,2):
        a=math.isqrt(h+1);b=(h+a)//a;t=a*b-(h+1);r,s=a-1,b-1;k=r+s-t
        assert 0<=t<=r<=s and k<=h//2 and r*s+k==h and 2*k+2<=4*a+2
        roots+=1
    for h in range(4,22,2):
        g,k,r,s=make_root(h)
        # Literal vertex-color recursion is exponential in the clique; use subset DP only for small n.
        if len(g)<=12:
            for q in (4,6,8,10):
                if len(g)>10 and q>6:continue
                val=signed_all(g,q)[-1]
                assert val==(-1)**k*2**k*fall(q//2,k)*(r*s+k-q);literal+=1
    formulas=[([],0),([[]],0),([],1),([[1]],1),([[-1]],1),([[1],[-1]],1),([[1,-1]],1),([[1,2],[-1,-2]],2)]
    reductions=0
    for (phi,n),(psi,m) in it.product(formulas,repeat=2):
        if n+m>2:continue
        g,c,_=build_formula(4,phi,psi,n,m)
        expected=c*(sat_count(phi,n)-sat_count(psi,m))
        assert literal_signed(g,4)==expected,(phi,psi,expected)
        reductions+=1
    print('PASS',dict(blocks=blocks,bipartite_noncancellation=noncancel,nbc=nbc,cycles=cycles,root_parameters=roots,root_literal=literal,cnf_reductions=reductions))

if __name__=='__main__':main()
