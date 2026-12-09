#!/usr/bin/env python3
"""Exact degree-three SNF of monic cubic graph rings over anchor coefficients.
Literal relation rows, independent of the analytic elimination order. Also checks
square-complex incidence presentations of explicit cyclic Moore complexes.
"""
from collections import defaultdict, Counter
from itertools import combinations, combinations_with_replacement
import heapq, random, math, sys
import networkx as nx
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form


def torsion_snf(rows, ncols=None):
    """Integer unit-pivot elimination followed by exact Smith normal form.
    Sparse row keys may be arbitrary hashable monomials. Each unit pivot
    removes one row and one column by unimodular operations; untouched
    columns are free. We need only the nonunit invariant factors.
    """
    rr = {i: dict((k,v) for k,v in row.items() if v) for i,row in enumerate(rows)}
    rr = {i: row for i,row in rr.items() if row}
    cc = defaultdict(set)
    q = []
    def push(i):
        if i in rr and any(abs(x)==1 for x in rr[i].values()):
            heapq.heappush(q, (len(rr[i]),i))
    for i,row in rr.items():
        for c in row: cc[c].add(i)
        push(i)
    pivots=0
    while q:
        k,i = heapq.heappop(q)
        if i not in rr or len(rr[i]) != k: continue
        row=rr[i]
        units=[c for c,a in row.items() if abs(a)==1]
        if not units: continue
        c=min(units, key=lambda x:len(cc[x]))
        inv=row[c]
        for j in list(cc[c]):
            if j==i: continue
            dst=rr[j];a=dst[c]*inv
            for u,b in row.items():
                old=dst.get(u,0);new=old-a*b
                if new:
                    dst[u]=new
                    if not old:cc[u].add(j)
                elif old:
                    del dst[u];cc[u].remove(j)
            if dst:push(j)
            else:del rr[j]
        for u in row:cc[u].remove(i)
        del rr[i];pivots+=1
    cols={c for row in rr.values() for c in row}
    if not rr:return (),pivots,ncols-pivots if ncols is not None else None
    colnum={c:i for i,c in enumerate(sorted(cols))}
    dense=[[0]*len(cols) for _ in rr]
    for row,d in zip(rr.values(),dense):
        for c,v in row.items():d[colnum[c]]=v
    D=smith_normal_form(Matrix(dense),domain=ZZ)
    nz=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
    return tuple(a for a in nz if a>1),pivots+len(nz),ncols-pivots-len(nz) if ncols is not None else None


def cubic_rows(H,k):
    """C = Z[x_0,...,x_{k-1}] through degree 3; f(T)=h_3(x,T).
    For k=m-3 these are exactly the iterated anchor coefficients: all
    coefficient-algebra defining equations have degree >=4.
    """
    H=nx.convert_node_labels_to_integers(H)
    X=tuple(range(k));v=list(range(k,k+len(H)))
    for z in v:
        yield {t:1 for t in combinations_with_replacement((*X,z),3)}
    for a,b in H.edges():
        a,b=v[a],v[b]
        d=list(combinations_with_replacement(sorted((*X,a,b)),2))
        for z in range(k+len(H)):
            yield dict(Counter(tuple(sorted((*t,z))) for t in d))


def square_rows(H):
    """Orient all edges A->B and include every square boundary once."""
    H=nx.convert_node_labels_to_integers(H)
    side=nx.bipartite.color(H)
    A=[v for v in H if side[v]==0]
    for u,w in combinations(A,2):
        for v,z in combinations(sorted(set(H[u])&set(H[w])),2):
            yield {(u,v):1,(w,v):-1,(w,z):1,(u,z):-1}


def square_torsion(H):
    return torsion_snf(square_rows(H),H.number_of_edges())[0]


def degree3_torsion(H,k):
    return torsion_snf(cubic_rows(H,k),math.comb(k+len(H)+2,3))


def moore_complex(N):
    """Simplicial mapping cone of degree N circle map, all triangles.
    Target triangle is the boundary, not a 2-simplex. Domain has 3N edges.
    """
    assert N>=2
    a=list(range(3));b=list(range(3,3+3*N));c=3+3*N
    faces=[]
    for i,u in enumerate(b):
        v=b[(i+1)%len(b)];p=a[i%3];q=a[(i+1)%3]
        faces.extend([(u,v,q),(u,p,q),(c,u,v)])
    return c+1,faces


