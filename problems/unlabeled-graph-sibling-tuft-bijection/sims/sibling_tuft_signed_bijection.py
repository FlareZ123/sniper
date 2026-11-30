#!/usr/bin/env python3
"""Explicit orbit-cancellation bijection, no global graph ranking.

Graphs are tuples of adjacency bitmasks, labeled 0,...,n-1 internally.
Only the finite regression harness depends on networkx.  All map operations
use Python's standard library.  The algorithm is deliberately exponential;
no efficiency claim is made.  Run with --atlas 7 to test all connected
unlabeled graphs through order seven.
"""
from functools import lru_cache
from itertools import permutations, product
from collections import defaultdict, Counter
import argparse


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b


def permute(A, order):
    # order[new] = old
    inv = [0]*len(A)
    for i, v in enumerate(order): inv[v] = i
    return tuple(sum(1 << inv[u] for u in bits(A[v])) for v in order)


def map_mask(mask, p):
    # p[old] = new
    return sum(1 << p[v] for v in bits(mask))


def inverse(order):
    p = [0]*len(order)
    for i, v in enumerate(order): p[v] = i
    return tuple(p)


def orders(A, colors):
    groups = defaultdict(list)
    for v, c in enumerate(colors): groups[(A[v].bit_count(), c)].append(v)
    for chunks in product(*(permutations(groups[k]) for k in sorted(groups))):
        yield tuple(v for group in chunks for v in group)


@lru_cache(None)
def canonical(A, colors):
    """Returns canonical graph, canonical colors, new-to-old order."""
    best = None
    for order in orders(A, colors):
        C = permute(A, order)
        if best is None or C < best[0]: best = (C, tuple(colors[v] for v in order), order)
    assert best is not None
    return best


def bare(A):
    return canonical(A, ((),)*len(A))[0]


@lru_cache(None)
def automorphisms(A, colors):
    groups = defaultdict(list)
    for v, c in enumerate(colors): groups[(A[v].bit_count(), c)].append(v)
    gs = list(groups.values())
    ans = []
    for chunks in product(*(permutations(g) for g in gs)):
        p = list(range(len(A)))
        for g, chunk in zip(gs, chunks):
            for i, j in zip(g, chunk): p[i] = j
        if all(map_mask(A[i], p) == A[p[i]] for i in range(len(A))):
            ans.append(tuple(p))
    return tuple(ans)


def parity(mask, p):
    seq = [p[v] for v in bits(mask)]
    return -1 if sum(seq[i]>seq[j] for i in range(len(seq)) for j in range(i+1,len(seq)))%2 else 1


def subsets(mask):
    a = mask
    while True:
        yield a
        if not a: break
        a = (a-1)&mask


@lru_cache(None)
def cancellation(A, colors, B, W):
    """At a fixed canonical base, pair admissible subset orbits of B.
    Twist the exterior action by the sign on the fixed set W.
    Return orbit representative map and a perfect matching of signed orbits.
    The matching uses the nonzero matrix of wedge+contraction, not counts.
    """
    assert B
    return cancel_action(automorphisms(A, colors), B, W)


