#!/usr/bin/env python3
"""Prescribed triangle/K2,3 lift via interval orientations and balanced split coloring."""
from collections import Counter, deque
from random import Random
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path

p = Path(__file__).with_name('k23-lift-agent7.py')
if not p.exists():
    p = Path(__file__).with_name('k23_lift_agent7.py')
spec = spec_from_file_location('k23', p)
base = module_from_spec(spec)
spec.loader.exec_module(base)


def cut_condition(n, edges, S):
    for mask in range(1 << n):
        U = {v for v in range(n) if mask >> v & 1}
        cut = sum((u in U) != (v in U) for u, v in edges)
        if 2 * len(S & U) - len(U) > cut:
            return False
    return True


def orientation(n, edges, S):
    """Return outgoing incidence for each edge or None if interval demands infeasible."""
    end, adj = base.incidences(n, edges)
    clones = [v for v in range(n) for _ in range(1 + (v in S))]
    mate = [-1] * len(edges)
    def augment(i, seen):
        for h in adj[clones[i]]:
            e = h // 2
            if e in seen:
                continue
            seen.add(e)
            if mate[e] == -1 or augment(mate[e], seen):
                mate[e] = i
                return True
        return False
    for i in range(len(clones)):
        if not augment(i, set()):
            return None
    tail = [2*e if i < 0 or end[2*e] == clones[i] else 2*e+1
            for e, i in enumerate(mate)]
    out = Counter(end[h] for h in tail)
    for v in range(n):
        assert out[v] >= 1 + (v in S)
    while True:
        v = next((v for v in range(n) if out[v] == 3), None)
        if v is None:
            break
        q = deque([v])
        pred = {v: None}
        w = None
        while q:
            u = q.popleft()
            if out[u] == 1:
                w = u
                break
            for h in adj[u]:
                if tail[h//2] != h or end[h ^ 1] in pred:
                    continue
                z = end[h ^ 1]
                pred[z] = h
                q.append(z)
        assert w is not None
        out[v] -= 1
        out[w] += 1
        while w != v:
            h = pred[w]
            tail[h//2] ^= 1
            w = end[h]
    assert all(out[v] in (1, 2) and out[v] >= 1 + (v in S) for v in range(n))
    return tail


def split_colors(n, edges, tail, S):
    end, _ = base.incidences(n, edges)
    split = [(end[h], n + end[h ^ 1]) for h in tail]
    ends, adj = base.incidences(2*n, split)
    assert all(len(a) in (1, 2) for a in adj)
    seen = set()
    groups = {(1,1): [], (1,0): [], (0,1): [], (0,0): []}
    for v in sorted(range(2*n), key=lambda v: len(adj[v])):
        comp = []
        while True:
            h = next((h for h in adj[v] if h//2 not in seen), None)
            if h is None:
                break
            e = h//2
            seen.add(e)
            comp.append(e)
            v = ends[h ^ 1]
        if not comp:
            continue
        d1 = sum(1 if i%2 == 0 else -1 for i,e in enumerate(comp))
        d2 = sum(1 if i%2 == 0 else -1 for i,e in enumerate(comp)
                 if split[e][1]-n in S)
        sign = -1 if d1 < 0 or (d1 == 0 and d2 < 0) else 1
        key = (sign*d1, sign*d2)
        assert key in groups, (key, comp)
        groups[key].append((comp, sign))
    assert len(seen) == len(edges)
    A = len(groups[1,1])
    target = A%2
    targets = {(1,1): target, (1,0): -target, (0,1): -target, (0,0): 0}
    colors = [-1]*len(edges)
    for key, comps in groups.items():
        z = targets[key]
        if key == (0,0):
            plus = len(comps)
        else:
            assert (len(comps)+z)%2 == 0 and abs(z) <= len(comps)
            plus = (len(comps)+z)//2
        for j,(comp, sign) in enumerate(comps):
            flip = (sign < 0) != (j >= plus)
            for i,e in enumerate(comp):
                colors[e] = (i%2) ^ flip
    assert Counter(colors) == {0: len(edges)//2, 1: len(edges)//2}
    assert Counter(colors[e] for e,h in enumerate(tail) if end[h ^ 1] in S) == (
        {0:len(S)//2,1:len(S)//2} if S else {})
    return colors


def lift(n, edges, S):
    assert n > 0 and n%4 == 0 and len(S)%2 == 0
    assert all(not (u == v and u in S) for u,v in edges)
    end, adj = base.incidences(n, edges)
    assert all(len(a) == 3 for a in adj)
    tail = orientation(n, edges, S)
    if tail is None:
        return None
    colors = split_colors(n, edges, tail, S)
    high = []
    for v,a in enumerate(adj):
        cnt = Counter(colors[h//2] for h in a)
        assert set(cnt.values()) == {1,2}
        c = next(c for c,k in cnt.items() if k == 2)
        hs = [h for h in a if colors[h//2] == c and tail[h//2] == h]
        assert len(hs) == 1
        high.append(hs[0])
        if v in S:
            m = next(h for h in a if colors[h//2] != c)
            assert tail[m//2] == m
    offsets = []
    pos = 0
    for v in range(n):
        offsets.append(pos)
        pos += 3 if v in S else 5
    port = {h:offsets[v]+i for v,a in enumerate(adj) for i,h in enumerate(a)}
    out = [(port[2*e],port[2*e+1],c) for e,c in enumerate(colors)]
    for v,a in enumerate(adj):
        h = high[v]
        c = colors[h//2]
        b = next(j for j in a if j != h and colors[j//2] == c)
        r = next(j for j in a if colors[j//2] != c)
        p,q,r = port[h],port[b],port[r]
        if v in S:
            out += [(p,r,c),(p,q,1-c),(q,r,1-c)]
        else:
            x,y = offsets[v]+3,offsets[v]+4
            out += [(p,x,c),(x,r,c),(r,y,c),(x,q,1-c),(q,y,1-c),(y,p,1-c)]
    return pos,out


def verify(n, edges, S, expect=True):
    res = lift(n, edges, S)
    assert (res is not None) == expect
    if res is None:
        return
    N,out = res
    assert N == 5*n-2*len(S) and N%4 == 0
    assert len(out) == 3*N//2
    assert all(u != v for u,v,c in out)
    assert len({tuple(sorted((u,v))) for u,v,c in out}) == len(out)
    assert Counter(v for u,v,c in out for v in (u,v)) == {v:3 for v in range(N)}
    s = len(S)//2
    expected = {j:k for j,k in enumerate([0,n//4-s,s,n//2,n//2-s]) if k}
    for c in (0,1):
        adj = [[] for _ in range(N)]
        for u,v,col in out:
            if col == c:
                adj[u].append(v); adj[v].append(u)
        assert all(len(a) in (1,2) for a in adj)
        seen,hist = set(),Counter()
        for v in range(N):
            if v in seen:
                continue
            comp=[v]; seen.add(v)
            for u in comp:
                for w in adj[u]:
                    if w not in seen:
                        seen.add(w); comp.append(w)
            e=sum(len(adj[u]) for u in comp)//2
            assert e==len(comp)-1
            hist[e]+=1
        assert hist == expected,(hist,expected)


def main():
    from itertools import combinations
    accepted=rejected=0
    for edges in base.pairings(list(range(12))):
        avail=set(range(4))-{u for u,v in edges if u==v}
        for k in (0,2,4):
            for seq in combinations(sorted(avail),k):
                S=set(seq)
                ok=cut_condition(4,edges,S)
                verify(4,edges,S,ok)
                accepted+=ok; rejected+=not ok
    rng=Random(20261130)
    for i in range(500):
        n=4*(1+i%25)
        hs=[v for v in range(n) for _ in range(3)]
        rng.shuffle(hs); edges=list(zip(hs[::2],hs[1::2]))
        tail=orientation(n,edges,set())
        end,_=base.incidences(n,edges)
        out=Counter(end[h] for h in tail)
        T=[v for v in range(n) if out[v]==2 and all(u!=v or w!=v for u,w in edges)]
        rng.shuffle(T); S=set(T[:2*rng.randrange(len(T)//2+1)])
        verify(n,edges,S)
    print(f'PASS: {accepted} feasible + {rejected} infeasible four-vertex prescribed choices; 500 larger feasible cases')


if __name__ == '__main__':
    main()
