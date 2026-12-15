"""Exact diagnostics for SCC support domination and labelled multipartite quotients.
No external dependencies. Finite tests, not premises for the all-order proof.
"""
from itertools import product, combinations
from random import Random

C = (0, 1, 2)


def edges(heights, reaches):
    n = len(heights)
    return [(u, v) for u in range(n) for v in range(u + 1, n)
            if v <= reaches[u] and heights[u] < heights[v]]


def proper(x, E):
    return all(x[u] != x[v] for u, v in E)


def brute(L, E):
    return [x for x in product(*L) if proper(x, E)]


def binary_scc(L, E):
    """Two-list subformula, excluding full and singleton sites.
    Return variable IDs and Kosaraju component IDs in source-to-sink order.
    A None result means a contradictory SCC.
    """
    vs = [v for v, a in enumerate(L) if len(a) == 2]
    ids = {v: i for i, v in enumerate(vs)}
    G = [[] for _ in range(2 * len(vs))]
    R = [[] for _ in G]
    def arc(a, b):
        G[a].append(b)
        R[b].append(a)
    for u, v in E:
        if u not in ids or v not in ids:
            continue
        for c in set(L[u]) & set(L[v]):
            a = 2 * ids[u] + L[u].index(c)
            b = 2 * ids[v] + L[v].index(c)
            arc(a, b ^ 1)
            arc(b, a ^ 1)
    seen, order = set(), []
    for s in range(len(G)):
        if s in seen:
            continue
        seen.add(s)
        stack = [(s, 0)]
        while stack:
            u, j = stack[-1]
            if j == len(G[u]):
                order.append(u)
                stack.pop()
                continue
            v = G[u][j]
            stack[-1] = (u, j + 1)
            if v not in seen:
                seen.add(v)
                stack.append((v, 0))
    comp = [-1] * len(G)
    k = 0
    for s in reversed(order):
        if comp[s] != -1:
            continue
        comp[s] = k
        stack = [s]
        while stack:
            u = stack.pop()
            for v in R[u]:
                if comp[v] == -1:
                    comp[v] = k
                    stack.append(v)
        k += 1
    if any(comp[2*i] == comp[2*i+1] for i in range(len(vs))):
        return None
    return vs, comp


def propagate(L, E):
    A = [set(a) for a in L]
    if any(not a for a in A):
        return None
    N = [[] for _ in A]
    for u, v in E:
        N[u].append(v)
        N[v].append(u)
    queue = [v for v, a in enumerate(A) if len(a) == 1]
    for u in queue:
        if len(A[u]) != 1:
            return None
        c = next(iter(A[u]))
        for v in N[u]:
            if c in A[v]:
                A[v].remove(c)
                if not A[v]:
                    return None
                if len(A[v]) == 1:
                    queue.append(v)
    return [tuple(sorted(a)) for a in A]


def sat2(L, E):
    L = propagate(L, E)
    if L is None:
        return None
    assert all(len(a) <= 2 for a in L)
    data = binary_scc(L, E)
    if data is None:
        return None
    vs, comp = data
    x = [a[0] for a in L]
    for i, v in enumerate(vs):
        x[v] = L[v][int(comp[2*i+1] > comp[2*i])]
    assert proper(x, E)
    return tuple(x)


def supports(L, E):
    """Return list of (physical sites, possible assignments), support map and H.
    Unitary supports are allowed. Globally impossible orientations may remain;
    their branches will be rejected by sat2. Two-list SCC pairs are exact.
    """
    data = binary_scc(L, E)
    if data is None:
        return None
    vs, comp = data
    groups = {}
    for i, v in enumerate(vs):
        pair = tuple(sorted((comp[2*i], comp[2*i+1])))
        groups.setdefault(pair, []).append((i, v))
    S = []
    for pair, sites in groups.items():
        vertices = tuple(v for i, v in sites)
        vals = [tuple(L[v][int(comp[2*i+1] == c)] for i, v in sites) for c in pair]
        S.append((vertices, tuple(vals)))
    for v, a in enumerate(L):
        if len(a) != 2:
            S.append(((v,), tuple((c,) for c in a)))
    support_of = {v: j for j, (sites, _) in enumerate(S) for v in sites}
    H = {tuple(sorted((support_of[u], support_of[v]))) for u, v in E
         if support_of[u] != support_of[v]}
    return S, support_of, H


