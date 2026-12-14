"""Exact separator-recursive noncommutative transfer for grounded-L binary SCC quotients."""
from itertools import product, combinations
from collections import defaultdict
import random
import networkx as nx


def mul(A, B):
    row = defaultdict(list)
    for (j, k), v in B.items():
        if v:
            row[j].append((k, v))
    C = defaultdict(int)
    for (i, j), u in A.items():
        if u:
            for k, v in row[j]:
                C[i, k] += u * v
    return dict(C)


def add(A, B):
    C = dict(A)
    for k, v in B.items():
        if v:
            C[k] = C.get(k, 0) + v
    return C


def ident(d):
    return {(i, i): 1 for i in range(d)}


def matrix_product(events, d):
    M = ident(d)
    for v, W in events:
        assert v is None
        M = mul(M, W)
    return M


def balanced(G):
    V = tuple(G)
    for k in range(1, len(V) + 1):
        for S in combinations(V, k):
            if all(2 * len(C) <= len(V) for C in nx.connected_components(G.subgraph(set(V) - set(S)))):
                return S
    raise AssertionError


def transfer(G, events, domains, bad, d, sep=balanced):
    """Event (v, {value:matrix}) or (None,fixed matrix); repeated v allowed.
    G retains EVERY support contact, even if an edge constraint is vacuous.
    bad contains oriented tuples (u,a,v,b) in BOTH directions.
    sep supplies a nonempty separator of each connected subproblem.
    """
    def forest(H, E, D):
        if len(H) == 0:
            return matrix_product(E, d)
        comps = [set(C) for C in nx.connected_components(H)]
        owner = {v: i for i, C in enumerate(comps) for v in C}
        pos = [[] for _ in comps]
        for p, (v, _) in enumerate(E):
            if v is not None:
                pos[owner[v]].append(p)
        I = [(ps[0], ps[-1]) for ps in pos]
        parent = []
        for i, (l, r) in enumerate(I):
            outer = [(b-a, j) for j, (a, b) in enumerate(I) if a < l <= r < b]
            parent.append(min(outer)[1] if outer else None)
        kids = defaultdict(dict)
        for i, p in enumerate(parent):
            kids[p][I[i][0]] = i
        # All nested component transfers are independent of parent values.
        def extract(l, r, p):
            out = []
            while l <= r:
                i = kids[p].get(l)
                if i is not None:
                    a, b = I[i]
                    out.append((None, solve(H.subgraph(comps[i]), extract(a, b, i), D)))
                    l = b + 1
                else:
                    v, W = E[l]
                    assert v is None or owner[v] == p, 'alternating supports'
                    out.append((v, W))
                    l += 1
            return out
        return matrix_product(extract(0, len(E)-1, None), d)

    def solve(H, E, D):
        if any(not D[v] for v in H):
            return {}
        S = tuple(sep(H))
        assert S and set(S) <= set(H)
        rem = H.subgraph(set(H)-set(S))
        total = {}
        for values in product(*(D[v] for v in S)):
            fix = dict(zip(S, values))
            if any((u, fix[u], v, fix[v]) in bad for u, v in combinations(S, 2)):
                continue
            D2 = {v: tuple(b for b in D[v] if all((u, a, v, b) not in bad for u, a in fix.items())) for v in rem}
            if any(not a for a in D2.values()):
                continue
            E2 = [(None, W[fix[v]]) if v in fix else (v, W) for v, W in E]
            total = add(total, forest(rem, E2, D2))
        return total
    return forest(G, events, domains)


def edges(h, e):
    return [(u, v) for u in range(len(h)) for v in range(u+1, e[u]+1) if h[u] < h[v]]


def quotient(B, E, L):
    """Complementary SCC pairs: a block value determines the color of each event."""
    F = nx.DiGraph()
    F.add_nodes_from((v, c) for v in B for c in L[v])
    for u, v in E:
        if u in B and v in B:
            for c in set(L[u]) & set(L[v]):
                F.add_edge((u, c), (v, next(a for a in L[v] if a != c)))
                F.add_edge((v, c), (u, next(a for a in L[u] if a != c)))
    sc = {z: i for i, C in enumerate(nx.strongly_connected_components(F)) for z in C}
    if any(sc[v, L[v][0]] == sc[v, L[v][1]] for v in B):
        return None
    keys = {v: tuple(sorted(sc[v,c] for c in L[v])) for v in B}
    G = nx.Graph()
    G.add_nodes_from(keys.values())
    cmap = {v: tuple(next(c for c in L[v] if sc[v,c] == a) for a in keys[v]) for v in B}
    bad = set()
    domains = {v: {0, 1} for v in G}
    for u, v in E:
        if u not in B or v not in B:
            continue
        x, y = keys[u], keys[v]
        if x == y:
            domains[x] = {a for a in domains[x] if cmap[u][a] != cmap[v][a]}
        else:
            G.add_edge(x, y)
            for a,b in product((0,1), repeat=2):
                if cmap[u][a] == cmap[v][b]:
                    bad.update(((x,a,y,b),(y,b,x,a)))
    return G, keys, cmap, bad, {v:tuple(sorted(D)) for v,D in domains.items()}


