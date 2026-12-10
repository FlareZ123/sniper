"""Exact rational diagnostics for the weighted class port formula (not a proof)."""
from fractions import Fraction as F
from itertools import combinations
from random import Random
import networkx as nx


def green(G, R):
    V = list(G); n = len(V)-1; at = {v:i for i,v in enumerate(V)}
    A = [[F(0) for _ in range(2*n)] for _ in range(n)]
    for i in range(n): A[i][n+i] = 1
    for u,v in G.edges():
        i,j = at[u],at[v]; c = 1/R[frozenset((u,v))]
        if i<n: A[i][i] += c
        if j<n: A[j][j] += c
        if i<n and j<n: A[i][j] -= c; A[j][i] -= c
    for j in range(n):
        i = next(i for i in range(j,n) if A[i][j]); A[i],A[j] = A[j],A[i]
        p = A[j][j]; A[j] = [a/p for a in A[j]]
        for i in range(n):
            if i!=j and A[i][j]:
                p=A[i][j]; A[i]=[a-p*b for a,b in zip(A[i],A[j])]
    def g(u,v):
        i,j=at[u],at[v]; return A[i][n+j] if i<n and j<n else F(0)
    def res(u,v): return g(u,u)+g(v,v)-2*g(u,v)
    def port(q,v,u): return (g(u,q)-g(u,v)-g(v,q)+g(v,v))/R[frozenset((u,v))]
    return res,port


def classes(G):
    edges=list(G.edges()); groups=[{i} for i in range(len(edges))]
    for i,j in combinations(range(len(edges)),2):
        H=G.copy(); H.remove_edges_from([edges[i],edges[j]])
        if not nx.is_connected(H):
            a=groups[i]|groups[j]
            for k in a: groups[k]=a
    return [[edges[i] for i in sorted(C)] for k,C in enumerate(groups) if len(C)>1 and k==min(C)]


def diagnose(G, R):
    res,port=green(G,R); K=0; roots=0; cc=classes(G)
    for C in cc:
        H=G.copy(); H.remove_edges_from(C); cs=list(nx.connected_components(H)); assert len(cs)==len(C)
        gap=F(0); ell=sum(R[frozenset(e)] for e in C); r=len(C)
        for U in cs:
            pp=[v for u,w in C for v in (u,w) if v in U]; assert len(pp)==2
            if pp[0]!=pp[1]: gap+=green(H.subgraph(U),R)[0](*pp)
        L=ell+gap; o=ell/L; D=r*(1-o)
        for u,v in C:
            z=R[frozenset((u,v))]; assert res(u,v)/z==1-z/L
        assert (r-1)*o+o+D==r
        for q in G:
            J=sum(R[frozenset((u,v))]*(port(q,v,u)**2+port(q,u,v)**2) for u,v in C)
            assert 2*ell/3-D/3-o<=J<=2*ell/3+D/3
            roots+=1
        K+=1
    return K,roots


def interval_tests(rng, n=5000):
    for _ in range(n):
        r=rng.randint(2,20); edges=[F(rng.randint(1,20),20) for _ in range(r)]
        gaps=[F(rng.randint(0,100),rng.randint(1,10)) for _ in range(r)]
        alpha=F(rng.randrange(11),10); x=alpha*gaps[-1]; ell=sum(edges); R=sum(gaps); L=ell+R
        J=F(0); integral=F(0); err=F(0)
        for k,z in enumerate(edges):
            y=L-x-z
            J+=z*(x*x+y*y)/(L*L)
            integral+=(z*(x*x+y*y)+(x+y)*z*z+2*z*z*z/3)/(L*L)
            err+=z*z/L-z*z*z/(3*L*L)
            x+=z+gaps[k]
        assert integral-J==err and 0<=err<=ell/L
        assert abs(integral-2*ell/3)<=ell*R/(3*L)
        assert 2*ell/3-r*R/(3*L)-ell/L<=J<=2*ell/3+r*R/(3*L)


def main():
    rng=Random(104442); interval_tests(rng)
    gs=[G for G in nx.graph_atlas_g() if len(G)>1 and nx.is_connected(G) and not list(nx.bridges(G))]
    count=roots=0
    for G in gs:
        R={frozenset(e):F(rng.randint(1,20),20) for e in G.edges()}
        a,b=diagnose(G,R); count+=a; roots+=b
    # A heterogeneous actual minimum-degree >=3 necklace with unequal blocks and ports.
    G=nx.Graph(); blocks=[]; z=0
    for n in (4,5,6,7):
        vs=list(range(z,z+n)); z+=n; blocks.append(vs); G.add_edges_from(combinations(vs,2))
    for i,vs in enumerate(blocks): G.add_edge(vs[0],blocks[(i+1)%len(blocks)][1])
    R={frozenset((u,v)):1-F(1,G.degree(u))-F(1,G.degree(v)) for u,v in G.edges()}
    a,b=diagnose(G,R); count+=a; roots+=b
    print(f'PASS 5000 rational interval cases; {len(gs)} bridgeless atlas graphs + irregular necklace; {count} classes, {roots} exact rooted class inequalities')


if __name__=='__main__': main()
