#!/usr/bin/env python3
"""Literal Euler-component routing diagnostics (standard library only)."""
from collections import Counter, defaultdict
from itertools import product, combinations
from random import Random


def simple_cycles(edges):
    remaining = set(range(len(edges)))
    out = defaultdict(set)
    for i, (a, b) in enumerate(edges):
        assert a != b
        out[a].add(i)
    ans = []
    while remaining:
        start = edges[min(remaining)][0]
        v, path, seen = start, [], {}
        while v not in seen:
            seen[v] = len(path)
            e = min(out[v]); path.append(e); v = edges[e][1]
        cyc = path[seen[v]:]
        assert len(cyc) >= 2
        for e in cyc:
            remaining.remove(e); out[edges[e][0]].remove(e)
        ans.append(cyc)
    return ans


def token_schedule(edges, occupied):
    """Connected loopless Eulerian arcs, mixed occupancy on vertices.
    Return edge IDs for one-use occupied-tail -> vacant-head moves.
    """
    cycles = simple_cycles(edges)
    V = [{edges[e][0] for e in c} for c in cycles]
    O = set(occupied); initial = O.copy()
    mixed = lambda i: bool(V[i] & O) and bool(V[i] - O)
    root = next(i for i in range(len(V)) if mixed(i))
    children = [[] for _ in V]; seen = {root}; queue = [root]
    for i in queue:
        for j in range(len(V)):
            if j not in seen and V[i] & V[j]:
                seen.add(j); queue.append(j); children[i].append(j)
    assert len(seen) == len(V)
    result = []
    def visit(i):
        before = O.copy(); assert mixed(i)
        pending = set(children[i]); left = set(cycles[i])
        def process_children():
            for j in sorted(pending):
                if mixed(j):
                    visit(j); pending.remove(j)
        process_children()
        while left:
            e = next(e for e in sorted(left) if edges[e][0] in O and edges[e][1] not in O)
            a, b = edges[e]; O.remove(a); O.add(b); left.remove(e); result.append(e)
            process_children()
        assert not pending and O == before
    visit(root)
    assert sorted(result) == list(range(len(edges))) and O == initial
    return result


def connected(edges):
    V = {x for e in edges for x in e}
    if not V: return False
    reach = {min(V)}
    while True:
        more = reach | {b for a,b in edges if a in reach} | {a for a,b in edges if b in reach}
        if more == reach: return reach == V
        reach = more


def euler_order(edges, first):
    """Splice directed simple cycles to make one closed Euler tour."""
    cycles = simple_cycles(edges)
    c = next(c for c in cycles if first in c); cycles.remove(c)
    while cycles:
        positions = {edges[e][0]:i for i,e in enumerate(c)}
        j = next(j for j,cc in enumerate(cycles) if any(edges[e][0] in positions for e in cc))
        cc = cycles.pop(j)
        k = next(k for k,e in enumerate(cc) if edges[e][0] in positions)
        pos = positions[edges[cc[k]][0]]
        c[pos:pos] = cc[k:]+cc[:k]
    i = c.index(first); c = c[i:]+c[:i]
    assert sorted(c)==list(range(len(edges)))
    assert all(edges[c[i]][1]==edges[c[(i+1)%len(c)]][0] for i in range(len(c)))
    return c


def graph_exhaustive():
    E = [(a,b) for a in range(4) for b in range(4) if a != b]
    graphs = schedules = 0
    for mult in product(range(3), repeat=len(E)):
        balance = [0]*4
        for (a,b),m in zip(E,mult): balance[a]+=m; balance[b]-=m
        if any(balance): continue
        edges = [e for e,m in zip(E,mult) for _ in range(m)]
        if not connected(edges): continue
        graphs += 1
        V = sorted({x for e in edges for x in e})
        for bits in range(1, (1<<len(V))-1):
            O = {v for i,v in enumerate(V) if bits>>i&1}
            order = token_schedule(edges, O)
            initial = O.copy()
            for i in order:
                a,b=edges[i]; assert a in O and b not in O; O.remove(a); O.add(b)
            assert O == initial
            schedules += 1
    return graphs,schedules


