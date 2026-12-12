from collections import Counter
from functools import lru_cache

@lru_cache(None)
def ps(n,m):
    if n==0: return [()]
    return [(a,)+b for a in range(min(n,m),0,-1) for b in ps(n-a,a)]

expected={8:6,9:6,10:7,11:7,12:8,13:9}
for b,E in [(8,14),(9,15),(10,15),(11,16),(12,16),(13,17)]:
    n=34+b; h=Counter()
    for v in ps(n,b+2):
        if sum(max(0,a-2) for a in v)>b: continue
        U=[sum((2 if a+c<17 else 1)*c for j,c in enumerate(v) if j!=i and a+c<=17)//(17-a) for i,a in enumerate(v)]
        for K in range(4,E):
            if any(min(u,K)<(K if a>b else max(0,K-b)) for a,u in zip(v,U)): continue
            if sum(a*min(u,K) for a,u in zip(v,U))<34*K: continue
            h[K]+=1
    assert max(h)==expected[b]
    print(b, sorted(h.items()), flush=True)
