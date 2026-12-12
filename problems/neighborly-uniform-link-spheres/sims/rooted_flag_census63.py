#!/usr/bin/env python3
"""Exhaustive rooted-link census of neighborly locally flag 3-manifolds.
Dependencies: Python 3.10+, networkx (exact isomorphism), sympy (integer SNF).
Run: python rooted_flag_census63.py 10
     python rooted_flag_census63.py 11
     python rooted_flag_census63.py 12
Argument m is the order of the fixed vertex link (global order m+1).
Completeness uses the standard 4-connected planar triangulation contraction
theorem; see the problem README. No SAT solver, randomized pruning, or floats
are used for decisions. Optional final arguments select start/stop root indices.
"""
import sys,time,collections
from itertools import combinations as C
import networkx as nx

def links(G):
    return [tuple(sorted(t)) for t in C(G.nodes,3)
            if all(G.has_edge(*e) for e in C(t,2))]

def good(G):
    n=len(G)
    if len(G.edges)!=3*n-6 or min(dict(G.degree()).values())<4:
        return False
    for v in G:
        H=G.subgraph(G[v])
        if any(d!=2 for _,d in H.degree()) or not nx.is_connected(H):
            return False
    return True

def split(G,v,a,b):
    H=G.subgraph(G[v])
    assert not H.has_edge(a,b)
    H=H.copy(); H.remove_nodes_from([a,b])
    cs=list(nx.connected_components(H)); assert len(cs)==2
    T=G.copy(); w=len(G)
    T.add_edge(v,w); T.add_edge(w,a); T.add_edge(w,b)
    for x in cs[0]:
        T.remove_edge(v,x); T.add_edge(w,x)
    assert good(T)
    return T

def gen(k):
    L=[nx.octahedral_graph()]
    for n in range(6,k+1):
        A=[]
        for G in L:
            tris=links(G)
            zs=[set(G)-set(t)-set().union(*(set(G[v]) for v in t))
                for t in tris]
            if all(zs):
                A.append(G)
        print('N',n,'types',len(L),'nondominating',len(A),flush=True)
        if n==k:
            return L,A
        nxt=collections.defaultdict(list)
        for G in L:
            for v in G:
                for a,b in C(G[v],2):
                    if G.has_edge(a,b): continue
                    H=split(G,v,a,b)
                    h=nx.weisfeiler_lehman_graph_hash(H,iterations=4)
                    if all(not nx.is_isomorphic(H,J) for J in nxt[h]):
                        nxt[h].append(H)
        L=[G for B in nxt.values() for G in B]

def bititer(s):
    while s:
        b=s&-s
        yield b.bit_length()-1
        s^=b

