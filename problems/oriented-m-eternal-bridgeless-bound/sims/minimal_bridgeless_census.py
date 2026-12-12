"""Exact minimal-bridgeless graph census; Python 3 + NetworkX."""
import collections
import itertools
import sys
import time
import networkx as nx

def bits(x):
    while x:
        t = x & -x
        yield t.bit_length()-1
        x ^= t

def winning(n, edges, mask, k):
    out = [1 << i for i in range(n)]
    inc = [0]*n
    for i, (u, v) in enumerate(edges):
        if mask >> i & 1:
            u, v = v, u
        out[u] |= 1 << v
        inc[v] |= 1 << u
    full = (1 << n)-1
    states = {sum(1 << i for i in s)
              for s in itertools.combinations(range(n), k)}
    states = {s for s in states if all(inc[v] & s for v in bits(full ^ s))}
    reach = {}
    for s in states:
        dest = {0}
        for v in bits(s):
            dest = {p | (1 << w) for p in dest for w in bits(out[v] & ~p)}
        reach[s] = dest & states
    while states:
        new = set()
        for s in states:
            covered = s
            for t in reach[s] & states:
                covered |= t
            if covered == full:
                new.add(s)
        if new == states:
            return True
        states = new
    return False

def minimal(g):
    for u, v in list(g.edges()):
        g.remove_edge(u, v)
        redundant = not any(nx.bridges(g))
        g.add_edge(u, v)
        if redundant:
            return False
    return True

def generate(nmax):
    gs = {}
    for n in range(3, nmax+1):
        buckets = collections.defaultdict(list)
        def add(g):
            key = (tuple(sorted(dict(g.degree()).values())),
                   nx.weisfeiler_lehman_graph_hash(g))
            if any(nx.is_isomorphic(g,h) for h in buckets[key]):
                return
            if minimal(g):
                buckets[key].append(g)
        add(nx.cycle_graph(n))
        for m in range(3,n):
            for h in gs[m]:
                for u,v in itertools.combinations_with_replacement(range(m),2):
                    if u == v and n-m == 1:
                        continue
                    g = h.copy()
                    nx.add_path(g,[u,*range(m,n),v])
                    add(g)
        gs[n] = [g for b in buckets.values() for g in b]
        print('gen',n,len(gs[n]),flush=True)
    return gs

def strong(n, edges, mask):
    out, inc = [0]*n, [0]*n
    for i,(u,v) in enumerate(edges):
        if mask >> i & 1:
            u,v = v,u
        out[u] |= 1 << v
        inc[v] |= 1 << u
    if not all(out) or not all(inc):
        return False
    for a in (out,inc):
        s = 1
        while True:
            t = s
            for i in bits(s):
                t |= a[i]
            if t == s:
                break
            s = t
        if s != (1 << n)-1:
            return False
    return True

def run(nmax):
    gs = generate(nmax)
    for n,G in gs.items():
        counts = collections.Counter()
        examples = {}
        t0 = time.time()
        for g in G:
            e = list(g.edges())
            masks = [i for i in range(1 << len(e)) if strong(n,e,i)]
            assert masks
            k = n
            while k>1 and any(winning(n,e,i,k-1) for i in masks):
                k -= 1
            counts[k] += 1
            examples[k] = e
        print('DONE',n,dict(sorted(counts.items())),
              'worst',examples[max(counts)],
              'seconds',round(time.time()-t0,2),flush=True)

if __name__ == '__main__':
    run(int(sys.argv[1]) if len(sys.argv)>1 else 11)
