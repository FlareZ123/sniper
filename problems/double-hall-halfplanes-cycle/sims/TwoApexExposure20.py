#!/usr/bin/env python3
"""Constructive replay for two-apex, individually exposable boundary colors.

All supports and DHP checks are integer masks. No numerical geometry is used.
The theorem is analytic; the randomized/exhaustive replay is a falsification test.
"""
from collections import deque, Counter
from itertools import combinations, combinations_with_replacement
import random


def contains(c, *vs):
    return all(c >> v & 1 for v in vs)


def double_hall(C, n):
    return all(sum((c & X).bit_count() >= 2 for c in C) >= X.bit_count()
               for X in range(1 << n) if X.bit_count() >= 2)


def matching(C, E, slots, colors):
    """Return slot -> color, or None. Slots are integer indices into E."""
    avail = set(colors)
    at = {}
    def augment(e, seen):
        for c in sorted(avail):
            if c in seen or not contains(C[c], *E[e]):
                continue
            seen.add(c)
            if c not in at or augment(at[c], seen):
                at[c] = e
                return True
        return False
    for e in slots:
        if not augment(e, set()):
            return None
    return {e: c for c, e in at.items()}


def reach(C, E, M, seeds):
    """Full-eligibility reachability, with predecessor paths."""
    par = {c: None for c in seeds}
    todo = deque(seeds)
    while todo:
        c = todo.popleft()
        for e, d in M.items():
            if d not in par and contains(C[c], *E[e]):
                par[d] = c
                todo.append(d)
    return par


def trace(par, d):
    seq = [d]
    while par[seq[-1]] is not None:
        seq.append(par[seq[-1]])
    return seq[::-1]


def inverse(M):
    return {c: e for e, c in M.items()}


def components(edges, n):
    par = list(range(n))
    def root(x):
        while par[x] != x:
            x = par[x]
        return x
    for u, v, _ in edges:
        x, y = root(u), root(v)
        if x == y:
            raise AssertionError(('premature cycle', edges))
        par[x] = y
    return root


def add_links(C, edges, current, cuts, link_colors, n):
    """Cuts are ordered pairs of free stubs (vertex IDs). The first
    current stub is free; all cut slots have already been removed.
    Use one distinct-component join per pair and return last free stub.
    """
    assert len(cuts) == len(link_colors)
    for (u, v), c in zip(cuts, link_colors):
        root = components(edges, n)
        assert contains(C[c], current, u, v)
        if root(current) == root(u):
            u, v = v, u
        assert root(current) != root(u)
        edges.append((current, u, c))
        current = v
    return current


def insert_apex(C, edges, E, M, path, p, n):
    """Insert p into a cycle, cutting slots assigned path[1:]."""
    rev = inverse(M)
    a, d = path[0], path[-1]
    cut_colors = path[1:]
    cuts = [E[rev[c]] for c in cut_colors]
    assert cuts and contains(C[a], p) and contains(C[d], p)
    assert all(any(c == x for _, _, x in edges) for c in cut_colors)
    edges = [e for e in edges if e[2] not in cut_colors]
    reserved, current = cuts[0]
    current = add_links(C, edges, current, cuts[1:], path[1:-1], n)
    assert contains(C[a], reserved, p) and contains(C[d], current, p)
    edges.extend([(reserved, p, a), (current, p, d)])
    return edges


def verify(C, edges, n):
    assert len(edges) == n
    assert sorted(c for _, _, c in edges) == list(range(n))
    adj = [[] for _ in range(n)]
    for u, v, c in edges:
        assert u != v and contains(C[c], u, v)
        adj[u].append(v); adj[v].append(u)
    assert all(len(a) == 2 for a in adj)
    seen, todo = {0}, [0]
    while todo:
        for y in adj[todo.pop()]:
            if y not in seen:
                seen.add(y); todo.append(y)
    assert len(seen) == n