def rank3(a,b,c,q):
    # labels are projective points represented by normalized coordinate tuples
    return (a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))%q != 0


def points(q):
    return [v for v in product(range(q),repeat=3) if any(v) and next(x for x in v if x)!=0 and next(x for x in v if x)==1]


def literal_route(q, Q, edges, cores):
    P = 'P'; Q = set(Q)
    X = [set(Q)|{P}] + [set(C)|{a} for (a,b),C in zip(edges,cores)]
    Y = [set(Q)|{P}] + [set(C)|{b} for (a,b),C in zip(edges,cores)]
    moves=[]
    def valid(B):
        return len(B)==3 and (P in B or rank3(*B,q))
    assert all(map(valid,X)) and all(map(valid,Y))
    def swap(i,j,a,b):
        assert a in X[i]-X[j] and b in X[j]-X[i] and i!=j
        X[i].remove(a);X[i].add(b);X[j].remove(b);X[j].add(a)
        assert valid(X[i]) and valid(X[j])
        moves.append((i,j,a,b))
    V = {x for e in edges for x in e}
    if V & Q and V-Q:
        branch='token'
        for e in token_schedule([(b,a) for a,b in edges],Q):
            a,b=edges[e]; swap(0,e+1,b,a)
        assert len(moves)==len(edges)
    elif V <= Q:
        branch='contained'
        for c in simple_cycles(edges):
            assert len(c)==2
            i,j=c; swap(i+1,j+1,edges[i][0],edges[j][0])
    else:
        outside=[i for i,(a,b) in enumerate(edges) if rank3(*Q,a,q)]
        if outside:
            branch='vacancy'
            order=euler_order(edges,outside[0]); first=order[0]
            a=edges[first][0]; swap(0,first+1,P,a); prev=first
            for i in order[1:]:
                swap(prev+1,i+1,P,edges[i][0]);prev=i
            swap(prev+1,0,P,a)
        else:
            branch='line'
            order=euler_order(edges,0); first=order[0]
            a=edges[first][0]; z=next(z for z in Q if rank3(*cores[first],z,q))
            swap(0,first+1,z,a)
            for i in reversed(order[1:]):
                u,v=edges[i]; swap(0,i+1,v,u)
            swap(0,first+1,edges[first][1],z)
        assert len(moves)==len(edges)+1
    assert X==Y
    return branch


def literal_tests():
    rng=Random(381607); counts=Counter()
    for q in (2,3,5,7):
        V=points(q)
        for _ in range(500):
            Q=rng.sample(V,2); mode=rng.randrange(4)
            if mode==0: pool=list(Q)
            elif mode==1: pool=[v for v in V if v not in Q and not rank3(*Q,v,q)]
            elif mode==2: pool=[v for v in V if v not in Q]
            else: pool=V
            if len(pool)<2:continue
            # Build a connected union of directed cycles, including repeated labels/arcs.
            used=set(); edges=[]
            for j in range(rng.randint(1,10)):
                c=rng.sample(pool,rng.randint(2,min(len(pool),9)))
                if used and not (set(c)&used): c[0]=rng.choice(sorted(used))
                assert len(c)==len(set(c)); used.update(c)
                edges += list(zip(c,c[1:]+c[:1]))
            assert connected(edges)
            cores=[]
            for a,b in edges:
                while True:
                    C=rng.sample(V,2)
                    if rank3(*C,a,q) and rank3(*C,b,q):break
                cores.append(C)
            counts[literal_route(q,Q,edges,cores)] += 1
    assert all(counts[x]>0 for x in ('token','contained','vacancy','line'))
    return counts

if __name__=='__main__':
    print('exhaustive balanced connected graphs / token schedules:',graph_exhaustive())
    print('seeded projective-plane literal paths:',dict(literal_tests()))
