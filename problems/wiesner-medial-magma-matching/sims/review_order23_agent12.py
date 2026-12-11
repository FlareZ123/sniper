#!/usr/bin/env python3
"""Independent exact replay of A77 order-23 table and cover masks.
Run from any directory; reads the adjacent tracked manuscript and Lean source.
"""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import re, hashlib

root = Path(__file__).resolve().parents[1]
paper = (root / "im-results/finite-23-witness-agent77.md").read_text()
lean = (root / "sims/Medial23Agent77.lean").read_text()
rows = re.search(r"```\n([0-8\n]+)\n```", paper)[1].splitlines()
assert len(rows) == 23 and all(len(r) == 23 for r in rows)
T = [[14+int(z) for z in r] for r in rows]
assert set(z for r in T for z in r) == set(range(14,23))
assert hashlib.sha256(bytes(z-14 for r in T for z in r)).hexdigest() == "3d8606e176626f3052ab53182aed61e0f2b3d721692a9dfaf359f3fef9aea8c4"
def array_rows(start,end):
    s=lean.split(start,1)[1].split(end,1)[0]
    return [[int(v) for v in m.split(",")] for m in re.findall(r"#\[([0-9, ]+)\]",s)]
assert array_rows("def table :", "def mul") == T
M = array_rows("def masks :", "def chooseL")
assert len(M)==23 and all(len(r)==23 for r in M)
S=range(23)
assert all(T[a][b]==T[b][a] for a,b in product(S,repeat=2))
assert all(T[T[a][b]][T[c][d]]==T[T[a][c]][T[b][d]] for a,b,c,d in product(S,repeat=4))
edges=0
for a,b in product(S,repeat=2):
    if a==b: continue
    L={x for x in S if x!=b and (M[a][b]>>(T[a][x]-14))&1}
    R={y for y in S if y!=a and not ((M[a][b]>>(T[b][y]-14))&1)}
    assert len(L)+len(R)<=10
    for x,y in product(S,repeat=2):
        if x!=b and y!=a and T[a][x]==T[b][y]:
            edges+=1
            assert x in L or y in R
assert edges==24928
hist=Counter()
classes=[(-1,None) for _ in range(3)]
for a,b in combinations(S,2):
    mate={}
    def augment(x,seen):
        for y in S:
            if y==a or y in seen or T[a][x]!=T[b][y]: continue
            seen.add(y)
            if y not in mate or augment(mate[y],seen):
                mate[y]=x
                return True
        return False
    for x in S:
        if x!=b: augment(x,set())
    r=len(mate)
    assert r<=10
    hist[r]+=1
    k=int(a>=14)+int(b>=14)
    classes[k]=max(classes[k],(r,(a,b)))
assert [hist[i] for i in range(11)]==[1,4,19,24,15,18,8,17,14,35,98]
assert classes==[(10,(11,13)),(10,(13,20)),(10,(21,22))]
print("PASS", 23**4, "medial quadruples,", sum(hist.values()), "matching graphs,",edges,"legal ordered edges;",classes)
