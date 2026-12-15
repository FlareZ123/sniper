#!/usr/bin/env python3
"""Replay the guided rank-ten search and check its exact local partition ledger."""
import csv
import itertools
import re
import subprocess
import sys
from pathlib import Path
ledger=Path(__file__).parent.parent/"im-results"/"anchor-rank-ten-agent137.tsv"
rows=[{k:int(v) for k,v in row.items()} for row in csv.DictReader(ledger.open(),delimiter="\t")]
covered=set()
for row in rows:
    ids=set(range(row["part"],151331,row["parts"]))
    assert len(ids)==row["r3nodes"] and not covered&ids
    covered|=ids
assert len(covered)==151331
keys=("r3nodes","r3candidates","final_parents","viable","trials","sat")
assert tuple(sum(row[k] for row in rows) for k in keys)==(151331,3872844,97482042,4246291,72672858,9637656)
assert max(row["best"] for row in rows)==28
out=subprocess.check_output([sys.argv[1],"0","1","6","3"],text=True)
print(out,end="")
line=next(l for l in out.splitlines() if l.startswith("SUMMARYG "))
d={k:int(v) for k,v in re.findall(r"(\w+)=(\d+)",line)}
assert tuple(d[k] for k in ("parent_keys","final_parents","viable","trials","sat","best"))==(151331,97482042,4246291,72672858,9637656,28)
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
    assert len(E)-n+1==10
    assert A[6]=={0,7} and A[7]=={6,8} and A[8]=={1,7} and 1 in A[0]
    for u,v in itertools.combinations(range(n),2):
        def dfs(w,p,k):
            if k==1:return v in A[w] and v not in p
            return any(dfs(z,p|{z},k-1) for z in A[w]-p-{v})
        assert dfs(u,{u},5)==(v not in A[u]),(u,v)
print("Exact rank-ten census, complete local partition ledger, and literal witnesses passed.")