def direct(E, L, W, d):
    out = {}
    for c in product(*L):
        if all(c[u] != c[v] for u,v in E):
            out = add(out, matrix_product([(None,W[v][a]) for v,a in enumerate(c)],d))
    return out


def upper(h,e,P,L,W):
    """Weighted count for upper ideal P independent, two-lists on B.
    Test endpoint automaton with sparse integer matrices and SCC transfer."""
    n = len(h)
    B = set(range(n))-set(P)
    E = edges(h,e)
    Q = quotient(B,E,L)
    if Q is None:
        return 0
    G, key, cmap, bad, domains = Q
    states = list(product(range(n+1),repeat=3))
    idx = {s:i for i,s in enumerate(states)}
    def letter(v,c):
        M = {}
        for s in states:
            z = list(s)
            if v in B:
                z[c] = max(z[c], e[v]+1)
            elif z[c] >= v+1:
                continue
            if W[v][c]:
                M[idx[s],idx[tuple(z)]] = W[v][c]
        return M
    ev = []
    for v in range(n):
        if v in P:
            M = {}
            for c in L[v]:
                M = add(M,letter(v,c))
            ev.append((None,M))
        else:
            ev.append((key[v],{a:letter(v,cmap[v][a]) for a in (0,1)}))
    Z = transfer(G,ev,domains,bad,len(states))
    return sum(v for (i,j),v in Z.items() if i == idx[(0,0,0)])


def example(b,m,p):
    """Connected B: dense blocks bridged by degree-two mixed-palette connectors."""
    V=[]; h={}; reach={}; L={}; want=set()
    pal=((0,1),(1,2),(0,2))
    for i in range(b):
        base=b+4*m*(b-i)
        for j in range(m):
            a=('a',i,j); V.append(a); h[a]=base+m-j; reach[a]=('b',i,m-1); L[a]=pal[i%3]
            for k in range(m):want.add((a,('b',i,k)))
        for j in range(m):
            if j == m-1 and i < b-1:
                c=('c',i,0); V.append(c); h[c]=i; reach[c]=('a',i+1,0); L[c]=pal[(i+2)%3]
                want.update(((c,('b',i,m-1)),(c,('a',i+1,0))))
            a=('b',i,j); V.append(a); h[a]=base+2*m-j; reach[a]=('p',p-1,0) if j==m-1 else a; L[a]=pal[i%3]
        for k in range(p):want.add((('b',i,m-1),('p',k,0)))
    for k in range(p):
        a=('p',k,0); V.append(a); h[a]=b+4*m*b+2*m+k+1; reach[a]=a; L[a]=(0,1,2)
    idx={v:i for i,v in enumerate(V)}
    H=[h[v] for v in V]; R=[idx[reach[v]] for v in V]; lists=[L[v] for v in V]
    E=edges(H,R)
    assert len(set(H))==len(V) and set(E)=={(idx[u],idx[v]) for u,v in want}
    B=set(range(len(V)-p)); Q=quotient(B,E,lists); assert Q is not None
    G,key,cmap,bad,domains=Q
    assert len(G)==2*b-1 and nx.is_tree(G) and max(dict(G.degree()).values())<=2
    return len(V),len(G)


def test():
    rng=random.Random(1504042)
    nmat=0; nested=0; uppern=0
    for _ in range(450):
        n=rng.randrange(1,10); h=rng.sample(range(n),n); e=[rng.randrange(i,n) for i in range(n)]
        E=edges(h,e); L=[tuple(sorted(rng.sample(range(3),2))) for _ in range(n)]
        W=[{c:{(i,j):a for i,j in product(range(2),repeat=2) if (a:=rng.randrange(3))} for c in ls} for ls in L]
        Q=quotient(set(range(n)),E,L)
        Z={}
        if Q is not None:
            G,key,cmap,bad,domains=Q
            ev=[(key[v],{a:W[v][cmap[v][a]] for a in (0,1)}) for v in range(n)]
            Z=transfer(G,ev,domains,bad,2)
            nested+=int(len(G)<n)
        assert Z==direct(E,L,W,2),(h,e,L,Z,direct(E,L,W,2))
        nmat+=1
    for _ in range(100):
        n=rng.randrange(1,8); P=set(rng.sample(range(n),rng.randrange(n+1)))
        B=list(set(range(n))-P); rng.shuffle(B); Porder=list(P); rng.shuffle(Porder); order=B+Porder
        h=[0]*n
        for i,v in enumerate(order):h[v]=i
        e=[i if i in P else rng.randrange(i,n) for i in range(n)]
        L=[(0,1,2) if v in P else tuple(sorted(rng.sample(range(3),2))) for v in range(n)]
        W=[{c:rng.randrange(4) for c in ls} for ls in L]
        E=edges(h,e)
        z=sum(__import__('math').prod(W[v][c] for v,c in enumerate(a)) for a in product(*L) if all(a[u]!=a[v] for u,v in E))
        assert upper(h,e,P,L,W)==z,(h,e,P,L,W,z)
        uppern+=1
    for b,m,p in [(3,2,2),(5,7,9),(12,20,24),(24,30,30)]:
        print('separation family',b,m,p,example(b,m,p))
    print('passed',nmat,'noncommutative SCC-quotient comparisons;',nested,'with repeated SCC events;',uppern,'weighted upper-ideal automaton comparisons')

if __name__=='__main__':
    test()