def binary_complex(numbers):
    """Wedge logarithmic mapping cones: g_i=2g_(i-1), final bit sum=0.
    Counts depend on sum of binary lengths, not on the orders themselves.
    """
    nxt=1;faces=[];K=B=0
    for N in numbers:
        assert N>=2
        k=N.bit_length()-1;bits=[i for i in range(k+1) if N>>i&1]
        K+=k;B+=len(bits)
        loops=[]
        for _ in range(k+1):
            loops.append([0,nxt,nxt+1]);nxt+=2
        words=[[(i,1),(i-1,-1),(i-1,-1)] for i in range(1,k+1)]
        words.append([(i,1) for i in bits])
        for word in words:
            path=[]
            for i,sgn in word:
                a,b,c=loops[i];path.extend((a,b,c) if sgn==1 else (a,c,b))
            dom=list(range(nxt,nxt+len(path)));nxt+=len(path);apex=nxt;nxt+=1
            for i,u in enumerate(dom):
                j=(i+1)%len(dom);v=dom[j];a,b=path[i],path[j]
                assert a!=b
                faces.extend(((u,v,b),(u,a,b),(apex,u,v)))
    assert nxt==12*K+3*B+3*len(numbers)+1
    assert len(faces)==27*K+9*B
    assert len({tuple(sorted(x)) for x in faces})==len(faces)
    return nxt,faces


def incidence(n,faces):
    H=nx.Graph();H.add_nodes_from(range(n+len(faces)))
    for i,f in enumerate(faces):
        for v in f:H.add_edge(v,n+i)
    return H


def split_subcubic(H):
    """One clone per original incidence, equality edges as length-two paths."""
    G=nx.Graph();ports={};clones={};idx=0;eq=0
    for v in H:
        nbr=list(H[v]);xs=list(range(idx,idx+max(1,len(nbr))));idx+=len(xs)
        clones[v]=xs;G.add_nodes_from(xs)
        for w,x in zip(nbr,xs):ports[v,w]=x
        for x,y in zip(xs,xs[1:]):
            z=idx;idx+=1;G.add_edges_from(((x,z),(z,y)));eq+=1
    for u,v in H.edges():G.add_edge(ports[u,v],ports[v,u])
    return G,eq


def odd_subdivide(H,k):
    G=nx.Graph();G.add_nodes_from(H);idx=max(H,default=-1)+1
    for u,v in H.edges():
        p=[u]+list(range(idx,idx+2*k))+[v];idx+=2*k
        G.add_edges_from(zip(p,p[1:]))
    return G


def main():
    ct=Counter()
    for H in nx.graph_atlas_g():
        if len(H)>6 or not nx.is_bipartite(H):continue
        q=square_torsion(H)
        for k in range(5):
            ans=degree3_torsion(H,k)
            assert ans[0]==q,(H.edges(),k,ans,q)
            ct['atlas']+=1
    rng=random.Random(6312)
    for a,b in [(4,4),(5,5),(6,7),(8,8),(10,10)]:
        for _ in range(16):
            H=nx.bipartite.random_graph(a,b,rng.choice([.2,.35,.55,.75]),seed=rng.randrange(1<<32))
            q=square_torsion(H)
            for k in (0,1,3,6):
                assert degree3_torsion(H,k)[0]==q
                ct['random']+=1
    for N in (2,3,4,5,7,8,11,16,19,25,32):
        n,faces=moore_complex(N);H=incidence(n,faces)
        assert square_torsion(H)==(N,)
        ct['moore_square']+=1
        for k in ((0,1,2,4,7) if N<=8 else (0,1,4) if N<=19 else (0,)):
            ans=degree3_torsion(H,k)
            assert ans[0]==(N,),(N,k,ans)
            ct['moore_cubic']+=1
        if N<=8:
            for k in (0,1,3):
                G=H.copy();side=nx.bipartite.color(H);B=[v for v in H if side[v]==1]
                for i in range(k):
                    x=len(G);G.add_node(x);G.add_edges_from((x,v) for v in B)
                S,eq=split_subcubic(G);L=odd_subdivide(S,2)
                assert nx.is_connected(L) and nx.is_bipartite(L) and max(dict(L.degree()).values())<=3
                assert len(S)==sum(max(1,d) for _,d in G.degree())+eq
                assert L.number_of_edges()==5*S.number_of_edges()
                ct['graph_construction']+=1
        print('Moore N',N,'PASS',dict(ct),flush=True)
    for orders in [(2,),(3,),(4,),(5,),(7,),(11,),(25,),(64,),(127,),(257,),
                   (2**16-1,),(2**32-5,),(2**64-59,),(2,4,8),(3,9,27),(2,3,5),(12,18)]:
        n,faces=binary_complex(orders);H=incidence(n,faces)
        D=smith_normal_form(Matrix.diag(*orders),domain=ZZ)
        expected=tuple(abs(int(D[i,i])) for i in range(len(orders)) if abs(int(D[i,i]))>1)
        assert square_torsion(H)==expected,(orders,expected,square_torsion(H))
        ct['binary_square']+=1
        if len(H)<=200:
            for k in (0,1,4):
                assert degree3_torsion(H,k)[0]==expected
                ct['binary_cubic']+=1
        print('binary',orders,len(H),'vertices PASS',flush=True)
    print('PASS',dict(ct),flush=True)
if __name__=='__main__':main()
