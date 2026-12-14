"""Exact three-window clique obstruction census for AGL(1,128) x C2."""
from itertools import combinations
Q=127
ALL=(1<<Q)-1
def rot(x,k):
    return ((x<<k)&ALL)|(x>>(Q-k)) if k else x
def cube(ds):
    return frozenset(sum(ds[i] for i in range(3) if (b>>i)&1)%Q for b in range(8))
def rep(ds):
    return min(tuple(sorted(min(x*pow(d,-1,Q)%Q,-x*pow(d,-1,Q)%Q) for x in ds)) for d in ds)
C=sorted({rep((1,a,b)) for a,b in combinations(range(2,64),2) if len(cube((1,a,b)))==8})
assert len(C)==610
hist={}
for i,d in enumerate(C):
    J=sum(1<<j for j in cube(d))
    R=[rot(J,h) for h in range(Q)]
    best=(0,0,0)
    for a,b in combinations(range(1,Q),2):
        m=((J&R[a])|(J&R[b])|(R[a]&R[b])).bit_count()
        if m>best[0]:best=(m,a,b)
    hist[best[0]]=hist.get(best[0],0)+1
    if best[0]>8: print("EXCLUDED",i,d,best)
assert hist=={8:498,9:54,10:57,11:1}
print("PASS",sorted(hist.items()),"excluded",112)
