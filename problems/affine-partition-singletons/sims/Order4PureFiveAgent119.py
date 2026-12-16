"""Exact six-ray defect census for pure H4, five residual labels in a row."""
from itertools import combinations
from functools import reduce
from collections import defaultdict, Counter

p=17
mu={1,4,13,16}
T=range(18)
R=[[pow(t,j,p) if t!=17 else int(j==8) for j in range(9)] for t in T]
D=defaultdict(set)
profiles=0
for pts in combinations(T,6):
    fs=[a for a in pts if a!=17]
    w={a:pow(reduce(lambda x,b:x*(a-b)%p,(b for b in fs if b!=a),1),-1,p) for a in fs}
    if 17 in pts:
        w[17]=16
    for t in pts:
        c={a:-w[a]*pow(w[t],-1,p)%p for a in pts if a!=t}
        if not set(c.values())<=mu:
            continue
        v=[(sum(x*x*R[a][j] for a,x in c.items())-R[t][j])%p for j in range(9)]
        z=next(x for x in v if x)
        k=tuple(x*pow(z,-1,p)%p for x in v)
        D[k].add(t)
        profiles+=1
hist=Counter(map(len,D.values()))
assert profiles==1224 and len(D)==612 and hist==Counter({2:612})
print("six-ray profiles",profiles,"projective defects",len(D),"target-count histogram",dict(hist))
