#!/usr/bin/env python3
"""Extend exact multiplicity positivity to short-chain length six.
Use only integer coefficient arithmetic after importing the Newton generator.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from check_width2_multiplicity23 import paths, polynomial


def canonical(types, a):
    # Reverse both chains: (l,r) maps to (a-r,a-l).
    # Empty columns are merged since they cannot enter any matching.
    t = tuple((l,r) for l,r in types if l < r)
    refl = tuple((a-r,a-l) for l,r in reversed(t))
    return ((0,0),) + min(t, refl)


@lru_cache(None)
def midpairs(a):
    """All unordered distinct nonnegative midpoint pairs of the same degree."""
    inds = [i for i,x in enumerate(a) if x]
    K = sum(a)
    ans = []
    def walk(j, t, left):
        if j == len(inds):
            if left == 0:
                b = [0]*len(a)
                for i,x in zip(inds,t):
                    b[i] = x
                b = tuple(b)
                g = tuple(2*y-x for x,y in zip(b,a))
                if b < g:
                    ans.append((b,g))
            return
        for i in range(min(2*a[inds[j]],left)+1):
            walk(j+1,t+(i,),left-i)
    walk(0,(),K)
    return tuple(ans)


def greedy(co, mode):
    c = {a:2*v for a,v in co.items() if v}
    neg = [a for a,v in c.items() if v < 0]
    pairs = {a:[(b,g) for b,g in midpairs(a)
                if c.get(b,0)>0 and c.get(g,0)>0] for a in neg}
    if mode == 0:
        order = sorted(neg,key=lambda a:len(pairs[a]))
    else:
        order = sorted(neg,key=lambda a:sum(min(c[b],c[g]) for b,g in pairs[a])+c[a])
    cert = []
    for a in order:
        for b,g in sorted(pairs[a],key=lambda t:-min(c[t[0]],c[t[1]])):
            q = min(c[b],c[g],-c[a]//2)
            if q > 0:
                c[a] += 2*q
                c[b] -= q
                c[g] -= q
                cert.append((a,b,g,q))
        if c[a] < 0:
            return None
    return cert


def elevate(co):
    """Multiply by B=sum_i X_i exactly."""
    p = defaultdict(int)
    for e,c in co.items():
        for i in range(len(e)):
            f = e[:i]+(e[i]+1,)+e[i+1:]
            p[f] += c
    return {e:c for e,c in p.items() if c}


def check(a, types):
    co = polynomial(a, types)
    ans = []
    for d in range(1,a+1):
        p = {e:c for e,c in co.items() if sum(e)==d}
        for N in range(7):
            cert = greedy(p,0)
            if cert is None:
                cert = greedy(p,1)
            if cert is not None:
                res = defaultdict(int,{e:2*c for e,c in p.items()})
                for e,b,g,q in cert:
                    assert q>0 and b!=g
                    assert all(x>=0 for v in (e,b,g) for x in v)
                    assert all(x+y==2*z for x,y,z in zip(b,g,e))
                    res[e] += 2*q
                    res[b] -= q
                    res[g] -= q
                assert all(c>=0 for c in res.values())
                ans.append((N,len(cert)))
                break
            p = elevate(p)
        else:
            raise AssertionError((a,d,types))
    return ans


def main():
    a = 6
    raw = list(paths(a))
    reps = sorted({canonical(p,a) for p in raw})
    assert len(raw)==132 and len(reps)==76
    hist = Counter()
    count = 0
    for types in reps:
        ans = check(a,types)
        for N,k in ans:
            hist[N] += 1
            count += k
    print('PASS:',len(raw),'raw paths;',len(reps),'representatives;',count,'triples')
    print('elevation exponents over',sum(hist.values()),'homogeneous parts:',sorted(hist.items()))

if __name__ == '__main__':
    main()
