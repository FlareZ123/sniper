#!/usr/bin/env python3
"""Exact diagnostic for necessary one-above-boundary equality constraints.

Enumerates pure d-uniform families with (d-1)-codegrees 0 or r on r+d
exterior colors; checks full support, an inactive core, and all-d-mark
rainbow coloring of active cores grouped by their unique missing extension.
The accompanying analytic proof, not this small census, covers every size.
"""
from itertools import combinations
from collections import Counter


def coloring(adj, d):
    n = len(adj)
    col = [-1] * n
    def rec(done):
        if done == n:
            return True
        v = max((i for i in range(n) if col[i] < 0),
                key=lambda i: (len({col[j] for j in adj[i] if col[j]>=0}), len(adj[i])))
        used = {col[j] for j in adj[v] if col[j]>=0}
        cap = min(d, max(col, default=-1)+2)
        for c in range(cap):
            if c not in used:
                col[v] = c
                if rec(done+1):
                    return True
                col[v] = -1
        return False
    return rec(0)


def census(r, d):
    n = r+d
    masks = lambda k: [sum(1<<i for i in c) for c in combinations(range(n), k)]
    cores, pure = masks(d-1), masks(d)
    core_edges = [tuple(i for i,t in enumerate(pure) if t&s == s) for s in cores]
    pure_cores = [tuple(i for i,s in enumerate(cores) if t&s == s) for t in pure]
    opts = [tuple((0,)*(r+1) if j==r+1 else tuple(int(i!=j) for i in range(r+1)) for j in range(r+2)) for _ in cores]
    cnt = Counter()
    def visit(a, viable):
        if not any(len(o)>1 for o in viable):
            if 1 not in a:
                cnt['empty'] += 1
                return
            cnt['nonempty'] += 1
            union = 0
            for i,t in enumerate(pure):
                if a[i]: union |= t
            if union != (1<<n)-1:
                cnt['not_full_support'] += 1
                return
            if all(sum(a[i] for i in ee) for ee in core_edges):
                cnt['all_cores_active'] += 1
                return
            # Active core must be labeled by its unique missing d-set; all
            # cores with the same missing extension receive the same label.
            missing = {}
            for i,ee in enumerate(core_edges):
                if sum(a[j] for j in ee):
                    missing[i] = next(j for j in ee if not a[j])
            group = {j:i for i,j in enumerate(sorted(set(missing.values())))}
            adj = [set() for _ in group]
            for i,cc in enumerate(pure_cores):
                if not a[i]: continue
                gg = [group[missing[j]] for j in cc]
                assert len(set(gg)) == d
                for u,v in combinations(gg,2):
                    adj[u].add(v); adj[v].add(u)
            if coloring(adj,d):
                cnt['survivors'] += 1
            else:
                cnt['coloring_impossible'] += 1
            return
        k = min((i for i,o in enumerate(viable) if len(o)>1),key=lambda i:len(viable[i]))
        for option in viable[k]:
            b = a[:]
            for j,x in zip(core_edges[k], option): b[j]=x
            vv = [o[:] for o in viable]
            vv[k] = (option,)
            while True:
                changed = False
                for i,ee in enumerate(core_edges):
                    oo = tuple(o for o in vv[i] if all(b[j]<0 or b[j]==x for j,x in zip(ee,o)))
                    if not oo: break
                    vv[i]=oo
                    for t,j in enumerate(ee):
                        if b[j] < 0 and all(o[t] == oo[0][t] for o in oo):
                            b[j]=oo[0][t]; changed=True
                else:
                    if changed: continue
                    visit(b,vv)
                break
    visit([-1]*len(pure), opts)
    assert cnt['survivors']==0, (r,d,cnt)
    return dict(cnt)

if __name__ == '__main__':
    for r,d in [(2,2),(2,3),(3,2),(3,3),(3,4),(4,2),(4,3),(4,4),(4,5)]:
        print(f's={r+1},d={d}: {census(r,d)} PASS',flush=True)
