#!/usr/bin/env python3
"""Finite check of the repaired core-margin templates and their inverse fibers."""
import itertools, json, collections, time

def bad(margin):
    return sorted(x for x in margin if x) in ([2], [2, 2])

def margins(E, C):
    return ([sum((u,v) in E for v in C) for u in C],
            [sum((u,v) in E for u in C) for v in C])

def switch(E, a, b, c, d):
    assert len({a,b,c,d}) == 4
    assert (a,b) in E and (c,d) in E
    assert (a,d) not in E and (c,b) not in E
    return (E - {(a,b),(c,d)}) | {(a,d),(c,b)}

def row_repair(E, C, H):
    r, s = margins(E, C)
    X = {u for u,x in zip(C,r) if x}
    heads = {u for u,x in zip(C,s) if x}
    w = min(heads - X)
    v = min(heads - {w})
    u = min(u for u in X if (u,v) in E)
    y = min(y for y in H if (w,y) in E)
    return switch(E, u, v, w, y)

def repair(E, C, H):
    r, s = margins(E, C)
    br, bc = bad(r), bad(s)
    if not br and not bc:
        return E, "identity"
    if br and not bc:
        return row_repair(E,C,H), "row"
    if bc and not br:
        reverse = {(v,u) for u,v in E}
        fixed = row_repair(reverse,C,H)
        return {(v,u) for u,v in fixed}, "column"
    u,x = sorted(u for u,x in zip(C,r) if x)
    v,w = sorted(u for u,x in zip(C,s) if x)
    y = min(y for y in H if (w,y) in E)
    first = switch(E,u,v,w,y)
    z = min(z for z in H if (z,x) in first)
    return switch(first,u,w,z,x), "both"

def degrees(E, n):
    return ([sum(a==u for a,b in E) for u in range(n)],
            [sum(b==u for a,b in E) for u in range(n)])

def check(E, C, H):
    n = len(C) + len(H)
    out, branch = repair(E,C,H)
    assert degrees(E,n) == degrees(out,n)
    assert sum(u in C and v in C for u,v in E) == sum(u in C and v in C for u,v in out)
    assert sum(u in H and v in H for u,v in E) == sum(u in H and v in H for u,v in out)
    r,s = margins(out,C)
    assert not bad(r) and not bad(s)
    if branch == "both":
        sig = {u:(r[i],s[i]) for i,u in enumerate(C)}
        def unique(pair):
            found = [u for u in C if sig[u] == pair]
            assert len(found) == 1
            return found[0]
        u,x,v,w = [unique(pair) for pair in [(1,0),(2,1),(0,2),(1,1)]]
        y, = [h for h in H if (u,h) in out]
        z, = [h for h in H if (h,w) in out]
        first = switch(out,u,x,z,w)
        recovered = switch(first,u,y,w,v)
        assert recovered == E
    return frozenset(out), branch

def verify():
    start = time.perf_counter()
    C,H,n = (0,1,2),(3,4),5
    choices = []
    for u in range(n):
        available = [v for v in range(n) if v != u]
        cap = 2 if u in C else 4
        choices.append([tuple(t) for k in range(cap+1)
                        for t in itertools.combinations(available,k)])
    fibers = collections.Counter()
    branches = {x:collections.Counter() for x in ["identity","row","column","both"]}
    counts = collections.Counter()
    for rows in itertools.product(*choices):
        outdegrees = list(map(len,rows))
        indegrees = [sum(v in row for row in rows) for v in range(n)]
        if indegrees != outdegrees:
            continue
        E = {(u,v) for u,row in enumerate(rows) for v in row}
        if sum(u in C and v in C for u,v in E) % 2:
            continue
        out,branch = check(E,C,H)
        fibers[out] += 1
        branches[branch][out] += 1
        counts[branch] += 1
    assert max(fibers.values(),default=0) <= 6
    assert max(branches["row"].values(),default=0) <= 2
    assert max(branches["column"].values(),default=0) <= 2
    C,H = (0,1,2,3),(4,5,6)
    both_fibers = collections.Counter()
    both_inputs = 0
    hub_arcs = [(u,v) for u in H for v in H if u != v]
    pairs = list(itertools.combinations(H,2))
    for a,b,c,d in itertools.product(pairs,repeat=4):
        cross = {(h,0) for h in a} | {(h,1) for h in b} | {(2,h) for h in c} | {(3,h) for h in d}
        fixed = cross | {(0,2),(0,3),(1,2),(1,3)}
        for mask in range(1 << len(hub_arcs)):
            E = fixed | {arc for bit,arc in enumerate(hub_arcs) if (mask >> bit) & 1}
            outdegrees,indegrees = degrees(E,7)
            if outdegrees != indegrees:
                continue
            out,branch = check(E,C,H)
            assert branch == "both"
            both_inputs += 1
            both_fibers[out] += 1
    assert max(both_fibers.values(),default=0) <= 1
    return {
        "status":"PASS",
        "scope":"All balanced loopless five-vertex digraphs with C={0,1,2}, H={3,4}, core degree cap2 and even core arc count; all balanced seven-vertex completions of a fixed directed K2,2 core with three hubs.",
        "five_vertex_inputs":sum(counts.values()),
        "branch_counts":dict(counts),
        "five_vertex_max_fiber":max(fibers.values()),
        "branch_max_fibers":{k:max(v.values(),default=0) for k,v in branches.items()},
        "both_bad_seven_vertex_inputs":both_inputs,
        "both_bad_max_fiber":max(both_fibers.values(),default=0),
        "both_bad_inverse_reconstructed_from_signatures":True,
        "seconds":round(time.perf_counter()-start,3),
    }

if __name__ == "__main__":
    print(json.dumps(verify(),indent=2))