@lru_cache(None)
def cancel_action(H, B, W):
    assert B
    assert all(map_mask(B,p)==B and map_mask(W,p)==W for p in H)
    rep = {}
    basis = {}
    for S in sorted(subsets(B)):
        if S in rep: continue
        coeff = {}
        admissible = True
        for p in H:
            T = map_mask(S,p)
            c = parity(W,p)*parity(S,p)
            if T in coeff and coeff[T]!=c: admissible=False
            coeff[T]=c
        assert min(coeff)==S
        for T in coeff: rep[T]=S
        if admissible:
            assert coeff[S]==1
            basis[S]=coeff
    even = sorted(S for S in basis if S.bit_count()%2==0)
    odd = sorted(S for S in basis if S.bit_count()%2==1)
    odd_set = set(odd)
    adj = {}
    for S in even:
        column = Counter()
        for T,c in basis[S].items():
            for v in bits(B):
                U = T ^ (1<<v)
                if U in odd_set:
                    column[U] += c*(-1 if (T&((1<<v)-1)).bit_count()%2 else 1)
        adj[S] = tuple(sorted(U for U,c in column.items() if c))
    # Deterministic augmenting-path matching of the operator's support.
    # Invertibility guarantees a perfect matching, independently of this test.
    match = {}
    def augment(S, seen):
        for T in adj[S]:
            if T in seen: continue
            seen.add(T)
            if T not in match or augment(match[T],seen):
                match[T]=S
                return True
        return False
    assert len(even)==len(odd)
    for S in even: assert augment(S,set())
    assert len(match)==len(odd)
    pairs = dict(match)
    pairs.update({S:T for T,S in match.items()})
    return rep,pairs


def pair_mask(A, colors, B, W, S):
    C, cc, order = canonical(A,colors)
    p = inverse(order)
    B,W,S = (map_mask(m,p) for m in (B,W,S))
    rep,pairs = cancellation(C,cc,B,W)
    assert rep[S] in pairs, (C,cc,B,W,S)
    return C,cc,pairs[rep[S]]


def true_twin_classes(A):
    classes = defaultdict(list)
    for v in range(len(A)): classes[A[v]|(1<<v)].append(v)
    return list(classes.values())


@lru_cache(None)
def stats(A):
    return (max(map(len,true_twin_classes(A)))-1,
            max(sum(A[u].bit_count()==1 for u in bits(A[v])) for v in range(len(A))))


def induced(A, vertices):
    ix = {v:i for i,v in enumerate(vertices)}
    return tuple(sum(1<<ix[u] for u in bits(A[v]) if u in ix) for v in vertices)


@lru_cache(None)
def reduction(A):
    if len(A)==2: return (0,) # only used internally for intermediary graphs
    while len(A)>1:
        H=induced(A,[v for v in range(len(A)) if A[v].bit_count()!=1])
        if not H: return (0,)
        D=induced(H,[g[0] for g in true_twin_classes(H)])
        if len(D)==len(A): return bare(D)
        A=D
    return (0,)


def canon_u(A, colors):
    C, cc, _ = canonical(A,tuple(colors))
    return C,cc


def size_u(u,s,t):
    return sum(k+e*(s+2)+d*(t+2) for k,e,d in u[1])


def sign_u(u):
    return -1 if sum(e+d for k,e,d in u[1])%2 else 1


def admissible_u(u):
    A,cs=u
    E=sum(1<<v for v,(_,e,_) in enumerate(cs) if e)
    D=sum(1<<v for v,(_,_,d) in enumerate(cs) if d)
    return all(parity(E,p)*parity(D,p)==1 for p in automorphisms(A,cs))


def from_graph(A,M,t):
    """Encode a graph and admissible marked supports into epsilon=0 U."""
    removed=set()
    for v in bits(M):
        leaves=[u for u in bits(A[v]) if A[u].bit_count()==1]
        assert len(leaves)>=t+1
        removed.update(leaves[:t+1])
    assert not any(v in removed for v in bits(M))
    retained=[v for v in range(len(A)) if v not in removed]
    H=induced(A,retained)
    classes=true_twin_classes(H)
    D=induced(H,[g[0] for g in classes])
    cs=[]
    for g in classes:
        b=sum(bool(M&(1<<retained[v])) for v in g)
        assert b<=1
        cs.append((len(g)-b,0,b))
    u=canon_u(D,cs)
    assert admissible_u(u)
    return u


