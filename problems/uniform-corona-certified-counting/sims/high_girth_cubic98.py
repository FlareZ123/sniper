#!/usr/bin/env python3
"""Deterministic high-girth 3-connected cubic #MaxIS realization.
No external packages required.  The analytic proof is high-girth-cubic-agent98.md.
Run without arguments for bounded independent diagnostics, or --pole h for a
larger pole closure (h is the closure's target girth).
"""
from collections import deque
from itertools import combinations
import argparse
import random


def graph(n):
    return [set() for _ in range(n)]


def add(G, u, v):
    assert u != v and v not in G[u]
    G[u].add(v)
    G[v].add(u)


def remove(G, u, v):
    G[u].remove(v)
    G[v].remove(u)


def edges(G):
    for u, adj in enumerate(G):
        for v in adj:
            if u < v:
                yield u, v


def path_without_edge(G, u, v, cutoff):
    """Whether u,v have a path of length <= cutoff avoiding edge uv."""
    if cutoff < 1:
        return False
    seen = {u}
    q = deque([(u, 0)])
    while q:
        a, d = q.popleft()
        if d == cutoff:
            continue
        for b in G[a]:
            if (a == u and b == v) or (a == v and b == u):
                continue
            if b == v:
                return True
            if b not in seen:
                seen.add(b)
                q.append((b, d+1))
    return False


def ball(G, sources, radius):
    seen = set(sources)
    q = deque((u, 0) for u in sources)
    while q:
        a, d = q.popleft()
        if d == radius:
            continue
        for b in G[a]:
            if b not in seen:
                seen.add(b)
                q.append((b, d+1))
    return seen


def assert_girth(G, h):
    """Independent check over ALL edges, including the fixed edges."""
    for u, v in edges(G):
        assert not path_without_edge(G, u, v, h-2), (h, u, v)


def assert_three_edge_connected(G):
    """Exact cycle-space incidence signatures; no probabilistic hashes.

    A bridge has zero incidence in every fundamental cycle. A pair of
    nonbridges is a two-edge cut iff its two columns in the fundamental
    cycle incidence matrix are equal. Tree columns are accumulated by XOR.
    """
    n = len(G)
    parent = [-2]*n
    parent[0] = -1
    order = [0]
    for u in order:
        for v in G[u]:
            if parent[v] == -2:
                parent[v] = u
                order.append(v)
    assert len(order) == n
    values = [0]*n
    signatures = set()
    j = 0
    for u, v in edges(G):
        if parent[u] == v or parent[v] == u:
            continue
        sig = 1 << j
        j += 1
        signatures.add(sig)
        values[u] ^= sig
        values[v] ^= sig
    for u in reversed(order[1:]):
        sig = values[u]
        assert sig and sig not in signatures, ("bridge or two-cut", u, parent[u])
        signatures.add(sig)
        values[parent[u]] ^= sig
    assert values[0] == 0
    assert len(signatures) == sum(map(len, G))//2


def odd_block(h, k=None):
    if k is None:
        k = 2**(h+1) + 8*h + 10
    assert h >= 3 and k >= 8*h
    L = 2*k+1
    chords = [(0, 8*h+1), (2*k, 2*h+1), (4*h, 6*h)]
    port = 10*h+1
    used = {u for e in chords for u in e} | {port}
    S = set(range(1, L, 2))
    s = sorted(S - used)
    t = sorted(set(range(L)) - S - used)
    assert len(s) == len(t) == k-3
    return L, chords, port, s, t


