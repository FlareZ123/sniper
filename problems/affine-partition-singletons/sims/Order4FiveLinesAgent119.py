"""Exact projective-line intersection census for pure five-label H4."""
from collections import Counter, defaultdict
from itertools import combinations
from functools import reduce
from math import comb
p=17; mu={1,4,13,16}; T=range(18)
R=[[pow(t,j,p) if t!=17 else int(j==8) for j in range(9)] for t in T]
inv=[0]+[pow(i,-1,p) for i in range(1,p)]
def norm(v):
    z=next(x for x in v if x)
    return tuple(x*inv[z]%p for x in v)
D={norm([(R[a][j]+sgn*R[b][j])%p for j in range(9)]) for a,b in combinations(T,2) for sgn in (1,-1)}
assert len(D)==306
six=defaultdict(set); profiles=0
for pts in combinations(T,6):
    fs=[a for a in pts if a!=17]
    w={a:pow(reduce(lambda x,b:x*(a-b)%p,(b for b in fs if b!=a),1),-1,p) for a in fs}
    if 17 in pts:w[17]=16
    for t in pts:
        c={a:-w[a]*inv[w[t]]%p for a in pts if a!=t}
        if not set(c.values())<=mu:continue
        k=norm([(sum(x*x*R[a][j] for a,x in c.items())-R[t][j])%p for j in range(9)])
        six[k].add(t);profiles+=1
assert profiles==1224 and len(six)==612 and all(len(ts)==2 for ts in six.values())
assert D.isdisjoint(six);D.update(six);assert len(D)==918
lines=Counter()
for a,b in combinations(sorted(D),2):
    i=next(i for i,x in enumerate(a) if x);j=next(j for j,x in enumerate(b) if x)
    if j<i:a,b=b,a;i,j=j,i
    c=tuple((y-b[i]*x)%p for x,y in zip(a,b));j=next(j for j,x in enumerate(c) if x)
    c=tuple(x*inv[c[j]]%p for x in c);a=tuple((x-a[j]*y)%p for x,y in zip(a,c))
    lines[bytes(a+c)]+=1
hist=Counter(lines.values());assert hist=={1:399483,3:7140};assert sum(lines.values())==comb(918,2)
print('projective classes',len(D),'projective lines',len(lines),'pair count histogram',sorted(hist.items()))
