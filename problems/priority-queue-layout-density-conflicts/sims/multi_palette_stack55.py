"""Shared free-palette stack: independent exact weighted local checker.

Python 3 standard library. Vertices are ordered integer anchors; a copy
(c,h,e) has color c, distinct height within that color, and end e>=anchor.
Run this file to compare the first-pop grammar with literal exhaustive words.
The local interface also accepts weighted threshold probes and inherited minima.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
import random
import sys

INF = 10**9


def overlap_edges(V, F):
    copies = [(i, c) for i in sorted(V) for c in sorted(V[i]) if c in F]
    return [(u, v) for u in copies for v in copies
            if u[0] < v[0] <= V[u[0]][u[1]][1] < V[v[0]][v[1]][1]
            and u[1] != v[1]]


def greedy_cover(V, F):
    E = overlap_edges(V, F)
    X = set()
    while E:
        degrees = defaultdict(int)
        for u, v in E:
            degrees[u] += 1
            degrees[v] += 1
        u = max(degrees, key=lambda x: (degrees[x], x))
        X.add(u)
        E = [(a, b) for a, b in E if u not in (a, b)]
    return X


def tracks(V, F):
    ranks = {}
    slots = {}
    for i in sorted(V):
        for c, (h, e) in V[i].items():
            if c in F:
                continue
            r = 1 + max((ranks[j, c] for j in V if j < i and c in V[j]
                         and V[j][c][0] > h and V[j][c][1] > e), default=0)
            ranks[i, c] = r
            if (c, r) not in slots:
                slots[c, r] = len(slots)
    return {u: slots[u[1], r] for u, r in ranks.items()}, slots


def threshold_brute(V, A, p, k, alpha):
    beta = list(alpha)
    for i, c in A.items():
        h, e = V[i][c]
        if i < p <= e:
            beta[c] = min(beta[c], h)
    return tuple(beta)


def brute(V, k, weights, alpha, probes):
    I = sorted(V)
    ans = 0
    for word in product(*(V[i] for i in I)):
        A = dict(zip(I, word))
        if any(V[i][c][0] >= alpha[c] for i, c in A.items()):
            continue
        if any(c == A[j] and j <= V[i][c][1] and V[i][c][0] < V[j][c][0]
               for i, c in A.items() for j in I if i < j):
            continue
        z = 1
        for i, c in A.items():
            z *= weights[i, c]
        for p, fn in probes.items():
            z *= fn(threshold_brute(V, A, p, k, alpha))
        ans += z
    return ans


def shared_count(V, k, weights, alpha, probes, F, X):
    """Count through first-pop maps; no explicit enumeration of full stacks.

    This is the component-local table entry. A child probe fn(beta) can be
    any weighted child table, not just a scalar test. X is a copy cover.
    """
    F = tuple(sorted(F))
    assert len(alpha) == k and set(V).isdisjoint(probes)
    assert all(c in F and c in V[i] for i, c in X)
    assert all(u in X or v in X for u, v in overlap_edges(V, F))
    fslot = {c: j for j, c in enumerate(F)}
    tr, slots = tracks(V, F)
    tslot = {u: len(F) + s for u, s in tr.items()}
    q = len(F) + len(slots)
    slotcolor = [None] * q
    for c, j in fslot.items():
        slotcolor[j] = c
    for (c, r), j in slots.items():
        slotcolor[len(F)+j] = c
    events = sorted(set(V) | set(probes))
    ex = sorted(X)
    total = 0
    for mask in range(1 << len(ex)):
        fixed = {}
        consistent = True
        for j, (i, c) in enumerate(ex):
            if mask >> j & 1:
                if i in fixed:
                    consistent = False
                    break
                fixed[i] = c
        if not consistent:
            continue
        allowed = {i: (fixed[i],) if i in fixed else
                   tuple(c for c in V[i] if (i, c) not in X) for i in V}
        if any(not a for a in allowed.values()):
            continue
        base = {p: threshold_brute(V, fixed, p, k, alpha) for p in events}
        # A stack symbol is (anchor, color, previous ordinary minimum anchor).
        # The sentinel is (-1,-1,-1); all real anchors in this checker >=0.
        sent = (-1, -1, -1)

        def change(state, slot, value):
            return state[:slot] + (value,) + state[slot+1:]

        def popstate(state, symbol):
            i, c, prev = symbol
            j = fslot[c]
            if state[j] != i:
                return None  # inconsistent abstract control state
            return change(state, j, prev)

        def thresholds(state, p):
            beta = list(base[p])
            for j, i in enumerate(state):
                if i >= 0:
                    c = slotcolor[j]
                    h, e = V[i][c]
                    if e >= p:
                        beta[c] = min(beta[c], h)
            return tuple(beta)

        def transitions(t, s, g):
            j, phase, step, pending = t
            if j == len(events):
                if g == sent:
                    yield 'pop', (j+1, 0, 0, -1), s, 1, None
                else:
                    a = popstate(s, g)
                    if a is not None:
                        yield 'pop', (j, 0, step+1, -1), a, 1, None
                return
            if j > len(events):
                return
            p = events[j]
            nxt = (j+1, 0, 0, -1)
            if phase == 0:
                if g != sent and V[g[0]][g[1]][1] < p:
                    a = popstate(s, g)
                    if a is not None:
                        yield 'pop', (j, 0, step+1, -1), a, 1, None
                else:
                    yield 'neutral', (j, 1, 0, -1), s, 1, None
            elif phase == 1:
                beta = thresholds(s, p)
                if p in probes:
                    w = probes[p](beta)
                    if w:
                        yield 'neutral', nxt, s, w, None
                else:
                    for c in allowed[p]:
                        h, e = V[p][c]
                        w = weights[p, c]
                        if h >= beta[c] or not w:
                            continue
                        if (p, c) in X:
                            assert fixed[p] == c
                            yield 'neutral', nxt, s, w, None
                        elif c in F:
                            yield 'neutral', (j, 2, 0, c), s, w, None
                        else:
                            yield 'neutral', nxt, change(s, tslot[p, c], p), w, None
            else:
                c = pending
                e = V[p][c][1]
                if g != sent and V[g[0]][g[1]][1] < e:
                    # At a reachable state the top still covers p. The cover
                    # property makes this crossed record the same color.
                    assert g[1] == c
                    assert g[0] < p <= V[g[0]][g[1]][1]
                    a = popstate(s, g)
                    if a is not None:
                        yield 'pop', (j, 2, step+1, c), a, 1, None
                else:
                    a = change(s, fslot[c], p)
                    yield 'push', nxt, a, 1, (p, c, s[fslot[c]])

        @lru_cache(None)
        def ret(t, s, g):
            out = defaultdict(int)
            for typ, u, a, w, v in transitions(t, s, g):
                assert u > t
                if typ == 'pop':
                    out[u, a] += w
                elif typ == 'neutral':
                    for x, z in ret(u, a, g).items():
                        out[x] += w*z
                else:
                    for (mid, b), z in ret(u, a, v).items():
                        for x, zz in ret(mid, b, g).items():
                            out[x] += w*z*zz
            return dict(out)

        out = ret((0, 0, 0, -1), (-1,)*q, sent)
        for (t, s), v in out.items():
            assert t[0] == len(events)+1 and all(s[j] == -1 for j in range(len(F)))
            total += v
        ret.cache_clear()
    return total


def sep_family(m, t):
    """One common underlying grounded-L geometry, then shrink palette ends."""
    order = [f'H{i}' for i in range(t)]
    order += ['A'] + [f'U{i}' for i in range(m,0,-1)] + ['P','B']
    order += [f'{a}{i}' for i in range(1,m+1) for a in ('V','T')]
    order += ['a'] + [f'u{i}' for i in range(m,0,-1)] + ['b']
    order += [f'{a}{i}' for i in range(1,m+1) for a in ('v','t')]
    ix = {a:i for i,a in enumerate(order)}
    height_order = [f'H{i}' for i in range(t-1,-1,-1)] + ['A']
    height_order += [f'{a}{i}' for i in range(1,m+1) for a in ('U','V','T')]
    height_order += ['B','a','P']
    height_order += [f'{a}{i}' for i in range(1,m+1) for a in ('u','v','t')]
    height_order += ['b']
    h = {a:i for i,a in enumerate(height_order)}
    end = {a:ix[a] for a in order}
    L = {a:{0,1,2} for a in order}
    for a in order:
        if a.startswith('H'):
            end[a] = len(order)-1
    end['A'] = ix['U1']
    end['a'] = ix['u1']
    end['P'] = ix[f'u{m}']
    L['P'] = {0,2}
    L['B'] = {0,2}
    L['b'] = {1,2}
    for i in range(1,m+1):
        for a,b,c,f in [('U','V','T',0),('u','v','t',1)]:
            A,B,C = a+str(i),b+str(i),c+str(i)
            L[A] = {0,1}
            if a == 'u' and i == m:
                L[A] = {0,1,2}
            L[B] = {f,2}
            end[A],end[B] = ix[B],ix[C]
    E = {(ix[a],ix[b]) for a in order for b in order
         if ix[a]<ix[b]<=end[a] and h[a]<h[b]}
    expected = set()
    def edge(a,b):
        expected.add(tuple(sorted((ix[a],ix[b]))))
    for j in range(t):
        for a in order[t:]:
            edge(f'H{j}',a)
    for i in range(1,m+1):
        for a,b,u,v,w in [('A','B','U','V','T'),('a','b','u','v','t')]:
            for x,y in [(a,u+str(i)),(b,u+str(i)),(u+str(i),v+str(i)),(v+str(i),w+str(i))]:
                edge(x,y)
        edge('P',f'U{i}')
    edge('P',f'u{m}')
    assert E == expected, (E-expected,expected-E)
    assert all(L[order[i]] & L[order[j]] for i,j in E)
    V = {i:{c:(h[a],max([i]+[j for j in range(i+1,len(order))
                 if (i,j) in E and c in L[order[j]]])) for c in L[a]}
         for i,a in enumerate(order)}
    X = {(ix['A'],1),(ix['a'],0),(ix['P'],0)}
    assert all(u in X or v in X for u,v in overlap_edges(V,{0,1}))
    tr,slots = tracks(V,{0,1})
    assert len(slots) <= 4
    # Verify both forced defect chains and the forced overlap bridges, using
    # actual eligible edges, rather than assuming this chosen geometry.
    for a,b,u,v,f in [('A','B','U','V',0),('a','b','u','v',1)]:
        for i in range(1,m+1):
            U,Vv=u+str(i),v+str(i)
            assert f in L[a]&L[b]&L[U]&L[Vv]
            assert (ix[a],ix[U]) in E and (ix[U],ix[b]) in E and (ix[a],ix[b]) not in E
            for j in range(1,i):
                W=u+str(j)
                assert ix[U]<ix[W]<ix[Vv]
                assert (ix[U],ix[Vv]) in E and (ix[W],ix[Vv]) not in E
                assert (ix[U],ix[W]) not in E
    U,Vv,Tv,Q = f'U{m}',f'V{m}',f'T{m}',f'u{m}'
    assert ix[U]<ix['P']<ix[Vv]<ix[Tv]<ix[Q]<ix['b']<ix[f'v{m}']
    assert (ix[U],ix[Vv]) in E and (ix[Vv],ix[Tv]) in E and (ix[U],ix[Tv]) not in E
    assert (ix['P'],ix[Q]) in E and (ix[Q],ix['b']) in E and (ix['P'],ix['b']) not in E
    assert 2 in L['P']&L[Q]&L['b']
    assert 1 in L[Q]&L[f'v{m}']
    return V,X,ix,E


def main():
    rng=random.Random(550712)
    cases=0
    for z in range(900):
        n=rng.randrange(1,9)
        k=rng.choice([2,3,3,4])
        I=list(range(0,2*n,2))
        heights=[rng.sample(range(n),n) for c in range(k)]
        V={i:{c:(heights[c][j],rng.randrange(i,2*n)) for c in range(k)
             if rng.random()<0.65} for j,i in enumerate(I)}
        for j,i in enumerate(I):
            if not V[i]:
                c=rng.randrange(k)
                V[i][c]=(heights[c][j],rng.randrange(i,2*n))
        F=set(rng.sample(range(k),rng.randrange(1,k+1)))
        X=greedy_cover(V,F)
        # Limit only diagnostic size; the theorem/solver has no such cap.
        if len(X)>7:
            continue
        weights={(i,c):rng.randrange(4) for i in V for c in V[i]}
        alpha=tuple(rng.choice([INF,INF,INF,rng.randrange(n+1)]) for c in range(k))
        probes={p:(lambda beta, s=rng.randrange(1,11):
                   (s+sum((j+1)*(v if v<INF else 7) for j,v in enumerate(beta)))%5)
                for p in range(1,2*n,2) if rng.random()<0.3}
        actual=shared_count(V,k,weights,alpha,probes,F,X)
        expect=brute(V,k,weights,alpha,probes)
        assert actual==expect,(z,V,F,X,alpha,actual,expect)
        cases+=1
    print('random exact weighted first-pop versus brute:',cases,flush=True)
    for m in range(2,31):
        V,X,ix,E=sep_family(m,m)
        assert len(X)==3
    print('forced-link/defect/overlap-cover family checks: 29',flush=True)
    # Full-list hubs require all nonhubs to use two colors. The bipartite
    # graph is connected, and only hub colors 0 and 1 work, one orientation
    # apiece. Thus the literal answer is exactly two, for every m,t>=1.
    for m,t in [(2,1),(3,2),(4,2),(5,3),(7,4)]:
        V,X,ix,E=sep_family(m,t)
        w={(i,c):1 for i in V for c in V[i]}
        got=shared_count(V,3,w,(INF,)*3,{}, {0,1},X)
        assert got==2,(m,t,got)
        print('family',m,t,len(V),'exact count',got,flush=True)
    print('PASS',flush=True)


if __name__=='__main__':
    sys.setrecursionlimit(10000)
    main()
