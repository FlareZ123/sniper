"""Finite diagnostics for the asymmetric-corona purity/counting reduction."""
from itertools import product
from collections import Counter
from fractions import Fraction
import networkx as nx

def bit(i): return 1 << i

def minimal_generators(n, close):
    good = bytearray(close(s) for s in range(1 << n))
    return [s for s,g in enumerate(good) if g and all(not good[s ^ bit(i)] for i in range(n) if s & bit(i))]

def lazy(rows, n):
    full=(1<<n)-1
    def close(s):
        while s!=full:
            old=s
            for row in rows:
                w=row&~s
                if w and not w&(w-1): s|=w
            if s==old:return False
        return True
    return close

def compressed(J):
    n=len(J);full=(1<<(3*n))-1;xm=(1<<n)-1
    U=[bit(n+i)|bit(2*n+i)|sum(bit(j) for j in J[i]) for i in range(n)]
    def close(s):
        while s!=full:
            old=s
            s|=(s&xm)<<n
            for i,u in enumerate(U):
                if u&~s==0:s|=bit(i)
            for i,u in enumerate(U):
                w=u&~s
                if w and not w&(w-1):s|=w
            if old==s:return False
        return True
    return close

def incidence(J):
    n=len(J);H=J.copy();H.add_edges_from((i,i+n) for i in range(n));N=2*n
    # rows d_i, e_i; columns a_i, b_i
    rows=[]
    for i in range(N):rows.append(bit(2*i)|sum(3<<(2*j) for j in H[i]))
    for i in range(N):rows.append(3<<(2*i))
    cols=[sum(bit(r) for r,row in enumerate(rows) if row&bit(c)) for c in range(2*N)]
    return H,rows,cols

def product_weight(s,weights):
    w=1
    for i,a in enumerate(weights):
        if s&bit(i):w*=a
    return w

def independent_counts(J):
    n=len(J);out=[0]*(n+1)
    for s in range(1<<n):
        if not any(s&bit(i) and s&bit(j) for i,j in J.edges):out[s.bit_count()]+=1
    return out

def polynomial_eval(coeff,x):return sum(c*x**i for i,c in enumerate(coeff))

def interp_eval(points,x):
    out=Fraction(0)
    for i,(a,b) in enumerate(points):
        term=b
        for j,(c,_) in enumerate(points):
            if i!=j:term*=Fraction(x-c,a-c)
        out+=term
    return out

def weighted_experiment(J,B):
    n=len(J);H,rows,cols=incidence(J);N=2*n
    L=n+3
    inc=[(r,c) for r,row in enumerate(rows) for c in range(2*N) if row&bit(c)]
    base={e:L for e in inc}
    target=max(2+L*(2*H.degree(i)+3) for i in range(n))
    leaf=2+5*L
    for i in range(n):base[N+i,2*i]+=target-(2+L*(2*H.degree(i)+3))
    rw0=None;points=[];coeff=independent_counts(J)
    for t in range(n+1):
        weights=base.copy()
        for i in range(n):
            weights[i,2*i]+=t
            weights[i,2*(i+n)]-=t
        assert min(weights.values())>=3
        rw=[1]*len(rows);cw=[1]*len(cols)
        for (r,c),l in weights.items():rw[r]+=l;cw[c]+=l
        if rw0 is None:rw0=rw
        assert rw==rw0
        assert all(cw[2*i]+cw[2*i+1]==target+t for i in range(n))
        assert all(cw[2*(i+n)]+cw[2*(i+n)+1]==leaf-t for i in range(n))
        crw=[rw[i]+rw[N+i+n] for i in range(n)]+[rw[i+n] for i in range(n)]+[rw[N+i] for i in range(n)]
        C=sum(product_weight(s,crw) for s in B)
        P=sum(c*(target+t)**(n-k)*(leaf-t)**k for k,c in enumerate(coeff))
        F=Fraction(C*P,(target+t)**n)
        points.append((Fraction(leaf-t,target+t),F))
    assert interp_eval(points,0)==C
    assert interp_eval(points,1)/C==sum(coeff)
    return len(points)

def direct_ordinary(rows,cols):
    m=len(rows);n=len(cols);N=n+2*m
    A=[0]*N
    for r,row in enumerate(rows):
        for j in range(2):
            u=n+2*r+j;A[u]=row
            for c in range(n):
                if row&bit(c):A[c]|=bit(u)
    full=(1<<N)-1
    def close(s):
        while s!=full:
            old=s
            for i,a in enumerate(A):
                if s&bit(i):
                    w=a&~s
                    if w and not w&(w-1):s|=w
            if s==old:return False
        return True
    return minimal_generators(N,close)

cases=masks=gens=points=actual=0
for J in nx.graph_atlas_g():
    if not 1<=len(J)<=5 or not nx.is_connected(J):continue
    J=nx.convert_node_labels_to_integers(J);n=len(J)
    B=minimal_generators(3*n,compressed(J))
    assert B and {s.bit_count() for s in B}=={n}
    cases+=1;masks+=1<<(3*n);gens+=len(B)
    H,rows,cols=incidence(J)
    # In a connected corona incidence graph, deletion of every vertex stays connected.
    G=nx.Graph();G.add_nodes_from(range(len(rows)+len(cols)))
    G.add_edges_from((r,len(rows)+c) for r,row in enumerate(rows) for c in range(len(cols)) if row&bit(c))
    assert nx.node_connectivity(G)==2
    points+=weighted_experiment(J,B)
    if n<=3:
        P=minimal_generators(4*n,lazy(rows,4*n));T=minimal_generators(4*n,lazy(cols,4*n))
        assert {s.bit_count() for s in P}=={n} and {s.bit_count() for s in T}=={n}
        assert len(P)==sum(independent_counts(J))*2**n
        assert len(T)==sum(2**(s&((1<<n)-1)).bit_count() for s in B)
        actual+=2*(1<<(4*n))
        if n==1:
            S=direct_ordinary(rows,cols)
            assert len(S)==2**(4*n-n)*len(P)*len(T)==128
            assert {s.bit_count() for s in S}=={6}
print('PASS',cases,'connected atlas sources',masks,'compressed masks',gens,'minimal generators',points,'interpolation values',actual,'uncompressed lazy masks; direct ordinary 4096 masks, 128 seeds of size 6')