def cover_sets(L, S, H):
    F = {i for i, (sites, _) in enumerate(S) if len(sites) == 1 and len(L[sites[0]]) == 3}
    out = [{i} & F for i in range(len(S))]
    for u, v in H:
        if u in F:
            out[v].add(u)
        if v in F:
            out[u].add(v)
    return F, out


def greedy_cover(L, S, H):
    F, C = cover_sets(L, S, H)
    D = []
    while F:
        i = max(range(len(S)), key=lambda j: len(F & C[j]))
        assert F & C[i]
        F -= C[i]
        D.append(i)
    return D


def cover_decide(L, E, data, D):
    if data is None:
        return None
    S, _, H = data
    F, C = cover_sets(L, S, H)
    assert F <= set().union(*(C[j] for j in D))
    for choices in product(*(S[j][1] for j in D)):
        A = list(L)
        for j, vals in zip(D, choices):
            for v, c in zip(S[j][0], vals):
                A[v] = (c,)
        A = propagate(A, E)
        if A is None:
            continue
        assert all(len(a) <= 2 for a in A)
        x = sat2(A, E)
        if x is not None:
            assert all(x[v] in L[v] for v in range(len(L))) and proper(x, E)
            return x
    return None


def geometry(a, r, m):
    """Comb of a binary sites, nested triangle supports, and m full suffix sites.
    a=0 omits the comb. For r>=1, m>=1, all full colors and binary
    orientations are globally feasible individually.
    """
    assert a >= 0 and r >= 1 and m >= 1
    n = 2*a + 3*r + m
    h = [0]*n
    R = list(range(n))
    L = [C]*n
    for i in range(a):
        x, y = 2*i, 2*i+1
        h[x], h[y] = 2*(i+1), 2*(i+1)+1
        R[x] = x+2 if i+1 < a else 2*a+1
        L[x] = (0,1)
    o = 2*a
    triples = []
    for i in range(r):
        x, y, z = o+2*i, o+2*i+1, o+3*r-1-i
        triples.append((x,y,z))
        h[x], h[y], h[z] = 2*a-4*i, 2*a-4*i+1, 2*a-4*i+2
        R[x], R[y] = n-1, z
        L[x], L[y], L[z] = (0,1),(1,2),(0,2)
    F = list(range(o+3*r,n))
    for v in F:
        h[v] = 2*a+3
    E = edges(h,R)
    expected = {(2*i,2*i+1) for i in range(a)} | {(2*i,2*i+2) for i in range(a-1)}
    if a:
        expected.add((2*a-2, o+1))
    for i,(x,y,z) in enumerate(triples):
        expected.update(((x,y),(x,z),(y,z)))
        expected.update((x, triples[j][2]) for j in range(i))
        expected.update((x,v) for v in F)
    assert set(E) == expected
    return L,E,triples,F


def matmul(A,B):
    a,b,c,d=A; e,f,g,h=B
    return (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)


def add(A,B):
    return tuple(a+b for a,b in zip(A,B))


def weighted_word(x, W):
    A=(1,0,0,1)
    for i,c in enumerate(x):
        A=matmul(A,W[i][c])
    return A


