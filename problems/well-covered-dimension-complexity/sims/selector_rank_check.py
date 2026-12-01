"""Independent exact regression for the selector reduction (NetworkX graph atlas).
Run with Python 3 and networkx. No floating point rank tests are used.
"""
from math import gcd
from functools import reduce
import networkx as nx

def selector(X):
    H = nx.disjoint_union(nx.convert_node_labels_to_integers(X), nx.disjoint_union(nx.path_graph(2), nx.path_graph(2)))
    t = len(H)
    R = H.copy()
    R.add_nodes_from(range(t, 2*t+1))
    R.add_edges_from((t+i,t+j) for i in range(t) for j in range(i+1,t))
    R.add_edges_from((t+i,j) for i in range(t) for j in range(t) if i!=j)
    R.add_edges_from((2*t,i) for i in range(t))
    return H,R

def maximal_sets(G):
    return list(map(frozenset,nx.find_cliques(nx.complement(G))))

def rank_integer(rows):
    # Maintain echelon basis with primitive integer rows (valid over Q).
    basis = {}
    for row in rows:
        a=list(row)
        for p,b in sorted(basis.items()):
            if a[p]:
                x,y=b[p],a[p]
                a=[x*u-y*v for u,v in zip(a,b)]
                g=reduce(gcd,a,0)
                if g: a=[u//g for u in a]
        if any(a):
            p=next(i for i,v in enumerate(a) if v)
            if a[p]<0: a=[-v for v in a]
            basis[p]=a
    return len(basis)

def dimension(G,mis):
    v=list(G)
    a=mis[0]
    return len(v)-rank_integer(([int(j in s)-int(j in a) for j in v] for s in mis[1:]))

def main():
    count=pos=neg=0
    for X in nx.graph_atlas_g():
        H,R=selector(X)
        t=len(H)
        A=maximal_sets(H);B=maximal_sets(R)
        expected=set(A)|{frozenset((t+i,i)) for i in range(t)}|{frozenset((t+i,2*t)) for i in range(t)}
        assert set(B)==expected
        wc=len(set(map(len,A)))==1
        assert nx.diameter(R)<=2
        assert dimension(R,B)==int(wc)
        if wc:
            alpha=len(A[0]);w=[1]*t+[alpha-1]*t+[1]
            assert all(x>0 for x in w)
            assert len({sum(w[i] for i in S) for S in B})==1
            pos+=1
        else: neg+=1
        # Universal addition preserves the dimension, also for zero dimension.
        U=R.copy();z=len(R);U.add_node(z);U.add_edges_from((z,i) for i in R)
        assert dimension(U,maximal_sets(U))==int(wc)
        count+=1
    print(f'{count} atlas graphs checked; positive {pos}; zero {neg}; every maximal-set classification, exact rank, diameter, positive generator, and universal-vertex check passed.')

if __name__=='__main__':main()