def to_graph(u,s,t):
    """Expand each vertex into a clique, with t+1 leaves at a marked root."""
    D,cs=u
    roots=[]; pendant=[]; nv=0
    for k,e,d in cs:
        a=k+e*(s+2)
        assert a+d>0
        roots.append(tuple(range(nv,nv+a+d)))
        nv+=a+d
        if d:
            pendant.append((roots[-1][-1],tuple(range(nv,nv+t+1))))
            nv+=t+1
    A=[0]*nv
    def edge(v,w):
        assert v!=w
        A[v]|=1<<w; A[w]|=1<<v
    for i,R in enumerate(roots):
        for j in range(len(R)):
            for l in range(j): edge(R[j],R[l])
        for h in bits(D[i]):
            if h<i:
                for v in R:
                    for w in roots[h]: edge(v,w)
    M=0
    for v,L in pendant:
        M|=1<<v
        for w in L: edge(v,w)
    C,_,order=canonical(tuple(A),((),)*len(A))
    return C,map_mask(M,inverse(order))


@lru_cache(None)
def cancel_u(u,s,t):
    A,cs=u
    assert admissible_u(u)
    assert size_u(u,s,t)>=3
    a=tuple(k+e*(s+2) for k,e,d in cs)
    E=sum(1<<v for v,(_,e,_) in enumerate(cs) if e)
    W=sum(1<<v for v,(_,_,d) in enumerate(cs) if d)
    B=sum(1<<v for v in range(len(A)) if a[v]>=s+2)
    if B:
        colors=tuple((a[v],cs[v][2]) for v in range(len(A)))
        C,cc,F=pair_mask(A,colors,B,W,E)
        z=canon_u(C,[(av-(s+2)*bool(F&(1<<v)),int(bool(F&(1<<v))),d) for v,(av,d) in enumerate(cc)])
        assert sign_u(u)==-sign_u(z)
        return z
    assert E==0
    G,M=to_graph(u,s,t)
    assert stats(G)[0]<=s
    B=sum(1<<v for v in range(len(G)) if sum(G[w].bit_count()==1 for w in bits(G[v]))>=t+1)
    if not B:
        assert M==0
        return u
    C,cc,M2=pair_mask(G,((),)*len(G),B,0,M)
    z=from_graph(C,M2,t)
    assert sign_u(z)==-sign_u(u)
    return z


def swap_u(u):
    A,cs=u
    return canon_u(A,[(k,d,e) for k,e,d in cs])


def swap_exact(state):
    i,j,u=state
    return j,i,swap_u(u)


def exact_sign(state):
    i,j,u=state
    return (-1 if (i+j)%2 else 1)*sign_u(u)


@lru_cache(None)
def cancel_exact(state,s,t):
    i,j,u=state
    v=cancel_u(u,s-i,t-j)
    if v!=u: return i,j,v
    G,M=to_graph(u,s-i,t-j)
    assert M==0
    p,q=stats(G)
    assert p<=s-i and q<=t-j
    if p<s: return 1-i,j,from_graph(G,0,t-j)
    if q<t: return i,1-j,from_graph(G,0,t-(1-j))
    assert i==j==0
    return state


def bijection(A):
    """Return the canonical image and path length.  No graph-class census."""
    A=bare(A)
    if len(A)<=2: return A,0
    s,t=stats(A)
    if s==t: return A,0
    x=(0,0,from_graph(A,0,t))
    assert cancel_exact(x,s,t)==x
    seen={x}; steps=0
    while True:
        y=swap_exact(x)
        z=cancel_exact(y,t,s)
        if z==y:
            i,j,u=y
            assert i==j==0
            G,M=to_graph(u,t,s)
            assert not M and stats(G)==(t,s)
            return G,steps
        x=swap_exact(z); steps+=1
        assert exact_sign(x)==-1
        assert x not in seen; seen.add(x)
        z=cancel_exact(x,s,t)
        assert z!=x and exact_sign(z)==1
        x=z; steps+=1
        assert x not in seen; seen.add(x)



