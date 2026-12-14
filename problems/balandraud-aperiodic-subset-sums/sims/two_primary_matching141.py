#!/usr/bin/env python3
"""Exact scalar gate (default), or small sequence diagnostic (--small).
Run default on stdout of byte-identical RankTwoProjectedCaps94.cpp.
The diagnostic is not needed by the analytic theorem.
"""
from collections import Counter
from itertools import product
import sys


def v2(n):
    return (n & -n).bit_length() - 1


def types(M):
    e = v2(M)
    return [(e-c, c) for c in range(1, e//2+1)]


def best_bound(M, a, c, b, old=False):
    best = None
    for j in range(1, a+1):
        for k in range(1, c+1):
            v = (1 << (j-1)) + (1 << (k-1)) - 2
            if 2*(v+1) > b or (old and (j > 2 or k > 2)):
                continue
            q = M//(1 << (j+k))
            t = 1 << ((j < a) + (k < c))
            # Cyclic quotient: new sharp weighted matching. Elementary
            # quotient: A138's sharp star bound. Otherwise ordinary matching.
            sharp = min(j,k) == 1 or max(j,k) <= 2
            bound = q+t-2+(2 if sharp else 4)*v
            if best is None or bound < best[0]:
                best = (bound,j,k,v,sharp)
    assert best is not None
    return best


def gate():
    rows = [tuple(map(int,l.split())) for l in sys.stdin if l.strip()]
    assert len(rows) == len(set(rows)) == 8487
    counts = Counter()
    oldrows = newrows = 0
    gains = Counter()
    bins = Counter()
    res = []
    for m,M,u,b in rows:
        any_old = any_new = False
        for a,c in types(M):
            counts['typed'] += 1
            old = best_bound(M,a,c,b,True)
            new = best_bound(M,a,c,b)
            assert new[0] <= old[0]
            if m+u > old[0]:
                counts['old'] += 1
            else:
                any_old = True
                if m+u > new[0]:
                    counts['new'] += 1
                    gains[(a,c)] += 1
                    bins[(new[1],new[2])] += 1
                else:
                    counts['remain'] += 1
                    any_new = True
                    res.append((m,M,u,b,a,c))
        oldrows += any_old
        newrows += any_new
    assert counts == {'typed':11421,'remain':7076,'old':2313,'new':2032}
    assert (oldrows,newrows) == (7824,6625)
    assert (max(x[0] for x in res),max(x[1] for x in res),max(x[2] for x in res)) == (84,2408,29)
    print(dict(counts),'untyped surviving old/new',oldrows,newrows,file=sys.stderr)
    print('new by type',sorted(gains.items()),'new by selected P',sorted(bins.items()),file=sys.stderr)
    for x in res:
        print(*x)


def small(rad):
    g = list(product(*[range(n) for n in rad]))
    idx = {v:i for i,v in enumerate(g)}
    q = 1
    for n in rad:
        q *= n//2
    pr = [tuple(x%(n//2) for x,n in zip(v,rad)) for v in g]
    # Sign reversal translates subset sums; canonical sign loses no sequence.
    cand = [i for i,v in enumerate(g) if any((2*x)%n for x,n in zip(v,rad))
            and v <= tuple((-x)%n for x,n in zip(v,rad))]
    shifts = {i:[idx[tuple((x+y)%n for x,y,n in zip(v,g[i],rad))] for v in g] for i in cand}
    maskT = [sum(1<<j for j,w in enumerate(g) if pr[j]==pr[i] and j!=i) for i in range(len(g))]
    nodes = 0
    best = []
    def dfs(mask,start,seq):
        nonlocal nodes,best
        nodes += 1
        if len(seq)>len(best):
            best=seq[:]
        # Each addition must grow (otherwise an orbit gives a T-collision).
        if len(seq)+q-mask.bit_count()<=len(best):
            return
        for k in range(start,len(cand)):
            j=cand[k]
            shifted=0
            a=mask
            while a:
                x=(a&-a).bit_length()-1
                a&=a-1
                y=shifts[j][x]
                if mask&maskT[y]:
                    break
                shifted|=1<<y
            else:
                new=mask|shifted
                assert new!=mask
                dfs(new,k,seq+[j])
    dfs(1,0,[])
    expected=sum(n//2-1 for n in rad)
    assert len(best)==expected
    print(rad,'max',len(best),'nodes',nodes,'witness',[g[i] for i in best])


if __name__ == '__main__':
    if sys.argv[1:] == ['--small']:
        for r in [(4,),(8,),(16,),(4,4),(8,4),(8,8),(4,4,4),(8,4,4),(16,4)]:
            small(r)
    else:
        assert len(sys.argv)==1
        gate()
