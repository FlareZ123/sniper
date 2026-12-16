"""Exact necessary-condition exclusion for boundary-only reciprocal-coin rigidity."""
from collections import defaultdict
from functools import lru_cache
import sys

@lru_cache(None)
def factor(m):
    p = 2
    out = []
    while p*p <= m:
        if m % p == 0:
            e = 0
            while m % p == 0:
                m //= p
                e += 1
            out.append((p,e))
        p += 1 if p == 2 else 2
    if m > 1:
        out.append((m,1))
    return out

@lru_cache(None)
def squarefree(m):
    s = q = 1
    for p,e in factor(m):
        s *= p**(e % 2)
        q *= p**(e // 2)
    return s,q

@lru_cache(None)
def signs(d):
    s,q = squarefree(d-1)
    out = {}
    for p,e in factor(d):
        if p == 2:
            continue
        r = pow(q,-1,p)
        r = min(r,p-r)
        assert (r*r+s) % p == 0
        out[p] = e if (q*r+1) % p == 0 else -e
    return out

def groups(N):
    edges = defaultdict(list)
    for a in range(1,N+1):
        for b in range(a,N+1):
            d = a*b
            if d > 1:
                edges[squarefree(d-1)[0]].append((a,b,d))
    good = {}
    for s,ed in edges.items():
        ds = {d for a,b,d in ed}
        while ds:
            pos = {p for d in ds for p,e in signs(d).items() if e>0}
            neg = {p for d in ds for p,e in signs(d).items() if e<0}
            bad = pos ^ neg
            nd = {d for d in ds if not (bad & signs(d).keys())}
            if nd == ds:
                break
            ds = nd
        if len(ds) == 1 and next(iter(ds)) not in (2,4):
            ds.clear()
        if ds:
            good[s] = [(a,b) for a,b,d in ed if d in ds]
    return good

def connected(N,ed):
    adj = [set() for _ in range(N+1)]
    for a,b in ed:
        adj[a].add(b)
        adj[b].add(a)
    reached = {1}
    todo = [1]
    while todo:
        a = todo.pop()
        for b in adj[a] - reached:
            reached.add(b)
            todo.append(b)
    return len(reached)==N

def check(N):
    g = groups(N)
    masks = {s:sum(1<<(a-1) for a in {a for e in ed for a in e})
             for s,ed in g.items()}
    full = (1<<N)-1
    candidates = [(s,t) for s in g for t in g if s<t and masks[s]|masks[t]==full]
    return [(s,t) for s,t in candidates if connected(N,g[s]+g[t])],len(candidates)

if __name__ == '__main__':
    hi = int(sys.argv[1]) if len(sys.argv)>1 else 150
    lo = int(sys.argv[2]) if len(sys.argv)>2 else 5
    total = 0
    for n in range(lo,hi+1):
        survivors,pairs = check(n-1)
        assert not survivors, (n,survivors)
        total += pairs
    print(f'PASS: all-boundary necessary condition excluded for {lo} <= n <= {hi}; {total} pairs with full support tested for connectivity.')
