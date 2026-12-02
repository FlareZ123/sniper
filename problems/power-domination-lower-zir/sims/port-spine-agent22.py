#!/usr/bin/env python3
"""Literal closure and disjoint-fort checks for the port-spine family."""

def graph(q, L=1):
    g = {}
    def edge(a, b):
        g.setdefault(a, set()).add(b)
        g.setdefault(b, set()).add(a)
    S, D, Y, forts = set(), set(), set(), []
    for b in range(1, q + 1):
        edge(('x', b), ('x', b + 1))
        y = (b, 'y')
        edge(y, ('x', b))
        edge(y, (b, 'w', 0))
        path = [y] + [(b, 'u', j) for j in range(1,L)] + [(b, 'w',1)]
        for a,c in zip(path,path[1:]):
            edge(a,c)
        for i in range(4):
            s, p, d, w = [(b, z, t) for z, t in
                           [('s', i), ('p', i), ('d', i), ('w', i//2)]]
            l, m = (b, 'l', 2*i), (b, 'l', 2*i+1)
            for a, c in [(s,p),(p,d),(p,w),(d,l),(d,m)]:
                edge(a,c)
            D.add(d)
            forts.append({l,m})
        edge((b,'s',0),(b,'s',2))
        edge((b,'s',1),(b,'s',3))
        forts.append({(b,'s',i) for i in range(4)} |
                     {(b,'w',j) for j in range(2)} |
                     {(b,'u',j) for j in range(1,L)})
        S.update({(b,'p',0),(b,'p',2),(b,'w',0)})
        if b > 1:
            S.add(y)
        Y.add(y)
    S.add(('x',q+1))
    return g, S, D|Y, forts

def closure(g, seed):
    blue = set(seed)
    while True:
        new = set()
        for v in blue:
            white = g[v] - blue
            if len(white) == 1:
                new.update(white)
        if not new:
            return blue
        blue.update(new)

def verify(q,L=1):
    g,S,Y,forts = graph(q,L)
    V = set(g)
    assert len(V) == (23+L)*q+1 and len(S) == 4*q and len(Y) == 5*q
    assert max(map(len,g.values())) <= 3
    seen = {next(iter(V))}
    while True:
        new = seen | set.union(*(g[v] for v in seen))
        if new == seen:
            break
        seen = new
    assert seen == V
    C = closure(g,S)
    assert len(C) == (7+L)*q+1
    assert all(s not in closure(g,S-{s}) for s in S)
    for v in V-C:
        b,kind,i = v
        j = i if kind != 'l' else i//2
        missing = (b,'p',2 if j < 2 else 0)
        assert missing in closure(g,(S-{missing})|{v})
    # Already-forced vertices are redundant extensions automatically.
    regions = []
    for F in forts:
        assert F and all(len(g[v]&F) != 1 for v in V-F)
        regions.append(F | set.union(*(g[v] for v in F)))
    assert len(regions) == 5*q
    assert sum(map(len,regions)) == len(set.union(*regions))
    assert closure(g,Y | set.union(*(g[v] for v in Y))) == V
    color = {next(iter(V)): 0}
    todo = list(color)
    bipartite = True
    while todo:
        v = todo.pop()
        for w in g[v]:
            if w not in color:
                color[w] = 1-color[v]
                todo.append(w)
            elif color[v] == color[w]:
                bipartite = False
    assert bipartite == (L % 2 == 0)
    print(f'q={q}, L={L}: n={len(V)}, S={len(S)}, Y={len(Y)}, closure={len(C)} PASS')

if __name__ == '__main__':
    for L in (1,2,4,6):
        for q in range(1,21):
            verify(q,L)