@lru_cache(None)
def decorate(A):
    keep=[v for v in range(len(A)) if A[v].bit_count()!=1]
    classes=[C for C in true_twin_classes(A) if C[0] in keep]
    D=induced(A,[C[0] for C in classes]); colors=[]
    for C in classes:
        v=C[0]; a=len(C)-1
        b=sum(A[w].bit_count()==1 for w in bits(A[v]))
        assert not (a and b)
        colors.append((a,b))
    return canon_u(D,colors)


@lru_cache(None)
def direct_swap(A):
    """The source's proposed tag swap, only when it is a valid decoration."""
    if len(A)<=2: return A
    D,cs=decorate(A); z=canon_u(D,[(b,a) for a,b in cs])
    roots=[]; pendant=[];nv=0
    for a,b in z[1]:
        roots.append(tuple(range(nv,nv+a+1)));nv+=a+1
        if b:
            pendant.append((roots[-1][0],tuple(range(nv,nv+b))));nv+=b
    G=[0]*nv
    def edge(v,w): G[v]|=1<<w;G[w]|=1<<v
    for i,R in enumerate(roots):
        for j in range(len(R)):
            for k in range(j): edge(R[j],R[k])
        for h in bits(z[0][i]):
            if h<i:
                for v in R:
                    for w in roots[h]:edge(v,w)
    for v,L in pendant:
        for w in L:edge(v,w)
    G=bare(tuple(G))
    return G if decorate(G)==z else None


def preferred_bijection(A):
    """Enforce the valid direct tag-swap cases by alternating path surgery."""
    A=bare(A); P=direct_swap(A)
    if P is not None:return P,0
    if stats(A)[0]==stats(A)[1]:return A,0
    x=A;seen={x};steps=0
    while True:
        y,n=bijection(x);steps+=n
        p=direct_swap(y)
        if p is None:return y,steps
        assert p not in seen;seen.add(p);x=p;steps+=1

def atlas_test(maxn):
    import networkx as nx
    groups=defaultdict(list)
    for g in nx.graph_atlas_g():
        if 1<=len(g)<=maxn and nx.is_connected(g):
            A=bare(tuple(sum(1<<w for w in g[v]) for v in range(len(g))))
            groups[len(g)].append(A)
    for n,graphs in sorted(groups.items()):
        target=set(graphs); results=set(); longest=total=0
        for A in graphs:
            G,steps=preferred_bijection(A)
            assert G in target and stats(G)==stats(A)[::-1]
            assert reduction(G)==reduction(A)
            assert preferred_bijection(G)[0]==A
            P=direct_swap(A)
            if P is not None:assert G==P
            H,_=bijection(A)
            assert bijection(H)[0]==A and reduction(H)==reduction(A)
            assert G not in results
            results.add(G)
            total+=steps; longest=max(longest,steps)
        print(f'n={n} graphs={len(graphs)} all maps/inverses/core/direct-swap checks PASS; path edges total={total}, maximum={longest}',flush=True)


# Second source problem: bi-point-determining versus leafless point-distinguishing.
# Types 0,1,2 have weights 1,2,2 and signs +,-,-. On side 0, type 2
# means a false-twin pair; on side 1, it means a root with a private leaf.


def false_twin_classes(A):
    groups=defaultdict(list)
    for v in range(len(A)): groups[A[v]].append(v)
    return list(groups.values())


@lru_cache(None)
def features(A, side):
    F=[(1,sum(1<<v for v in C)) for C in true_twin_classes(A) if len(C)>=2]
    if side==0:
        F += [(2,sum(1<<v for v in C)) for C in false_twin_classes(A) if len(C)>=2]
    else:
        F += [(2,1<<v) for v in range(len(A)) if any(A[u].bit_count()==1 for u in bits(A[v]))]
    return tuple(sorted(F))


def canon_v(A, types):
    C,cc,_=canonical(A,tuple((x,) for x in types))
    return C,tuple(x[0] for x in cc)