def family_weight(a,r,m,L,E,T,F,W):
    """Condition on binary models, not on independent full-site colors."""
    Z=(0,0,0,0)
    for k in range(r+1):
        for last in ((None,) if not a else (0,1)):
            x={}
            if a:
                x.update((2*i,last^((a-1-i)&1)) for i in range(a))
            for i,(p,q,s) in enumerate(T):
                x.update(zip((p,q,s),(0,1,2) if i<k else (1,2,0)))
            if any(u in x and v in x and x[u]==x[v] for u,v in E):
                continue
            A=(1,0,0,1)
            for v in range(len(L)):
                if v in x:
                    M=W[v][x[v]]
                else:
                    M=(0,0,0,0)
                    bans={x[u] for u,w in E if w==v and u in x} | {x[w] for u,w in E if u==v and w in x}
                    for c in L[v]:
                        if c not in bans:
                            M=add(M,W[v][c])
                A=matmul(A,M)
            Z=add(Z,A)
    return Z


def family_tests():
    small=0
    rng=Random(125)
    for a in range(4):
        for r in range(1,5):
            for m in range(1,4):
                L,E,T,F=geometry(a,r,m)
                S,so,H=supports(L,E)
                assert all(len({so[v] for v in tri})==1 for tri in T)
                assert len({so[tri[0]] for tri in T})==r
                if a:
                    assert len({so[2*i] for i in range(a)})==1
                D=[so[T[0][0]]] if not a else [so[0],so[T[0][0]]]
                assert cover_decide(L,E,(S,so,H),D) is not None
                # The support clique and one full vertex force tw >= r.
                K=[so[t[0]] for t in T]+[so[F[0]]]
                assert all(tuple(sorted(e)) in H for e in combinations(K,2))
                if a==0:
                    assert len(H)==r*(r-1)//2+r*m
                count=(2*2**m+r-1) if not a else 2**a*(3*2**m+r-1)
                # Independently enumerate literal proper assignments when affordable.
                total=1
                for vals in L: total*=len(vals)
                if total<=200000:
                    models=brute(L,E)
                    assert len(models)==count,(a,r,m,len(models),count)
                    assert all({x[v] for x in models}==set(L[v]) for v in range(len(L)))
                    W=[[(rng.randrange(3),rng.randrange(3),rng.randrange(3),rng.randrange(3)) for c in C] for _ in L]
                    Z=(0,0,0,0)
                    for x in models: Z=add(Z,weighted_word(x,W))
                    assert Z==family_weight(a,r,m,L,E,T,F,W)
                    small+=1
    for r in (10,30,80):
        L,E,T,F=geometry(2*r,r,r)
        S,so,H=supports(L,E)
        assert len({so[t[0]] for t in T})==r
        assert cover_decide(L,E,(S,so,H),[so[0],so[T[0][0]]]) is not None
        assert len({so[2*i] for i in range(2*r)})==1
    # Minimal labelled counterexample: two binary sites have opposite colors;
    # full leaves adjacent to opposite ends can both be fixed to color 0 only
    # in the false ordinary-owner quotient, not in the original graph.
    L=[C,(0,1),(0,1),C]
    E=edges([0,1,2,3],[1,2,3,3])
    assert E==[(0,1),(1,2),(2,3)]
    assert not brute([(0,),(0,1),(0,1),(0,)],E)
    assert brute([(0,),(0,1),(0,)],[(0,1),(1,2)])
    return small


def random_tests():
    rng=Random(12520261215)
    seen=0
    for n in range(1,10):
        for _ in range(180):
            L=[tuple(c for c in C if (mask>>c)&1) for mask in [rng.randrange(1,8) for _ in range(n)]]
            if seen%2:
                E=edges([rng.randrange(-3,4) for _ in range(n)],[rng.randrange(i,n) for i in range(n)])
            else:
                E=[e for e in combinations(range(n),2) if rng.random()<.3]
            data=supports(L,E)
            truth=bool(brute(L,E))
            if data is None:
                assert not truth
            else:
                S,so,H=data
                D=greedy_cover(L,S,H)
                assert bool(cover_decide(L,E,data,D))==truth
            seen+=1
    return seen


if __name__=='__main__':
    print('PASS:', random_tests(), 'random generic/grounded-L decision comparisons;', family_tests(), 'literal noncommutative family comparisons; 48 family structural checks and 3 large stress families; labelled path obstruction')
