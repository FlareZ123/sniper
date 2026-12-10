#!/usr/bin/env python3
"""Exact bounded-frontier CDC extension automaton for loopless layered graphs.

Each layer is (vertex_count, internal_edges, outgoing_edges), edge tuples
(u,v,capacity); outgoing v is in the next layer. Edge indices distinguish
parallel edges. Capacity 1 means prescribed once, 2 unprescribed. Capacity 0
may be omitted. Prefix and nonempty period are lists of layers. The algorithm
only decides the residual finite-even-set cover; the input must separately
encode the desired prescribed finite cycles. No planarity hypothesis needed.
"""
from collections import defaultdict, deque
from itertools import product

# State (sorted pairs of frontier copy IDs, conflicts between pair indices,
# marked pair indices). Frontier copy IDs are (outgoing edge index, copy index).
EMPTY = ((), (), ())

def pairings(handles):
    """All perfect pairings, excluding two copies of the same original edge.
    A handle is (segment index, original-edge tag). Handles can share a segment.
    """
    if not handles:
        yield ()
        return
    a, *rest = handles
    for j, b in enumerate(rest):
        if a[1] != b[1]:
            for tail in pairings(rest[:j] + rest[j+1:]):
                yield ((a[0], b[0]),) + tail

def transitions(state, previous_out, layer):
    """Generate distinct (new_state, accepting) and one local pairing witness."""
    n, internal, outgoing = layer
    pairs, conflicts, marks = state
    handles = [[] for _ in range(n)]
    left = {(e,c): v for e,(_,v,w) in enumerate(previous_out) for c in range(w)}
    assert {x for p in pairs for x in p} == set(left)
    for i, pair in enumerate(pairs):
        for e,c in pair:
            handles[left[e,c]].append((i, ('in',e)))
    seg_count = len(pairs)
    dup = list(conflicts)
    right = []  # (segment index, next frontier ID)
    for tag, edges in [('int',internal),('out',outgoing)]:
        for e,(u,v,w) in enumerate(edges):
            assert w in (1,2) and 0 <= u < n
            if tag == 'int': assert 0 <= v < n and u != v
            first = seg_count
            for c in range(w):
                i = seg_count; seg_count += 1
                handles[u].append((i,(tag,e)))
                if tag == 'int': handles[v].append((i,(tag,e)))
                else: right.append((i,(e,c)))
            if w == 2: dup.append((first,first+1))
    choices = [tuple(pairings(h)) for h in handles]
    seen = set()
    for witness in product(*choices):
        parent = list(range(seg_count))
        def root(i):
            while parent[i] != i:
                parent[i] = parent[parent[i]]; i = parent[i]
            return i
        for pairs_at_v in witness:
            for i,j in pairs_at_v:
                parent[root(i)] = root(j)
        if any(root(i)==root(j) for i,j in dup): continue
        endpoints = defaultdict(list)
        for i,k in right: endpoints[root(i)].append(k)
        assert all(len(v)==2 for v in endpoints.values())
        new_pairs = tuple(sorted(tuple(sorted(v)) for v in endpoints.values()))
        index = {p:i for i,p in enumerate(new_pairs)}
        comp = {r:index[tuple(sorted(v))] for r,v in endpoints.items()}
        new_conflicts = set()
        for i,j in dup:
            ri,rj = root(i),root(j)
            if ri in comp and rj in comp:
                new_conflicts.add(tuple(sorted((comp[ri],comp[rj]))))
        new_marks = {comp[root(i)] for i in marks if root(i) in comp}
        accept = not new_marks
        if accept: new_marks = set(range(len(new_pairs)))
        nxt = (new_pairs,tuple(sorted(new_conflicts)),tuple(sorted(new_marks)))
        key = (nxt,accept)
        if key not in seen:
            seen.add(key)
            yield nxt,accept,witness

def periodic_decide(prefix, period):
    """Return (extends, reachable phase-state count).
    Existence of an accepting edge on a reachable directed cycle is the exact
    Buchi criterion. Iterative reachability avoids recursion-depth dependence.
    """
    assert period
    states = {EMPTY}; prev = ()
    for layer in prefix:
        states = {t for s in states for t,_,_ in transitions(s,prev,layer)}
        prev = layer[2]
    # First period traversal must use the actual prefix incoming interface.
    layer = period[0]
    initial = {(1 % len(period),t) for s in states for t,_,_ in transitions(s,prev,layer)}
    queue = deque(initial); reached = set(initial); adj = {}; accepting = []
    while queue:
        phase,s = queue.popleft(); node = (phase,s); dests = set()
        prev = period[(phase-1)%len(period)][2]
        for t,acc,_ in transitions(s,prev,period[phase]):
            nxt = ((phase+1)%len(period),t); dests.add(nxt)
            if acc: accepting.append((node,nxt))
            if nxt not in reached: reached.add(nxt); queue.append(nxt)
        adj[node] = dests
    for u,v in accepting:
        seen = {v}; q = deque([v])
        while q:
            z = q.popleft()
            if z == u: return True,len(reached)
            for y in adj[z]:
                if y not in seen: seen.add(y); q.append(y)
    return False,len(reached)

def cap(r, prescribed=True, next_in=None):
    if next_in is None: next_in = tuple(range(0,2*r,2))
    assert r>=3 and len(next_in)==r
    return (r,tuple((i,(i+1)%r,1 if prescribed else 2) for i in range(r)),
            tuple((i,next_in[i],2) for i in range(r)))

def ring(r, incoming, next_in, prescribed=True, shift=0):
    incoming = tuple(incoming); next_in = tuple(next_in)
    out = tuple(i for i in range(2*r) if i not in incoming)
    assert len(out)==len(incoming)==len(next_in)==r
    return (2*r,tuple((i,(i+1)%(2*r),1 if prescribed else 2) for i in range(2*r)),
            tuple((u,next_in[(i+shift)%r],2) for i,u in enumerate(out)))

def selftest():
    a=(0,2,4); b=(0,1,2); c=(0,1,3)
    for name,p,expected in [('alternating',a,[False]*3),
                            ('clustered',b,[False,True,True]),
                            ('mixed',c,[False]*3)]:
        for shift in range(3):
            ans,n=periodic_decide([cap(3,True,p)],[ring(3,p,p,True,shift)])
            assert ans==expected[shift],(name,shift,ans)
            print(name,shift,ans,'states',n)
    # Width two uses a two-edge parallel cap, supported by the general model.
    for p,expected in [((0,2),False),((0,1),True)]:
        h=(2,((0,1,1),(1,0,1)),((0,p[0],2),(1,p[1],2)))
        ans,n=periodic_decide([h],[ring(2,p,p,True)])
        assert ans==expected
        print('width two',p,ans,'states',n)
        ans,n=periodic_decide([h],[ring(2,p,p,True),ring(2,p,p,False)])
        assert ans
        print('width two selected/omitted',p,ans,'states',n)

if __name__=='__main__': selftest()