def search(G):
    m=len(G); n=m+1
    tri=list(C(range(m),3)); tet=list(C(range(m),4))
    ti={t:i for i,t in enumerate(tri)}
    tmask=[sum(1<<ti[t] for t in C(q,3)) for q in tet]
    inS=[sum(G.has_edge(*e) for e in C(t,2)) for t in tri]
    B=sum(1<<i for i,d in enumerate(inS) if d==3)
    bad=sum(1<<i for i,d in enumerate(inS) if d==2)
    A=sum(1<<i for i,t in enumerate(tmask) if not t&bad)
    assert all((tmask[q]&B).bit_count()<=1 for q in bititer(A))
    if any(not any(tmask[q]>>t&1 for q in bititer(A))
           for t in bititer(B)):
        return 0,0,[]
    inc=[0]*len(tri); incAll=[[] for _ in tri]
    for q,t in enumerate(tmask):
        for i in bititer(t):
            incAll[i].append(q)
            if A>>q&1: inc[i]|=1<<q
    target=n*(n-3)//2-B.bit_count()
    nodes=0; closed=0; valid=[]
    def final(P,pr):
        nonlocal closed
        closed+=1
        F=[q for i,q in enumerate(tet) if P>>i&1]+[t+(m,) for t in links(G)]
        T=set(t for q in F for t in C(q,3))
        E=set(e for q in F for e in C(q,2))
        if len(E)!=n*(n-1)//2 or len(T)!=n*(n-3): return
        for v in range(n):
            H=nx.Graph(); H.add_nodes_from(set(range(n))-{v})
            H.add_edges_from(tuple(x for x in t if x!=v) for t in T if v in t)
            if len(H.edges)!=3*(n-1)-6 or not nx.is_connected(H): return
            for w in H:
                S=H.subgraph(H[w])
                if len(S)<4 or any(d!=2 for _,d in S.degree()) or not nx.is_connected(S):
                    return
        # Independently check local flagness, even outside the root link.
        for q in C(range(n),4):
            k=sum(t in T for t in C(q,3))
            assert k!=3 and (k==4)==(q in F)
        valid.append(F)
    def recurse(P,A,one,sat,pr,forced=None):
        nonlocal nodes
        nodes+=1
        while True:
            if forced is not None:
                q=forced; forced=None
                if P>>q&1: continue
                if not A>>q&1: return
                tf=tmask[q]
                if tf&sat: return
                P|=1<<q; A^=1<<q
                if P.bit_count()>target: return
                new=tf&~pr; pr|=tf
                ns=tf&(one|B); one=(one|tf)&~(ns|B); sat|=ns
                for t in bititer(ns): A&=~inc[t]
                fset=set(q2 for t in bititer(new) for q2 in incAll[t])
                ff=[q2 for q2 in fset if not P>>q2&1
                    and (tmask[q2]&pr).bit_count()>=3]
                if any(not A>>q2&1 for q2 in ff): return
                if ff: forced=ff[0]; continue
            if P.bit_count()+A.bit_count()<target: return
            ff=next((q for q,tf in enumerate(tmask)
                     if not P>>q&1 and (tf&pr).bit_count()>=3),None)
            if ff is not None:
                if not A>>ff&1: return
                forced=ff; continue
            openT=(B&~sat)|one
            if not openT:
                if P.bit_count()==target: final(P,pr)
                return
            if P.bit_count()==target: return
            best=0; bestsize=1<<20
            for t in bititer(openT):
                choices=inc[t]&A; k=choices.bit_count()
                if k==0: return
                if k<bestsize: best=choices; bestsize=k
                if k==1: break
            if bestsize==1:
                forced=best.bit_length()-1
                continue
            for q in bititer(best):
                recurse(P,A,one,sat,pr,q)
            return
    recurse(0,A,0,0,B)
    return nodes,closed,valid

def h1(F,n):
    from sympy import Matrix
    from sympy.matrices.normalforms import smith_normal_form
    from sympy.polys.domains import ZZ
    # Delete the coordinates of the spanning star at 0; this is an integral
    # isomorphism from graph cycles onto the other edge coordinates.
    T=set(t for q in F for t in C(q,3))
    ix={e:i for i,e in enumerate(C(range(1,n),2))}
    mat=[]
    for a,b,c in sorted(T):
        row=[0]*len(ix)
        for e,k in [((a,b),1),((b,c),1),((a,c),-1)]:
            if e in ix: row[ix[e]]=k
        mat.append(row)
    D=smith_normal_form(Matrix(mat),domain=ZZ)
    d=[abs(D[j,j]) for j in range(min(D.shape))]
    return len(ix)-sum(x!=0 for x in d),[int(x) for x in d if x>1]

def incidence(F,n):
    G=nx.Graph()
    G.add_nodes_from(range(n),color=0)
    G.add_nodes_from(range(n,n+len(F)),color=1)
    G.add_edges_from((i,j+n) for j,f in enumerate(F) for i in f)
    return G

if __name__=='__main__':
    m=int(sys.argv[1]); _,A=gen(m); start=int(sys.argv[2]) if len(sys.argv)>2 else 0
    stop=int(sys.argv[3]) if len(sys.argv)>3 else len(A)
    clock=time.monotonic(); found=[]; classes=[]; totalnodes=0
    for i,G in enumerate(A):
        if not start<=i<stop: continue
        nodes,closed,V=search(G); found+=V; totalnodes+=nodes
        print('ROOT',i,'nodes',nodes,'closed',closed,'valid',len(V),
              'graph6',nx.to_graph6_bytes(G,header=False).decode().strip(),flush=True)
        for F in V:
            H=incidence(F,m+1)
            c=next((j for j,J in enumerate(classes)
                    if nx.is_isomorphic(H,J,node_match=nx.algorithms.isomorphism.categorical_node_match('color',None))),None)
            if c is None: c=len(classes); classes.append(H)
            print('FACETS',sorted(sum(1<<x for x in f) for f in F),
                  'H1',h1(F,m+1),'isomorphism class',c,flush=True)
    print('TOTAL',m+1,len(found),'unrooted classes',len(classes),'nodes',totalnodes,
          'seconds',round(time.monotonic()-clock,3),flush=True)
