#!/usr/bin/env python3
"""Replay exact rank-nine totals without sharding and check literal best witnesses."""
import itertools
import re
import subprocess
import sys
exe = sys.argv[1]
for stage,best in [(1,16),(2,19),(3,22),(4,25)]:
    out=subprocess.check_output([exe,"0","1",str(stage)],text=True)
    print(out,end="")
    d=dict((a,int(b)) for a,b in re.findall(r"(\w+)=(\d+)",out.splitlines()[-1]))
    assert d["best"]==best
    if stage==4:
        assert tuple(d[k] for k in ("parent_keys","parents","alreadySat","viable","trials","sat","missingChecks"))==(151331,37825955,12011,363242,3075147,451304,132328924)
    assert "IMPROVING9" not in out
    for line in out.splitlines():
        if not line.startswith("BEST9 "):
            continue
        n=int(re.search(r"core=(\d+)",line)[1])
        es,ls=line.split(" edges=")[1].split(" leaf_at=")
        E=[tuple(map(int,s.split("-"))) for s in es.strip(",").split(",")]
        for s in ls.strip(",").split(","):
            if s:
                E.append((int(s),n))
                n+=1
        A=[set() for _ in range(n)]
        for u,v in E:
            A[u].add(v)
            A[v].add(u)
        assert len(E)-n+1==5+stage
        assert A[6]=={0,7} and A[7]=={6,8} and A[8]=={1,7} and 1 in A[0]
        for u,v in itertools.combinations(range(n),2):
            def dfs(w,p,k):
                if k==1:return v in A[w] and v not in p
                return any(dfs(z,p|{z},k-1) for z in A[w]-p-{v})
            assert dfs(u,{u},5)==(v not in A[u]),(stage,u,v)
print("All completion totals and literal witnesses passed.")