def pole_closure(h, seed=None):
    """Six odd cycles and three excluded terminals, plus closure vertex.

    Only free matching edges between the same consecutive cycle pair are
    switched. If seed is None, start from the deterministic order matching;
    otherwise start from a seeded permutation to exercise other repairs.
    """
    L, chords, port, s, t = odd_block(h)
    k = (L-1)//2
    G = graph(6*L+4)
    terminal = list(range(6*L, 6*L+3))
    closure = 6*L+3
    S = set()
    for i in range(6):
        a = i*L
        for j in range(L):
            add(G, a+j, a+(j+1)%L)
        for u, v in chords:
            add(G, a+u, a+v)
        add(G, a+port, terminal[i//2])
        S.update(a+j for j in range(1, L, 2))
    for u in terminal:
        add(G, u, closure)
    rng = random.Random(seed)
    groups = []
    for i in range(6):
        A = [i*L+j for j in s]
        B = [((i+1)%6)*L+j for j in t]
        if seed is not None:
            rng.shuffle(B)
        for u, v in zip(A, B):
            add(G, u, v)
        groups.append((A, B))
    assert all(len(a)==3 for a in G)
    switches = 0
    # Inductive stages: no cycle of length less than ell before each stage.
    # A switch removes an ell-cycle and creates no cycle of length <= ell.
    # Consequently a single scan of the current matching edges suffices.
    for ell in range(3, h):
        for A, B in groups:
            for i, u in enumerate(A):
                v = B[i]
                if not path_without_edge(G, u, v, ell-1):
                    continue
                near = ball(G, (u, v), ell-1)
                j = next(j for j, (w, z) in enumerate(zip(A, B))
                         if w not in near and z not in near)
                w, z = A[j], B[j]
                remove(G, u, v)
                remove(G, w, z)
                add(G, u, z)
                add(G, w, v)
                B[i], B[j] = z, v
                switches += 1
    assert all(len(a)==3 for a in G)
    assert all(v not in S for u in S for v in G[u])
    return G, S, terminal, switches, k


def check_local_patterns(h):
    """Enumerate all 2k+1 maximum independent sets of the unchorded cycle.

    Independently check three-chord uniqueness by rotating the odd parity
    pattern, not by using the paired-sum proof.
    """
    L, chords, _, _, _ = odd_block(h, 8*h+1)
    k = (L-1)//2
    masks = []
    for shift in range(L):
        A = {(j+shift)%L for j in range(1, L, 2)}
        if all(not (u in A and v in A) for u,v in chords):
            masks.append(A)
    assert masks == [set(range(1, L, 2))]
    return L


def build_core(Q, g):
    """A54 synchronized-cycle core, with ports spaced for girth >=g.
    Q is an adjacency-list graph. Add two isolates and a universal vertex.
    Returns L, original input block maps, and degree-deficient vertices.
    """
    n = len(Q)
    P = [set(a) for a in Q] + [set(), set(), set(range(n+2))]
    for i in range(n+2):
        P[i].add(n+2)
    G = []
    blocks = []
    trueports = []
    for v, adj in enumerate(P):
        d = len(adj)
        slots = 2*d+3
        L = 2*g*slots
        base = len(G)
        G.extend(graph(2*L+1))
        cyc = [list(range(base+i*L, base+(i+1)*L)) for i in range(2)]
        reward = base+2*L
        for C in cyc:
            for a,b in zip(C,C[1:]+C[:1]):
                add(G,a,b)
        true = [[C[2*g*j] for j in range(2*d+1)] for C in cyc]
        false = [[C[2*g*j+1] for j in (2*d+1,2*d+2)] for C in cyc]
        add(G,true[0][0],false[1][0])
        add(G,true[1][0],false[0][0])
        add(G,reward,false[0][1])
        add(G,reward,false[1][1])
        trueports.append([a[1:] for a in true])
        blocks.append((cyc,reward))
    for u,v in edges(P):
        for i in range(2):
            for j in range(2):
                add(G,trueports[u][i].pop(),trueports[v][j].pop())
    assert all(not a for pp in trueports for a in pp)
    D = [u for u in range(len(G)) if len(G[u])==2]
    assert all(len(a) in (2,3) for a in G)
    assert len(D)>=3
    return G, blocks, D


def lift_core(blocks, chosen):
    n = len(blocks)-3
    chosen = set(chosen) | {n,n+1}
    S = set()
    for i,(cycles,reward) in enumerate(blocks):
        for C in cycles:
            S.update(C[0::2] if i in chosen else C[1::2])
        if i in chosen:
            S.add(reward)
    return S


def check_2dom(G,S):
    assert all(v not in S for u in S for v in G[u])
    assert all(len(G[u]&S)>=2 for u in range(len(G)) if u not in S)


def skeleton(G, D):
    F = [set(a) for a in G]+graph(len(D))
    n = len(G)
    for i,u in enumerate(D):
        add(F,u,n+i)
        add(F,n+i,n+(i+1)%len(D))
    return F


def complete(G, D, closure, term):
    """Delete closure vertex and substitute the pole at each ring vertex."""
    assert term == list(range(len(closure)-4,len(closure)-1))
    R = len(closure)-1
    H = [set(a) for a in G]+graph(len(D)*R)
    n = len(G)
    for i,u in enumerate(D):
        a = n+i*R
        for v,w in edges(closure):
            if w<R:
                add(H,a+v,a+w)
        add(H,u,a+term[2])
        add(H,a+term[0],n+((i+1)%len(D))*R+term[1])
    assert all(len(a)==3 for a in H)
    return H


def brute_maxis(G):
    best=-1
    result=[]
    for mask in range(1<<len(G)):
        S={u for u in range(len(G)) if mask>>u&1}
        if len(S)<best or any(v in S for u in S for v in G[u]):
            continue
        if len(S)>best:
            best=len(S)
            result=[]
        result.append(S)
    return best,result


def global_complete(G, D, g, seed=None):
    """One shared completion: 2D odd blocks and D excluded connectors.

    Unlike repeated pole substitution, the free matching pool is global.
    Size O(g^2*(|Q|+|E(Q)|+1)+2^g).  Fixed 3-edge links on the block
    ring enforce 3-connectivity; only free S-T matches are repaired.
    Returns completed graph, selected cap vertices, and switch count.
    """
    assert g>=3 and len(D)>=3
    t=2*len(D)
    k=max(13*g+2, 7+(6*2**(g-2))//(t-2))
    L=2*k+1
    chords=[(0,8*g+1),(2*k,2*g+1),(4*g,6*g)]
    port=10*g+1
    outgoing=[12*g+1,14*g+1,16*g+1]
    incoming=[18*g,20*g,22*g]
    used={u for e in chords for u in e}|{port}|set(outgoing)|set(incoming)
    odd=set(range(1,L,2))
    freeS=sorted(odd-used)
    freeT=sorted(set(range(L))-odd-used)
    assert len(freeS)==len(freeT)==k-6
    n=len(G)
    base=n+len(D)
    H=[set(a) for a in G]+graph(len(D)+t*L)
    for i,u in enumerate(D):add(H,u,n+i)
    S=set()
    A=[];B=[]
    rng=random.Random(seed)
    for i in range(t):
        a=base+i*L
        b=base+((i+1)%t)*L
        for j in range(L):add(H,a+j,a+(j+1)%L)
        for u,v in chords:add(H,a+u,a+v)
        add(H,a+port,n+i//2)
        S.update(a+j for j in odd)
        for u,v in zip(outgoing,incoming):add(H,a+u,b+v)
        BB=[b+j for j in freeT]
        if seed is not None:rng.shuffle(BB)
        AA=[a+j for j in freeS]
        for u,v in zip(AA,BB):add(H,u,v)
        A.extend(AA);B.extend(BB)
    assert all(len(adj)==3 for adj in H)
    switches=0
    def block(u):return (u-base)//L
    for ell in range(3,g):
        for i,u in enumerate(A):
            v=B[i]
            if not path_without_edge(H,u,v,ell-1):continue
            near=ball(H,(u,v),ell-1)
            ub,vb=block(u),block(v)
            j=next(j for j,(w,z) in enumerate(zip(A,B))
                   if w not in near and z not in near and block(z)!=ub and block(w)!=vb)
            w,z=A[j],B[j]
            remove(H,u,v);remove(H,w,z)
            add(H,u,z);add(H,w,v)
            B[i],B[j]=z,v
            switches+=1
    assert all(len(adj)==3 for adj in H)
    assert all(block(u)!=block(v) for u,v in zip(A,B))
    assert len(S)==t*k
    return H,S,switches,k


def diagnostics():
    cases = 0
    for h in range(3,32):
        check_local_patterns(h)
        cases += 1
    print("local odd-cycle rotations:",cases,"PASS",flush=True)
    for h,seed in [(5,None),(6,98),(7,None),(8,17),(9,None)]:
        G,S,T,sw,k=pole_closure(h,seed)
        assert_girth(G,h)
        assert_three_edge_connected(G)
        # Closure vertex is NOT in the pole, so check exact selected lift there.
        R=[a-{len(G)-1} for a in G[:-1]]
        assert len(S)==6*k and not (set(T)&S)
        check_2dom(R,S)
        assert all(not path_without_edge(R,u,v,h-3) for u,v in combinations(T,2))
        print(f"pole h={h} seed={seed}: vertices={len(G)}, switches={sw}, girth/3-edge-connectivity/2-domination PASS",flush=True)
    instances=0
    lifts=0
    for n in range(5):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            Q=graph(n)
            for j,(u,v) in enumerate(es):
                if mask>>j&1:add(Q,u,v)
            G,blocks,D=build_core(Q,4)
            assert_girth(G,4)
            F=skeleton(G,D)
            assert_three_edge_connected(F)
            alpha, opts=brute_maxis(Q)
            for S in opts:
                X=lift_core(blocks,S)
                check_2dom(G,X)
                baseline=sum(len(C[0]) for C,_ in blocks)
                assert len(X)==baseline+alpha+2
                lifts+=1
            instances+=1
    print("core/skeleton:",instances,"inputs,",lifts,"maximum lifts PASS",flush=True)
    # Literal completed H (empty input, g=3), with every vertex and edge built.
    Q=graph(0)
    G,blocks,D=build_core(Q,3)
    R,S,T,sw,k=pole_closure(5,None)
    H=complete(G,D,R,T)
    X=lift_core(blocks,set())
    p=len(R)-1
    for i in range(len(D)):
        X.update(len(G)+i*p+u for u in S)
    check_2dom(H,X)
    assert_girth(H,3)
    print("literal complete cubic H:",len(H),"vertices,",len(X),"selected; girth/degree/2-domination PASS",flush=True)
    # Shared matching completion, including an independently verified global
    # 3-edge-connectivity instance.  All edges checked for target girth.
    for g,seed in [(3,None),(4,98),(6,None),(8,17)]:
        G,blocks,D=build_core(graph(0),g)
        H,S,sw,k=global_complete(G,D,g,seed)
        X=lift_core(blocks,set())|S
        check_2dom(H,X)
        assert_girth(H,g)
        if g<=4:assert_three_edge_connected(H)
        print(f"global g={g} seed={seed}: vertices={len(H)}, k={k}, switches={sw}, girth/degree/2-domination PASS"+("; exact 3-edge-connectivity PASS" if g<=4 else ""),flush=True)



if __name__ == "__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--pole",type=int)
    p.add_argument("--seed",type=int)
    a=p.parse_args()
    if a.pole is None:
        diagnostics()
    else:
        G,S,T,sw,k=pole_closure(a.pole,a.seed)
        assert_girth(G,a.pole)
        assert_three_edge_connected(G)
        print(f"h={a.pole} vertices={len(G)} switches={sw} exact girth/3-edge-connectivity PASS")
