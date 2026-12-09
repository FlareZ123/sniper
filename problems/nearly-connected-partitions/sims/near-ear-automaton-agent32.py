#!/usr/bin/env python3
"""Exact certificate and deterministic reverse-ear constructive regressions."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations
from random import Random

# Continuation: after adding residue x remove a whole r-bin if needed.
TABLES = {
    5: {
        (): ({0: (), 1: (1,), 2: (2,)}, (0, 1, 2, 4)),
        (1,): ({0: (1,), 2: (1, 2), 4: ()}, tuple(range(5))),
        (2,): ({0: (2,), 1: (1, 2), 3: ()}, (0, 1, 2, 3)),
        (1, 2): ({0: (1, 2), 2: (), 3: (1,), 4: (2,)}, tuple(range(5))),
    },
    7: {
        (): ({0: (), 1: (1,), 2: (2,), 3: (3,)}, (0, 1, 2, 6)),
        (1,): ({0: (1,), 2: (1, 2), 3: (1, 3), 6: ()}, (0, 1, 2, 3, 5, 6)),
        (2,): ({0: (2,), 1: (1, 2), 3: (2, 3), 5: ()}, (0, 1, 2, 3, 4, 5)),
        (3,): ({0: (3,), 1: (1, 3), 2: (2, 3), 4: ()}, (1, 2, 3, 4)),
        (1, 2): ({0: (1, 2), 4: (), 5: (1,), 6: (2,)}, tuple(range(7))),
        (1, 3): ({0: (1, 3), 3: (), 4: (1,), 6: (3,)}, (0, 1, 2, 3, 4)),
        (2, 3): ({0: (2, 3), 2: (), 4: (2,), 5: (3,)}, (0, 1, 2, 4)),
    },
}

@lru_cache(None)
def full_bins(a, r):
    if not a:
        return True
    if sum(a) % r:
        return False
    for k in range(min(len(a)-1, r-1)+1):
        for I in combinations(range(1, len(a)), k):
            if a[0]+sum(a[i] for i in I) == r:
                excluded = {0, *I}
                if full_bins(tuple(x for i, x in enumerate(a) if i not in excluded), r):
                    return True
    return False

@lru_cache(None)
def near(a, r):
    a = tuple(sorted(x for x in a if x))
    if (1+sum(a)) % r:
        return False
    # Hub bin: whole arms totaling r-1, or one suffix of length L-1.
    for k in range(min(len(a), r-1)+1):
        for I in combinations(range(len(a)), k):
            s = sum(a[i] for i in I)
            if s > r-1:
                continue
            J = set(I)
            b = tuple(x for i, x in enumerate(a) if i not in J)
            if s == r-1 and full_bins(b, r):
                return True
            if s < r-1:
                L = r-s
                if L in b:
                    j = b.index(L)
                    if full_bins(b[:j]+b[j+1:]+(1,), r):
                        return True
    return False

def cert():
    transitions = terminal = 0
    for r, T in TABLES.items():
        for p, (A, B) in T.items():
            assert 2*len(A) > r and 2*len(B) > r
            for x, q in A.items():
                assert q in T
                c = Counter(p+((x,) if x else ()))
                d = Counter(q)
                assert not (d-c)
                assert sum((c-d).elements()) in (0, r)
                transitions += 1
            for x in B:
                for a in range(r):
                    b = (r-1-sum(p)-x-a) % r
                    assert near(p+(x,a,b), r), (r,p,x,a,b)
                    terminal += 1
        assert all(near((a,(r-1-a)%r),r) for a in range(r))
    print('finite transition checks', transitions, 'terminal completions', terminal)
    return transitions,terminal

def random_ears(rng):
    n = rng.randrange(3, 9)
    init = list(range(n))+[0]
    ears = [init]
    E = set(tuple(sorted((u,v))) for u,v in zip(init,init[1:]))
    for _ in range(rng.randrange(1, 31)):
        u,v = rng.sample(range(n),2)
        k = rng.randrange(5)
        if not k and tuple(sorted((u,v))) in E:
            continue
        p = [u]+list(range(n,n+k))+[v]
        n += k
        ears.append(p)
        for u,v in zip(p,p[1:]):
            e = tuple(sorted((u,v)))
            assert e not in E
            E.add(e)
    return n,ears,sorted(E)

def solve(r, n, ears, t):
    T = TABLES[r]
    remaining = Counter(v for p in ears[1:] for v in (p[0],p[-1]))
    P = [() for _ in range(n)]
    inc = defaultdict(list)
    def propagate(p,x):
        vals=[]
        for i,(u,v) in enumerate(zip(p,p[1:])):
            y=(t[tuple(sorted((u,v)))]-x)%r
            vals.append((u,x,v,y))
            if i+2 < len(p):
                x=(r-1-sum(inc[v])-y)%r
        return vals
    for p in reversed(ears[1:]):
        u,v=p[0],p[-1]
        Au,Bu=T[P[u]]
        Av,Bv=T[P[v]]
        allowed_u=Au if remaining[u]>1 else Bu
        allowed_v=Av if remaining[v]>1 else Bv
        for x in allowed_u:
            vals=propagate(p,x)
            y=vals[-1][-1]
            if y in allowed_v:break
        else: raise AssertionError(('ear',r,p,P[u],P[v]))
        if remaining[u]>1:P[u]=Au[x]
        if remaining[v]>1:P[v]=Av[y]
        remaining[u]-=1;remaining[v]-=1
        for i,a,j,b in vals:inc[i].append(a);inc[j].append(b)
    p=ears[0]
    vals=propagate(p,0)
    for i,a,j,b in vals:inc[i].append(a);inc[j].append(b)
    assert all(v==0 for v in remaining.values())
    assert all((sum(inc[v])+1)%r==0 for v in range(n))
    assert all(near(tuple(inc[v]),r) for v in range(n))
    return n

def main():
    cert()
    rng=Random(3207)
    cases=vertices=0
    for r in TABLES:
        for _ in range(1000):
            n,ears,E=random_ears(rng)
            t={e:rng.randrange(r) for e in E}
            t[E[-1]]=(t[E[-1]]-n-sum(t.values()))%r
            vertices+=solve(r,n,ears,t);cases+=1
    print('constructive ear instances',cases,'hub profiles',vertices)

if __name__=='__main__':main()