def from_features(A,F,S,side):
    # Collapse one chosen twin pair in each marked twin class, or delete
    # one private leaf at each marked support. The choices are isomorphic.
    typ=[0]*len(A); removed=set()
    for i in bits(S):
        kind,m=F[i]; L=list(bits(m)); v=L[0]
        if kind==1 or side==0:
            w=L[1]
        else:
            w=next(u for u in bits(A[v]) if A[u].bit_count()==1)
        assert typ[v]==0 and v not in removed and w not in removed and typ[w]==0
        typ[v]=kind;removed.add(w)
    keep=[v for v in range(len(A)) if v not in removed]
    return canon_v(induced(A,keep),[typ[v] for v in keep])


def to_features(z,side):
    D,types=z
    n=0; roots=[]; pendant=[]; marks=[]
    for v,k in enumerate(types):
        if k==0:
            roots.append([n]); n+=1
        elif k==1 or side==0:
            roots.append([n,n+1]); marks.append((k,n,n+1)); n+=2
        else:
            roots.append([n]); pendant.append((n,n+1));marks.append((k,n,n+1));n+=2
    A=[0]*n
    def edge(v,w): A[v]|=1<<w;A[w]|=1<<v
    for v,k in enumerate(types):
        if k==1: edge(*roots[v])
        for w in bits(D[v]):
            if w<v:
                for x in roots[v]:
                    for y in roots[w]: edge(x,y)
    for v,w in pendant: edge(v,w)
    C,_,order=canonical(tuple(A),((),)*len(A));p=inverse(order)
    F=features(C,side); S=0
    for k,v,w in marks:
        v,w=p[v],p[w]
        if k==2 and side==1:
            j=F.index((k,1<<v))
        else:
            j=next(i for i,(l,m) in enumerate(F) if l==k and m&(1<<v) and m&(1<<w))
        assert not S&(1<<j) # orientation excludes two pairs in one class
        S|=1<<j
    return C,F,S


@lru_cache(None)
def cancel_v(z,side):
    G,F,S=to_features(z,side)
    if not F:
        assert not S
        return z
    idx={f:i for i,f in enumerate(F)}
    H=tuple(sorted(set(tuple(idx[(k,map_mask(m,p))] for k,m in F)
                       for p in automorphisms(G,((),)*len(G)))))
    rep,pairs=cancel_action(H,(1<<len(F))-1,0)
    assert rep[S] in pairs
    z2=from_features(G,F,pairs[rep[S]],side)
    assert sum(k!=0 for k in z[1])%2 != sum(k!=0 for k in z2[1])%2
    return z2


def second_bijection(A,side):
    A=bare(A)
    if len(A)==1: return A,0
    assert len(A)>=3 and not features(A,side)
    z=canon_v(A,[0]*len(A)); seen={z};steps=0
    while True:
        q=cancel_v(z,1-side)
        if q==z:
            G,F,S=to_features(z,1-side)
            assert not F and not S
            return G,steps
        assert q not in seen;seen.add(q)
        r=cancel_v(q,side)
        assert r!=q and r not in seen;seen.add(r)
        z=r;steps+=2


def second_atlas_test(maxn):
    import networkx as nx
    groups=defaultdict(list)
    for g in nx.graph_atlas_g():
        if 1<=len(g)<=maxn and len(g)!=2 and nx.is_connected(g):
            A=bare(tuple(sum(1<<w for w in g[v]) for v in range(len(g))))
            groups[len(g)].append(A)
    for n,graphs in sorted(groups.items()):
        B={A for A in graphs if not features(A,0)}
        L={A for A in graphs if not features(A,1)}
        result=set();longest=total=0
        for A in B:
            G,steps=second_bijection(A,0)
            assert G in L and G not in result and second_bijection(G,1)[0]==A
            result.add(G);total+=steps;longest=max(longest,steps)
        assert result==L
        print(f'B/L n={n} graphs={len(B)}/{len(L)} all maps/inverses PASS; path edges total={total}, maximum={longest}',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--atlas',type=int,default=7)
    n=p.parse_args().atlas
    atlas_test(n)
    second_atlas_test(n)
