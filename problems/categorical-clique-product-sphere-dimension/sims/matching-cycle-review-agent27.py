from itertools import product, combinations
from collections import Counter
S='02110 22202 10220 01022 20011 11101 12000 00102 21120 02221 11212 12112 01210'.split()
T='11001 01110 01002 10200 01100 00022 01212 12010 00002 10112 00100 00200 10122'.split()
W=[''.join(x) for x in product('012',repeat=5)]
# Build disjointness graph using coordinate-bit intersections; independent of author's digit loops.
def support(x): return sum(1<<(3*i+int(v)) for i,v in enumerate(x))
b={x:support(x) for x in W}
def edge(x,y): return not (b[x]&b[y])
assert len(set(S+T))==26
E={frozenset((x,y)) for x,y in combinations(S+T,2) if edge(x,y)}
assert E=={frozenset((s,t)) for s,t in zip(S,T)}
D={x:tuple(i for i,s in enumerate(S) if edge(x,s)) for x in W}
assert {x for x in W if not D[x]}==set(S)
# An independent cycle with primitive coefficient at the maximal S facet.
# Integral cochain f(S)=1 vanishes on all (k+1)-boundaries.
assert all(any(edge(x,s) for s in S) for x in set(W)-set(S))
# The explicit cycle has 2^13 facets; check all oriented boundary coefficients cancel.
from collections import defaultdict
boundary=defaultdict(int)
for v in product((0,1),repeat=len(S)):
    face=tuple((S[i],T[i])[x] for i,x in enumerate(v))
    sign=(-1)**sum(v)
    for i in range(len(S)):
        boundary[face[:i]+face[i+1:]]+=sign*(-1)**i
assert not any(boundary.values())
# Map using largest-index neighbor and validate pairwise simplicial property.
f={x:(x if x in S else T[max(D[x])]) for x in W}
assert all(f[x]==x for x in S+T)
assert all(not edge(f[x],f[y]) or edge(x,y) for x,y in combinations(W,2))
print('words',len(W),'target edges',len(E),'degrees',sorted(Counter(map(len,D.values())).items()),'boundary terms',len(boundary),'pairs',len(W)*(len(W)-1)//2,'PASS')
