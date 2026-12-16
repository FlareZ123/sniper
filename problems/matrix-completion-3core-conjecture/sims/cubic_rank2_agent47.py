"""Exact diagnostics for unique-pair contraction and rank-two rational completion.
The proofs do not depend on these finite tests. Python 3 standard library only.
"""
from collections import deque
from fractions import Fraction as F
from itertools import combinations
import random


def adjacency(rows):
    n = len(rows)
    g = [set() for _ in range(2*n)]
    for i, row in enumerate(rows):
        for j in row:
            g[i].add(n+j)
            g[n+j].add(i)
    return g


def component(g, start, removed=()):
    excluded = set(removed)
    assert start not in excluded
    seen = {start}
    q = deque([start])
    while q:
        u = q.popleft()
        for v in g[u] - excluded - seen:
            seen.add(v)
            q.append(v)
    return seen


def unique_pair(rows):
    """Connected cubic input, except K3,3 and crown K4.
    Return (row, column a, column b, did the first pair separate?).
    Column indices in the graph are offset by n.
    """
    n = len(rows)
    g = adjacency(rows)
    assert all(len(s) == 3 for s in g)
    assert len(component(g, 0)) == 2*n
    for r in range(n):
        for a,b in combinations(sorted(g[r]),2):
            if g[a] & g[b] != {r}:
                continue
            seen = component(g,r,(a,b))
            if len(seen) == 2*n-2:
                return r,a,b,False
            assert len(g[a]&seen)+len(g[b]&seen) == 3
            if len(g[a]&seen) == 1:
                a,b = b,a
            assert len(g[a]&seen) == 2 and len(g[b]&seen) == 1
            c, = g[r]-{a,b}
            assert g[b]&g[c] == {r}
            assert len(component(g,r,(b,c))) == 2*n-2
            return r,b,c,True
    assert n in (3,4)
    return None


def all_cubic(n):
    choices = tuple(combinations(range(n),3))
    rem = [3]*n
    rows = []
    def gen():
        left = n-len(rows)
        if left == 0:
            yield tuple(rows)
            return
        must = {j for j in range(n) if rem[j] == left}
        allowed = {j for j in range(n) if rem[j] > 0}
        for row in choices:
            rr = set(row)
            if not must <= rr <= allowed:
                continue
            for j in row:
                rem[j] -= 1
            rows.append(row)
            yield from gen()
            rows.pop()
            for j in row:
                rem[j] += 1
    yield from gen()


def dot(x,y):
    return x[0]*y[0]+x[1]*y[1]


def det(x,y):
    return x[0]*y[1]-x[1]*y[0]


def rational_section(rows, values):
    n = len(rows)
    r,a,b,_ = unique_pair(rows)
    g = adjacency(rows)
    # Data keyed by an unordered edge. Both endpoints use original indices.
    def edge(i,j):
        return tuple(sorted((i,j)))
    lam = F(values[edge(r,b)])/values[edge(r,a)]
    if lam == 0:
        raise ZeroDivisionError
    new_data = dict(values)
    for i in g[b]:
        val = F(new_data.pop(edge(i,b)))/lam
        if i == r:
            assert val == new_data[edge(i,a)]
        else:
            assert edge(i,a) not in new_data
            new_data[edge(i,a)] = val
    # BFS through G-{a,b}, then append merged a. Every removal degree <= 2.
    order = [r]
    seen = {r,a,b}
    for i in order:
        for j in sorted(g[i]-seen):
            seen.add(j)
            order.append(j)
    assert len(order) == 2*n-2
    order.append(a)
    ng = {i:set() for i in order}
    for i,j in new_data:
        ng[i].add(j); ng[j].add(i)
    v = {}
    for i in reversed(order):
        nb = sorted(ng[i]&v.keys())
        assert len(nb) <= 2
        if len(nb) == 0:
            v[i] = (F(1), F(i+1))
        elif len(nb) == 1:
            j = nb[0]
            y = F(i+1)
            v[i] = ((new_data[edge(i,j)]-v[j][1]*y)/v[j][0],y)
        else:
            j,k = nb
            d = det(v[j],v[k]); e = new_data[edge(i,j)]; f = new_data[edge(i,k)]
            v[i] = ((e*v[k][1]-f*v[j][1])/d,(v[j][0]*f-v[k][0]*e)/d)
    v[b] = tuple(lam*x for x in v[a])
    assert all(dot(v[i],v[j]) == x for (i,j),x in values.items())
    return v


def random_cubic(n,rng):
    while True:
        rows = [set() for _ in range(n)]
        for _ in range(3):
            for attempt in range(500):
                p = list(range(n)); rng.shuffle(p)
                if all(j not in rows[i] for i,j in enumerate(p)):
                    break
            else:
                break
            for i,j in enumerate(p): rows[i].add(j)
        if all(len(row)==3 for row in rows) and len(component(adjacency(rows),0))==2*n:
            return rows


def main():
    for n in range(3,7):
        total=connected=exceptional=separating=0
        for rows in all_cubic(n):
            total += 1
            if len(component(adjacency(rows),0)) != 2*n:
                continue
            connected += 1
            p = unique_pair(rows)
            if p is None: exceptional += 1
            else: separating += p[-1]
        print(n,total,connected,exceptional,separating,flush=True)
    rows=[(0,1,2),(0,3,4),(2,3,4),(2,3,4),(0,5,6),(1,5,6),(1,5,6)]
    r,a,b,sep=unique_pair(rows)
    assert sep and (r,a-7,b-7)==(0,1,2)
    v={i:(F(1),F(i+1)) for i in range(14)}
    v[b]=v[a]
    data={(i,7+j):dot(v[i],v[7+j]) for i,row in enumerate(rows) for j in row}
    assert rational_section(rows,data)==v
    print('separating branch:',r,a-7,b-7,sep)
    rng=random.Random(479321)
    charts=outside=0
    for n in range(5,101):
        for _ in range(5):
            rows=random_cubic(n,rng)
            _,a,b,_=unique_pair(rows)
            v={i:(F(1),F(i+1)) for i in range(2*n)}
            v[b]=v[a]
            edges=[(i,n+j) for i,row in enumerate(rows) for j in row]
            witness={e:dot(v[e[0]],v[e[1]]) for e in edges}
            assert rational_section(rows,witness)==v
            values={e:F(rng.randrange(1,100)) for e in edges}
            try:
                rational_section(rows,values)
                charts += 1
            except ZeroDivisionError:
                outside += 1
    print('480 witness reconstructions; random chart passes',charts,'outside',outside)


if __name__=='__main__':
    main()
