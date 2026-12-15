#!/usr/bin/env python3
"""Check exact census totals and independently replay all emitted best witnesses."""
import itertools
import re
import subprocess
import sys
exe = sys.argv[1]
expected = [(1,59,10,13),(59,6475,143,16),(2978,517931,1395,19),(151331,37417030,12011,22)]
for q, (parent, attempts, sat, best) in enumerate(expected, 1):
    out = subprocess.check_output([exe,str(q),"27"], text=True)
    print(out, end="")
    last = out.splitlines()[-1]
    fields = dict(re.findall(r"(\w+)=(\d+)",last))
    assert tuple(int(fields[k]) for k in ("parent","attempts","sat","best")) == (parent,attempts,sat,best)
    assert "IMPROVING" not in out
    for line in out.splitlines():
        if not line.startswith("BEST "):
            continue
        n = int(re.search(r"core=(\d+)",line)[1])
        edge_string, leaves = line.split(" edges=")[1].split(" leaf_at=")
        edges = [tuple(map(int,s.split("-"))) for s in edge_string.strip(",").split(",")]
        for s in leaves.strip(",").split(","):
            if s:
                edges.append((int(s),n))
                n += 1
        adj = [set() for _ in range(n)]
        for u,v in edges:
            adj[u].add(v)
            adj[v].add(u)
        assert len(edges)-n+1 == 4+q
        assert adj[6]=={0,7} and adj[7]=={6,8} and adj[8]=={1,7}
        assert 1 in adj[0]
        def path5(u,v):
            def dfs(w,seen,k):
                if k==1:
                    return v in adj[w] and v not in seen
                return any(dfs(z,seen|{z},k-1) for z in adj[w]-seen-{v})
            return dfs(u,{u},5)
        for u,v in itertools.combinations(range(n),2):
            assert path5(u,v)==(v not in adj[u]), (q,u,v)
print("All four exact anchored rank censuses and every best witness passed.")
