#!/usr/bin/env python3
"""Independent exact diagnostic for the forest-cone module decomposition.

Usage: python forest_cone_check.py
Requires networkx and sympy. Direct matrices are the *unshifted* d0
transposes in bounded-degree monomial bases, not the forest recurrence.
"""
from collections import Counter
from itertools import product
import networkx as nx
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form


def add(a,b):
    c=Counter(a); c.update(b); return +c


def mul(a,b):
    c=Counter()
    for i,x in a.items():
        for j,y in b.items(): c[i+j]+=x*y
    return +c


def power(a,k):
    b=Counter({0:1})
    for _ in range(k): b=mul(a,b)
    return b


def shift(a,j): return Counter({i+j:x for i,x in a.items()})


def params(m):
    A=Counter({i:1 for i in range(m-2)})
    B=add(A,{m-2:1})
    return A,B


def recurrence(H,m):
    if len(H)==0: return Counter({0:1})
    A,B=params(m)
    v=min(H,key=H.degree)
    nbr=list(H[v])
    if not nbr: return mul(B,recurrence(H.subgraph(set(H)-{v}),m))
    assert len(nbr)==1
    p=nbr[0]
    return add(mul(A,recurrence(H.subgraph(set(H)-{v}),m)),
               shift(recurrence(H.subgraph(set(H)-{v,p}),m),m-2))


def independent_polynomials(H,m,roots):
    A,_=params(m)
    vertices=list(H); N=len(vertices)
    par={v:u for r in roots for u,v in nx.bfs_edges(H,r)}
    D=Counter(); U=Counter(); V=Counter()
    edges=list(H.edges())
    ap=[power(A,j) for j in range(N+1)]
    for flags in product((False,True),repeat=N):
        S={v for v,s in zip(vertices,flags) if s}
        if any(u in S and v in S for u,v in edges): continue
        P={par[v] for v in S if v in par}
        assert not P&S
        term=shift(ap[N-len(S)-len(P)],(m-2)*len(S))
        D.update(term)
        (V if P else U).update(term)
    return +D,+U,+V


def monomials(k,m,d):
    if d<0 or d>k*(m-1): return
    if k==0:
        if d==0: yield ()
        return
    for a in range(max(0,d-(k-1)*(m-1)),min(m-1,d)+1):
        for tail in monomials(k-1,m,d-a): yield (a,)+tail


def direct_smith(G,m,delta):
    """H^0->H^1 transpose, identified by Frobenius duality.

    delta is complementary degree on the uncontracted graph.  Each column
    is the image of one contracted-edge monomial (dual complement degree
    delta-(m-1)).  Expanding the pair of endpoint exponents gives 1 exactly
    when their sum equals m-1+the contracted exponent.
    """
    N=len(G)
    rows=list(monomials(N,m,delta))
    rid={a:i for i,a in enumerate(rows)}
    cols=[]
    for u,v in G.edges():
        others=[w for w in range(N) if w not in (u,v)]
        for a in monomials(N-1,m,delta-(m-1)):
            contracted=a[0]
            pair=m-1+contracted
            inds=[]
            b=[0]*N
            for w,x in zip(others,a[1:]): b[w]=x
            for x in range(max(0,pair-(m-1)),min(m-1,pair)+1):
                b[u]=x;b[v]=pair-x
                inds.append(rid[tuple(b)])
            if inds: cols.append(inds)
    if not cols: return len(rows),[]
    M=Matrix.zeros(len(rows),len(cols))
    for j,inds in enumerate(cols):
        for i in inds: M[i,j]=1
    S=smith_normal_form(M,domain=ZZ)
    diag=[abs(int(S[i,i])) for i in range(min(S.shape)) if S[i,i]]
    return len(rows)-len(diag),[x for x in diag if x>1]


def main():
    forests=[nx.convert_node_labels_to_integers(H) for H in nx.graph_atlas_g()
             if len(H)==0 or nx.is_forest(H)]
    checks=direct=0
    widths={}
    for H in forests:
        N=len(H); c=nx.number_connected_components(H)
        comps=[sorted(C) for C in nx.connected_components(H)]
        root_sets=list(product(*comps))
        for m in range(2,9):
            A,B=params(m)
            D,U,V=independent_polynomials(H,m,root_sets[0])
            assert D==recurrence(H,m)
            assert U==mul(power(A,N-c),power(B,c))
            assert D==add(U,V)
            for roots in root_sets:
                assert independent_polynomials(H,m,roots)==(D,U,V)
                checks+=1
            tors=shift(V,m-1)
            free=add(mul(B,D),shift(U,m-1))
            if H.number_of_edges():
                assert min(tors)==2*m-3
                assert set(tors)==set(range(min(tors),max(tors)+1))
                if m>=3: assert tors[2*m-3]==N-c
                if c==1:
                    w=max(tors)-min(tors)
                    widths.setdefault((N,m),set()).add(w)
                    if m>=4 and N>=3:
                        if w==(m-3)*(N-2)+1: assert max(dict(H.degree()).values())==2
                        if w==(m-2)*(N-2): assert max(dict(H.degree()).values())==N-1
            else: assert not tors
            # Direct checks with deliberately small matrices.
            if N<=2 or (N<=3 and m<=6) or (N<=4 and m<=4) or (N<=5 and m<=3):
                G=nx.convert_node_labels_to_integers(H)
                G.add_node(N); G.add_edges_from((N,u) for u in range(N))
                for delta in range((N+1)*(m-1)+1):
                    fr,fac=direct_smith(G,m,delta)
                    assert fr==free[delta],(N,m,delta,list(H.edges()),fr,free[delta])
                    assert fac==[m]*tors[delta],(N,m,delta,list(H.edges()),fac,tors[delta])
                    direct+=1
    for (N,m),ws in widths.items():
        if m==2: expected={0}
        elif m==3: expected=set(range((N+1)//2-1,N-1))
        elif N==2: expected={0}
        else: expected=set(range((m-3)*(N-2)+1,(m-2)*(N-2)+1))
        assert ws==expected,(N,m,ws,expected)
    print(f'PASS: {len(forests)} unlabeled forests through seven vertices; '
          f'{checks} root-choice/parameter polynomial comparisons; '
          f'{direct} direct exact integer Smith matrices.')
    print(f'PASS: gap-free support, minimal degree, all {len(widths)} tree width ranges; '
          'extremal path/star uniqueness for m>=4.')

if __name__=='__main__': main()