def construct(C, m):
    n = m + 2
    p, q = m, m+1
    E = [(i, (i+1) % m) for i in range(m)]
    cs = set(range(n)); slots = set(range(m))
    M = matching(C, E, slots, cs)
    assert M is not None
    spare = cs - set(M.values())
    if len(reach(C, E, M, spare)) != n:
        return None, 'not-individually-exposable'
    common = [c for c in cs if contains(C[c], p, q)]
    assert len(common) >= 2
    for b, a in combinations(common, 2):
        N = matching(C, E, slots, cs-{a,b})
        if N is None:
            continue
        par = reach(C,E,N,[a,b])
        d = next(c for c in N.values() if contains(C[c],p) or contains(C[c],q))
        path = trace(par,d)
        start = path[0]; bridge = b if start == a else a
        if not contains(C[d],q):p,q=q,p
        assert contains(C[start],p,q) and contains(C[bridge],p,q)
        cuts = [E[inverse(N)[c]] for c in path[1:]]
        edges = [(u,v,c) for e,c in N.items() if c not in path[1:] for u,v in [E[e]]]
        reserved,current=cuts[0]
        current=add_links(C,edges,current,cuts[1:],path[1:-1],n)
        edges.extend([(reserved,p,start),(p,q,bridge),(q,current,d)])
        verify(C,edges,n)
        return edges,'common-independent'

    b = common[0]
    M = matching(C,E,slots,cs-{b})
    assert M is not None
    a, = cs-{b}-set(M.values())
    U = set(reach(C,E,M,[a])); P=cs-U
    assert not any(c in U for c in common)
    F = {e for e,c in M.items() if c in U}
    H = slots-F
    assert len(U)==len(F)+1 and len(P)==len(H)+1 and H
    if F:
        l, = [e for e in F if (e-1)%m not in F]
        seqF=[(l+i)%m for i in range(len(F))]
        assert set(seqF)==F
        L,R=E[seqF[0]][0],E[seqF[-1]][1]
    else:
        a,=U
        L,=[v for v in range(m) if contains(C[a],v)]
        R=L
        seqF=[]
    seqH=[(R+i)%m for i in range(len(H))]
    assert set(seqH)==H and E[seqH[-1]][1]==L
    a=next(c for c in U if contains(C[c],p) or contains(C[c],q))
    if not contains(C[a],p):p,q=q,p
    N=matching(C,E,F,U-{a})
    assert N is not None and len(reach(C,E,N,[a]))==len(U)
    # Endpoint transfer: retain L and make p the other endpoint of B-path.
    if F:
        path=trace(reach(C,E,N,[a]),N[seqF[-1]])
        rev=inverse(N)
        cuts=[E[rev[c]] for c in path[:0:-1]]
        edges=[(*E[e],c) for e,c in N.items() if c not in path[1:]]
        current=add_links(C,edges,R,cuts,path[:0:-1],n)
        assert contains(C[a],current,p)
        edges.append((current,p,a))
    else:
        assert contains(C[a],L,p)
        edges=[(L,p,a)]
    K={e:M[e] for e in H}
    par_b=reach(C,E,K,[b]); assert set(par_b)==P
    e0=seqH[0]; d0=K[e0]; w=E[e0][1]
    S=reach(C,E,K,[d0])
    if any(contains(C[c],q) for c in S):
        d=next(c for c in S if contains(C[c],q))
        path=trace(S,d); branch='common-dependent-direct'
        terminal=q
    else:
        d=next(c for c in S if contains(C[c],p))
        path=trace(S,d); branch='common-dependent-two-chains'
        terminal=p
    rev=inverse(K)
    edges.extend((*E[e],c) for e,c in K.items() if c not in path)
    cuts=[E[rev[c]] for c in path[1:]]
    current=add_links(C,edges,w,cuts,path[:-1],n)
    assert contains(C[d],current,terminal)
    edges.append((current,terminal,d))
    if terminal==q:
        edges.append((q,p,b))
    else:
        d2=next(c for c in P-{b} if contains(C[c],q))
        path2=trace(par_b,d2)
        assert not (set(path2)&set(S))
        edges=insert_apex(C,edges,E,K,path2,q,n)
    verify(C,edges,n)
    return edges,branch


def types(m):
    B={0,(1<<m)-1}
    for a in range(m):
        x=0
        for k in range(m):
            x|=1<<((a+k)%m)
            B.add(x)
    return sorted(b|(a<<m) for b in B for a in range(4)
                  if (b|(a<<m)).bit_count()>=2)


def full_surplus(C,m):
    E=[(i,(i+1)%m) for i in range(m)]
    cs=set(range(m+2)); slots=set(range(m))
    return all(matching(C,E,slots,cs-{a,b}) is not None for a,b in combinations(cs,2))


def main():
    rng=random.Random(201412)
    count=Counter(); ex={}; total=0
    # Exhaustive small abstract circular interval supports, colors distinguished
    # by their multiplicity positions in each nondecreasing support tuple.
    m=3; n=m+2
    for C in combinations_with_replacement(types(m),n):
        total+=1
        if not double_hall(C,n):continue
        edges,branch=construct(C,m)
        count[branch]+=1
        if edges and not full_surplus(C,m):
            count['strict-not-full']+=1
            ex.setdefault(branch,(m,C,edges))
    # Random samples with a mild bias toward larger supports (more DHP trials).
    for m in range(4,11):
        n=m+2; T=types(m)
        for i in range(5000):
            total+=1
            if i%2:
                C=rng.choices(T,weights=[c.bit_count()**2 for c in T],k=n)
            else:
                C=rng.choices(T,k=n)
            if not double_hall(C,n):continue
            edges,branch=construct(C,m)
            count[branch]+=1
            if edges and not full_surplus(C,m):
                count['strict-not-full']+=1
                ex.setdefault(branch,(m,C,edges))
    print('candidates',total,'counts',dict(count))
    for k,v in sorted(ex.items()):print('example',k,v)

if __name__=='__main__':main()
