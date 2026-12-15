#!/usr/bin/env python3
"""Input-to-output graph bijections of Agent 70, exact finite implementation.

Graphs are tuples of adjacency bitmasks, isomorphism types are canonicalized
by equitable refinement followed by exhaustive within-color permutations.
No enumeration/rank comparison of the two target classes is used in any map.
The graph atlas is used only by the external test driver.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import permutations, product
import argparse
import random

from orbit_toggle_agent70 import bits, restricted_partner, admissible


def graph(n, edges=()):
    rows = [0]*n
    for u,v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        rows[u] |= 1 << v
        rows[v] |= 1 << u
    return tuple(rows)


def adjacent(g,u,v):
    return (g[u] >> v) & 1


def edges(g):
    return ((u,v) for u, row in enumerate(g) for v in bits(row) if u < v)


def relabel(g, order):
    """order[new] = old; also supports induced subgraphs."""
    return tuple(sum(adjacent(g,u,v) << j for j,v in enumerate(order))
                 for u in order)


def partitions(values):
    out = defaultdict(list)
    for i,x in enumerate(values):
        out[x].append(i)
    return tuple(tuple(v) for _,v in sorted(out.items()))


def ranks(values):
    ids = {x:i for i,x in enumerate(sorted(set(values)))}
    return tuple(ids[x] for x in values)


@lru_cache(maxsize=60000)
def canonical_full(g,attrs):
    assert len(g)==len(attrs) and g
    col = ranks(attrs)
    while True:
        groups = partitions(col)
        masks = tuple(sum(1<<i for i in v) for v in groups)
        nextcol = ranks(tuple((col[i],tuple((g[i]&m).bit_count() for m in masks))
                              for i in range(len(g))))
        if nextcol == col:
            break
        col = nextcol
    best, orders = None, []
    for p in product(*(permutations(v) for v in partitions(col))):
        order = tuple(i for block in p for i in block)
        key = (relabel(g,order),tuple(attrs[i] for i in order))
        if best is None or key < best:
            best,orders = key,[order]
        elif key == best:
            orders.append(order)
    return best[0],best[1],tuple(orders)


def canon(g,attrs=None):
    if attrs is None:
        return canonical_full(g,((),)*len(g))[0]
    h,a,_ = canonical_full(g,tuple(attrs))
    return h,a


def connected(g):
    if not g:
        return False
    seen,todo=1,[0]
    while todo:
        u=todo.pop()
        for v in bits(g[u] & ~seen):
            seen |= 1<<v
            todo.append(v)
    return seen==(1<<len(g))-1


def trueclasses(g):
    return partitions(tuple(row|(1<<i) for i,row in enumerate(g)))


def twinclasses(g):
    left=set(range(len(g)))
    classes=[]
    while left:
        u=min(left)
        C=tuple(v for v in sorted(left)
                if v==u or ((g[u]^g[v]) & ~((1<<u)|(1<<v)))==0)
        left.difference_update(C)
        classes.append(C)
    return tuple(classes)


def quotient(g,classes):
    return relabel(g,tuple(C[0] for C in classes))


def leafcounts(g):
    return tuple(sum(g[v].bit_count()==1 for v in bits(row)) for row in g)


@lru_cache(maxsize=30000)
def stats(g):
    return max(map(len,trueclasses(g)))-1,max(leafcounts(g))


def bipoint(g):
    return all(len(C)==1 for C in twinclasses(g))


def leafless_pd(g):
    return all(row.bit_count()!=1 for row in g) and stats(g)[0]==0


@lru_cache(maxsize=30000)
def reduction(g):
    while len(g)>1:
        leaf=next((i for i,row in enumerate(g) if row.bit_count()==1),None)
        if leaf is not None:
            g=relabel(g,tuple(i for i in range(len(g)) if i!=leaf))
            continue
        C=next((C for C in trueclasses(g) if len(C)>1),None)
        if C is not None:
            g=relabel(g,tuple(i for i in range(len(g)) if i!=C[0]))
            continue
        break
    return canon(g)


def merge_vertex(g,weights,v,u):
    """Delete v, move its weight into u; supports integer sums or bitmask sums."""
    assert v!=u
    keep=tuple(i for i in range(len(g)) if i!=v)
    wt=tuple(weights[i]+(weights[v] if i==u else 0) for i in keep)
    return relabel(g,keep),wt


@lru_cache(maxsize=40000)
def weighted_reduction(g,weights=None):
    if weights is None:
        weights=(1,)*len(g)
    while len(g)>1:
        v=next((i for i,row in enumerate(g) if row.bit_count()==1),None)
        if v is not None:
            u=next(bits(g[v]))
        else:
            C=next((C for C in trueclasses(g) if len(C)>1),None)
            if C is None:
                break
            v,u=C[:2]
        g,weights=merge_vertex(g,weights,v,u)
    return canon(g,tuple((w,) for w in weights))


@lru_cache(maxsize=30000)
def partition_terminals(g,attrs):
    """Explore every elementary rewrite choice, retaining original block sets.

    The integer attrs are disjoint bitmasks, so addition is set union.
    Isomorphisms preserve the actual bitmasks, not just their sizes.
    """
    w=tuple(x[0] for x in attrs)
    moves=[]
    if len(g)>1:
        moves.extend((v,next(bits(row))) for v,row in enumerate(g)
                     if row.bit_count()==1)
        moves.extend((v,u) for C in trueclasses(g) for v in C for u in C if v!=u)
    if not moves:
        return frozenset({(g,attrs)})
    out=set()
    for v,u in moves:
        h,wt=merge_vertex(g,w,v,u)
        out.update(partition_terminals(*canon(h,tuple((x,) for x in wt))))
    return frozenset(out)


def tokens(g,attrs,D,E,S,change=True):
    """Toggle on canonical unsigned skeleton; D/E may share base vertices,
    but are disjoint indexed token kinds. S is a subset of D.
    change=False checks the full signed-orbit admissibility only.
    """
    D,E,S=set(D),set(E),set(S)
    assert S<=D
    _,_,orders=canonical_full(g,tuple(attrs))
    o=orders[0]
    D=tuple(v for v in o if v in D)
    E=tuple(v for v in o if v in E)
    idxD={v:i for i,v in enumerate(D)}
    idxE={v:len(D)+i for i,v in enumerate(E)}
    group=set()
    for order in orders:
        p=dict(zip(o,order))
        group.add(tuple(idxD[p[v]] for v in D)+tuple(idxE[p[v]] for v in E))
    group=tuple(sorted(group))
    mask=sum(1<<idxD[v] for v in S)
    assert admissible(len(D),len(E),group,mask),(g,attrs,D,E,S)
    if not change or not D:
        return None
    t=restricted_partner(len(D),len(E),group,mask)
    return {D[i] for i in bits(t)}


def A(g,data):
    return canon(g,tuple(data))


def initA(g):
    return A(g,tuple((x,0) for x in leafcounts(g)))


def signA(X):
    return sum(e for j,e in X[1])%2


def g_cancel(X,p,q):
    g,z=X
    ell=leafcounts(g)
    assert stats(g)[0]<=p
    assert all(0<=j<=q and e in (0,1) and j+e<=l
               for (j,e),l in zip(z,ell))
    D={v for v,(j,e) in enumerate(z) if j<ell[v]}
    S={v for v,(j,e) in enumerate(z) if e}
    T=tokens(g,tuple((j,) for j,e in z),D,(),S)
    if T is None:
        assert stats(g)[1]<=q and all(not e for j,e in z)
        return None
    return A(g,tuple((j,int(v in T)) for v,(j,e) in enumerate(z)))


def A_to_P(X):
    g,z=X
    deleted=set()
    for u,(j,e) in enumerate(z):
        leaves=[v for v in bits(g[u]) if g[v].bit_count()==1]
        assert j+e<=len(leaves)
        deleted.update(leaves[:j+e])
    keep=tuple(i for i in range(len(g)) if i not in deleted)
    h=relabel(g,keep)
    classes=trueclasses(h)
    M=quotient(h,classes)
    data=[]
    for C in classes:
        bare=0
        tufts=[]
        for i in C:
            j,e=z[keep[i]]
            if j+e:
                tufts.append((j+e,e))
            else:
                bare+=1
        data.append((bare,tuple(sorted(tufts))))
    return canon(M,tuple(data))


def P_to_A(P):
    M,data=P
    roots,tuftleaves,attrs=[],[],[]
    for b,T in data:
        rr=[]
        for _ in range(b):
            rr.append(len(attrs))
            attrs.append((0,0))
        for k,e in T:
            u=len(attrs)
            attrs.append((k-e,e))
            rr.append(u)
            for _ in range(k):
                v=len(attrs)
                attrs.append((0,0))
                tuftleaves.append((u,v))
        assert rr
        roots.append(rr)
    ee=list(tuftleaves)
    for rr in roots:
        ee.extend((u,v) for i,u in enumerate(rr) for v in rr[i+1:])
    for u,v in edges(M):
        ee.extend((i,j) for i in roots[u] for j in roots[v])
    g=graph(len(attrs),ee)
    assert len(g)>=3 and connected(g)
    return A(g,attrs)


def patch_skeleton(P):
    M,data=P
    at=[(0,b) for b,T in data]
    ee=list(edges(M))
    rootinfo={}
    for u,(b,T) in enumerate(data):
        for k,e in T:
            v=len(at)
            at.append((1,k))
            ee.append((u,v))
            rootinfo[v]=(u,k,e)
    return graph(len(at),ee),tuple(at),rootinfo


def h_cancel(X,p,q):
    P=A_to_P(X)
    M,data=P
    assert P_to_A(P)==X
    assert all(0<=b<=p+1 for b,T in data)
    sk,at,ri=patch_skeleton(P)
    D={v for v,(u,k,e) in ri.items() if k<=q}
    E={v for v,(u,k,e) in ri.items() if k==q+1}
    S={v for v,(u,k,e) in ri.items() if k<=q and e}
    assert D|E==ri.keys()
    assert all(ri[v][2]==1 for v in E)
    T=tokens(sk,at,D,E,S)
    if T is None:
        assert all(len(t)<=1 for b,t in data)
        # A fixed point -> bridge B with (b,f).
        return None,canon(M,tuple((b,len(t)) for b,t in data))
    out=[[] for _ in data]
    for v,(u,k,e) in ri.items():
        out[u].append((k,int(v in T or v in E)))
    return P_to_A(canon(M,tuple((b,tuple(sorted(out[u])))
                                for u,(b,t) in enumerate(data)))),None


def B_to_A(B,q):
    M,dat=B
    return P_to_A(canon(M,tuple((b,((q+1,1),) if f else ()) for b,f in dat)))


def B_to_C(B,side):
    M,dat=B
    return canon(M,tuple((b,0,f) if side==0 else (b,f,0) for b,f in dat))


def signC(X):
    return sum(a+c for b,a,c in X[1])%2


def C_weight(X,p,q):
    return sum(b+(p+2)*a+(q+2)*c for b,a,c in X[1])


def u_cancel(X,p,q,which):
    M,data=X
    assert all(b>=0 and a in (0,1) and c in (0,1) and b+a+c>0
               for b,a,c in data)
    w=(p if which==0 else q)+2
    own=which+1
    other=2-which
    sk=tuple((d[0]+w*d[own],d[other]) for d in data)
    D={v for v,(k,f) in enumerate(sk) if k>=w}
    E={v for v,(k,f) in enumerate(sk) if f}
    S={v for v,d in enumerate(data) if d[own]}
    T=tokens(M,sk,D,E,S)
    if T is None:
        return None,canon(M,sk)
    out=[]
    for v,(k,f) in enumerate(sk):
        a=int(v in T)
        out.append((k-w*a,a,f) if which==0 else (k-w*a,f,a))
    return canon(M,tuple(out)),None


def cap_sign(layer,state):
    return signC(state)^1 if layer==1 else signA(state)


def cap_reduction(layer,state,p,q):
    if layer==1:
        return weighted_reduction(state[0],tuple(b+(p+2)*a+(q+2)*c for b,a,c in state[1]))
    return weighted_reduction(state[0])


def cap_step(layer,state,color,p,q):
    """red=0, blue=1. None means a boundary in the indicated color."""
    if layer==0 and color==0:
        X=g_cancel(state,p,q)
        return None if X is None else (0,X)
    if layer==2 and color==1:
        X=g_cancel(state,q,p)
        return None if X is None else (2,X)
    if layer==0:
        X,B=h_cancel(state,p,q)
        return (0,X) if X is not None else (1,B_to_C(B,0))
    if layer==2:
        X,B=h_cancel(state,q,p)
        return (2,X) if X is not None else (1,B_to_C(B,1))
    # Blue cancels a (p cap); red cancels c (q cap).
    X,B=u_cancel(state,p,q,0 if color==1 else 1)
    if X is not None:
        return 1,X
    return (0,B_to_A(B,q)) if color==1 else (2,B_to_A(B,p))


PATH_COUNTS=Counter()
MAX_PATH=Counter()


def walk(start,color,step,sign,kind,weight=None,normal=None):
    layer,state=start
    seen=set()
    W=weight(layer,state) if weight else None
    R=normal(layer,state) if normal else None
    while True:
        key=layer,state,color
        assert key not in seen,("nonterminating path",kind,key)
        seen.add(key)
        next_=step(layer,state,color)
        if next_ is None:
            PATH_COUNTS[kind]+=1
            MAX_PATH[kind]=max(MAX_PATH[kind],len(seen)-1)
            return layer,state,color
        newlayer,newstate=next_
        assert sign(layer,state)!=sign(newlayer,newstate),(kind,key,next_)
        # Every matching edge is exactly reversible with the same color.
        assert step(newlayer,newstate,color)==(layer,state),(kind,key,next_)
        if weight:
            assert weight(newlayer,newstate)==W
        if normal:
            assert normal(newlayer,newstate)==R
        layer,state=newlayer,newstate
        color ^= 1


@lru_cache(maxsize=40000)
def cap(g,p,q,reverse=False):
    """F_{p,q} or its inverse; g already canonical."""
    if reverse:
        assert stats(g)[0]<=q and stats(g)[1]<=p
    else:
        assert stats(g)[0]<=p and stats(g)[1]<=q
    if len(g)<=2:
        return g
    layer=2 if reverse else 0
    start=(layer,initA(g))
    result=walk(start,0 if reverse else 1,
                lambda l,s,c: cap_step(l,s,c,p,q),
                cap_sign,"cap",
                weight=lambda l,s:C_weight(s,p,q) if l==1 else len(s[0]),
                normal=lambda l,s:cap_reduction(l,s,p,q))
    end,X,col=result
    assert end==2-layer and col==(0 if reverse else 1)
    return canon(X[0])


def exact_cancel(X,p,q):
    g,i,j=X
    s,t=stats(g)
    assert i in (0,1) and j in (0,1) and s<=p-i and t<=q-j
    if s<p:
        return g,1-i,j
    if t<q:
        return g,i,1-j
    return None


def transport(X,p,q,reverse=False):
    g,i,j=X
    # Inverse input caps are q,p, so the first original cap is p-j.
    return (cap(g,p-j,q-i,True),j,i) if reverse else (cap(g,p-i,q-j),j,i)


@lru_cache(maxsize=40000)
def exact(g,p,q,reverse=False):
    """E_{p,q} or inverse by the exact-cap inclusion/exclusion path."""
    s,t=stats(g)
    assert (s,t)==((q,p) if reverse else (p,q))
    X=g,0,0
    # Work in the input J layer, alternately transport to the other J layer.
    ip,iq=(q,p) if reverse else (p,q)
    tp,tq=iq,ip
    seen=set()
    steps=0
    while True:
        assert X not in seen
        seen.add(X)
        Y=transport(X,p,q,reverse)
        assert transport(Y,p,q,not reverse)==X
        Z=exact_cancel(Y,tp,tq)
        if Z is None:
            assert Y[1:]==(0,0)
            assert stats(Y[0])==(tp,tq)
            PATH_COUNTS["exact"]+=1
            MAX_PATH["exact"]=max(MAX_PATH["exact"],steps)
            return Y[0]
        X=transport(Z,p,q,not reverse)
        T=exact_cancel(X,ip,iq)
        assert T is not None
        X=T
        steps+=1


def decorate(g):
    """Original, not newly formed, true-twin classes after removing leaves."""
    assert len(g)>=3
    ell=leafcounts(g)
    classes=tuple(C for C in trueclasses(g) if g[C[0]].bit_count()!=1)
    M=quotient(g,classes)
    dat=[]
    for C in classes:
        s,t=len(C)-1,ell[C[0]]
        assert not(s and t)
        dat.append((s,t))
    return canon(M,tuple(dat))


def undecorate(D):
    M,data=D
    roots,ee=[],[]
    n=0
    for s,t in data:
        rr=list(range(n,n+s+1))
        n+=s+1
        ee.extend((u,v) for i,u in enumerate(rr) for v in rr[i+1:])
        assert not(s and t)
        for _ in range(t):
            ee.append((rr[0],n))
            n+=1
        roots.append(rr)
    for u,v in edges(M):
        ee.extend((i,j) for i in roots[u] for j in roots[v])
    return canon(graph(n,ee))


@lru_cache(maxsize=40000)
def direct(g):
    if len(g)<=2:
        return g
    M,dat=decorate(g)
    swapped=canon(M,tuple((t,s) for s,t in dat))
    h=undecorate(swapped)
    return h if decorate(h)==swapped else None


@lru_cache(maxsize=40000)
def involution(g):
    g=canon(g)
    h=direct(g)
    if h is not None:
        return h
    s,t=stats(g)
    if s==t:
        return g
    p,q=min(s,t),max(s,t)
    reverse=s>t
    seen=set()
    while True:
        assert g not in seen
        seen.add(g)
        h=exact(g,p,q,reverse)
        d=direct(h)
        if d is None:
            PATH_COUNTS["splice"]+=1
            MAX_PATH["splice"]=max(MAX_PATH["splice"],len(seen))
            return h
        g=d


def C_to_T(X):
    M,data=X
    roots,types,ee=[],[],[]
    for b,a,c in data:
        atomtypes=[0]*b+[1]*a+[2]*c
        rr=list(range(len(types),len(types)+len(atomtypes)))
        assert rr
        roots.append(rr)
        types.extend((z,) for z in atomtypes)
        ee.extend((u,v) for i,u in enumerate(rr) for v in rr[i+1:])
    for u,v in edges(M):
        ee.extend((i,j) for i in roots[u] for j in roots[v])
    return canon(graph(len(types),ee),tuple(types))


def T_to_C(T):
    Q,types=T
    classes=trueclasses(Q)
    M=quotient(Q,classes)
    data=[]
    for C in classes:
        counts=Counter(types[i][0] for i in C)
        assert counts[1]<=1 and counts[2]<=1
        data.append((counts[0],counts[1],counts[2]))
    return canon(M,tuple(data))


def T_to_H(T):
    Q,types=T
    classes,ee=[],[]
    n=0
    for (z,) in types:
        rr=[n] if z==0 else [n,n+1]
        n+=len(rr)
        classes.append(rr)
        if z==1:
            ee.append(tuple(rr))
    for u,v in edges(Q):
        ee.extend((i,j) for i in classes[u] for j in classes[v])
    H=graph(n,ee)
    twins=twinclasses(H)
    Z=quotient(H,twins)
    sizes=tuple((len(C),adjacent(H,C[0],C[1]) if len(C)>1 else 0)
                for C in twins)
    selected=set()
    cls={v:i for i,C in enumerate(twins) for v in C}
    for rr in classes:
        if len(rr)==2:
            i,j=map(cls.get,rr)
            assert i==j and i not in selected
            selected.add(i)
    # Colored quotient Z includes actual class size and clique/independent type.
    return Z,sizes,selected,H


def H_to_T(Z,sizes,selected):
    roots,types,ee=[],[],[]
    for i,(size,clique) in enumerate(sizes):
        atomtypes=[0]*(size-2)+[1 if clique else 2] if i in selected else [0]*size
        rr=list(range(len(types),len(types)+len(atomtypes)))
        assert rr
        roots.append(rr)
        types.extend((z,) for z in atomtypes)
        if clique:
            ee.extend((u,v) for k,u in enumerate(rr) for v in rr[k+1:])
    for u,v in edges(Z):
        ee.extend((i,j) for i in roots[u] for j in roots[v])
    return canon(graph(len(types),ee),tuple(types))


def v_cancel(X):
    T=C_to_T(X)
    assert T_to_C(T)==X
    Z,sizes,S,H=T_to_H(T)
    assert H_to_T(Z,sizes,S)==T
    D={v for v,(size,c) in enumerate(sizes) if size>1}
    U=tokens(Z,sizes,D,(),S)
    if U is None:
        assert bipoint(H)
        return None,canon(H)
    return T_to_C(H_to_T(Z,sizes,U)),None


def b_step(layer,state,color):
    if layer==0 and color==0:
        X=g_cancel(state,0,0)
        return None if X is None else (0,X)
    if layer==1 and color==0:
        X,H=v_cancel(state)
        return None if X is None else (1,X)
    if layer==0:
        X,B=h_cancel(state,0,0)
        return (0,X) if X is not None else (1,B_to_C(B,0))
    X,B=u_cancel(state,0,0,0)
    return (1,X) if X is not None else (0,B_to_A(B,0))


@lru_cache(maxsize=40000)
def bi_bijection(g,reverse=False):
    assert bipoint(g) if reverse else leafless_pd(g)
    if len(g)==1:
        return g
    if reverse:
        start=(1,canon(g,((1,0,0),)*len(g)))
    else:
        start=(0,initA(g))
    layer,state,col=walk(start,1,b_step,cap_sign,"bi",
                         weight=lambda l,s:C_weight(s,0,0) if l==1 else len(s[0]))
    assert layer==1-start[0] and col==0
    if layer==0:
        out=canon(state[0])
        assert leafless_pd(out)
    else:
        _,out=v_cancel(state)
        assert out is not None and bipoint(out)
    return out


def test_atlas(max_n=7,cap_n=5,seed=701215):
    import networkx as nx
    rng=random.Random(seed)
    atlas=defaultdict(list)
    for G in nx.graph_atlas_g():
        n=len(G)
        if 1<=n<=max_n and nx.is_connected(G):
            g=canon(graph(n,list(G.edges)))
            atlas[n].append(g)
    summary=Counter()
    for n in sorted(atlas):
        gs=tuple(sorted(set(atlas[n])))
        assert len(gs)==len(atlas[n])
        for g in gs:
            s,t=stats(g)
            h=involution(g)
            assert stats(h)==(t,s),(g,h)
            assert len(h)==n and connected(h)
            assert weighted_reduction(g)==weighted_reduction(h)
            assert involution(h)==g
            assert h in gs
            d=direct(g)
            if d is not None:
                assert d==h and direct(d)==g
                summary["direct"]+=1
            else:
                summary["nondirect"]+=1
            order=list(range(n)); rng.shuffle(order)
            assert involution(relabel(g,tuple(order)))==h
            summary["involution"]+=1
            if leafless_pd(g):
                b=bi_bijection(g)
                assert b in gs and bi_bijection(b,True)==g
                summary["leafless_pd"]+=1
            if bipoint(g):
                b=bi_bijection(g,True)
                assert b in gs and bi_bijection(b)==g
                summary["bipoint"]+=1
            if n<=cap_n:
                final=partition_terminals(*canon(g,tuple((1<<v,) for v in range(n))))
                assert len(final)==1
                hg,blocks=next(iter(final))
                assert canon(hg,tuple((m.bit_count(),) for (m,) in blocks))==weighted_reduction(g)
                summary["partition_confluence"]+=1
                for p in range(s,n):
                    for q in range(t,n):
                        h=cap(g,p,q)
                        assert len(h)==n and stats(h)[0]<=q and stats(h)[1]<=p
                        assert cap(h,p,q,True)==g
                        assert weighted_reduction(g)==weighted_reduction(h)
                        summary["cap"]+=1
                e=exact(g,s,t)
                assert exact(e,s,t,True)==g
                summary["exact"]+=1
        print("order",n,"graphs",len(gs),"cumulative",dict(summary),flush=True)
    assert summary["leafless_pd"]==summary["bipoint"]
    print("path counts",dict(PATH_COUNTS),"maximum path lengths",dict(MAX_PATH),flush=True)
    print("ALL GRAPH MAP TESTS PASS",dict(summary),flush=True)


if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--max-n",type=int,default=7)
    ap.add_argument("--cap-n",type=int,default=5)
    ap.add_argument("--seed",type=int,default=701215)
    args=ap.parse_args()
    test_atlas(args.max_n,args.cap_n,args.seed)
