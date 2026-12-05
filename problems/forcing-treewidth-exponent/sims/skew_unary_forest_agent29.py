"""Literal diagnostic for unary-forest compression. Python 3, stdlib only."""
import itertools
import random
from collections import Counter

def close(rows, seeds):
    s = set(seeds)
    while True:
        t = {next(iter(x)) for r in rows if len(x := set(r)-s) == 1}
        if not t:
            return s
        s |= t

def best(n, rows):
    for k in range(n+1):
        for s in itertools.combinations(range(n), k):
            if len(close(rows,s)) == n:
                return k

def compress(n, rows):
    par = list(range(n))
    def find(x):
        while par[x] != x:
            x = par[x]
        return x
    for r in rows:
        if len(r) == 2:
            a,b = map(find,r)
            par[a] = b
    names = {r:i for i,r in enumerate(sorted(set(map(find,range(n)))))}
    c = [names[find(i)] for i in range(n)]
    q = len(names)
    rr = []
    for r in rows:
        if len(r) == 2:
            continue
        counts = Counter(c[x] for x in r)
        rr.append((set(counts),{v for v,t in counts.items() if t == 1}))
    surplus_eq = q-len(rr)
    assert surplus_eq >= 0
    rr += [(set(),set())]*surplus_eq
    dead = sum(not t for s,t in rr)
    arcs = [(next(iter(s-{v})),v,i) for i,(s,t) in enumerate(rr)
            if len(s)==2 and len(t)==1 for v in t]
    reach = [{v} for v in range(q)]
    for u,v,i in arcs:
        reach[u].add(v)
    for k in range(q):
        for i in range(q):
            if k in reach[i]:
                reach[i] |= reach[k]
    roots = []
    for v in range(q):
        if any(v in reach[u] and u not in reach[v] for u in range(q)):
            continue
        if any(u<v and v in reach[u] for u in range(q)):
            continue
        roots.append(v)
    owner = {v:v for v in roots}
    forest = set()
    while len(owner) < q:
        old = len(owner)
        for u,v,i in arcs:
            if u in owner and v not in owner:
                owner[v] = owner[u]
                forest.add(i)
        assert len(owner)>old
    rules = []
    h = 0
    safe = True
    for i,(s,t) in enumerate(rr):
        if i in forest:
            continue
        local = []
        for v in t:
            A = {owner[u] for u in s-{v}}
            if v not in roots:
                if owner[v] not in A:
                    safe = False
            elif v not in A:
                local.append((A,v))
        if len(local)>1:
            h += 1
        rules += local
    def cl(s):
        s = set(s)
        while True:
            t = {v for a,v in rules if a<=s}-s
            if not t:
                return s
            s |= t
    b2 = next(k for k in range(len(roots)+1)
              if any(len(cl(s))==len(roots) for s in itertools.combinations(roots,k)))
    return b2,dead,safe,h,roots,rules

def main():
    cnt = tight = safecnt = 0
    cases = []
    for n in range(1,4):
        subsets = [tuple(j for j in range(n) if m>>j&1) for m in range(1<<n)]
        cases.extend((n,rows) for rows in itertools.product(subsets,repeat=n))
    rng = random.Random(2920261205)
    for _ in range(1500):
        n = rng.randrange(4,9)
        rows = [tuple(j for j in range(n) if rng.random()<.32) for i in range(n)]
        cases.append((n,rows))
    for n,rows in cases:
        a = best(n,rows)
        b,d,s,h,*_ = compress(n,rows)
        assert a<=b<=2*a-d, (n,rows,a,b,d)
        if s:
            assert a==b
            safecnt += 1
        if a and b==2*a:
            tight += 1
        cnt += 1
    ex = [(0,1),(2,3),(0,1,4),(2,3,5),(5,0,4),(2,5,4)]
    assert best(6,ex)==1 and compress(6,ex)[:4]==(2,0,False,0)
    print("PASS",cnt,"safe",safecnt,"tight",tight,"explicit sharp example")

if __name__=="__main__":
    main()
