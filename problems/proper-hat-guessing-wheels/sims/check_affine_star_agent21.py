"""Exact weighted projection for the explicit affine nonbijective near-example."""
from itertools import product
from w5_three_and_dp_agent21 import Q, mul, INV, weights, projected
F = ((6,5,7,3,2,4,4),(3,2,6,7,5,4,7),(4,7,2,6,5,3,4),
     (6,2,7,3,2,4,4),(3,7,2,6,5,3,4))
t={}
for i,h,a,b in product(range(5),Q,Q,Q):
    if h in (a,b): continue
    if a==b: c=a^mul(INV[F[i][-1]],h^a)
    else: c=a^mul(b^a,F[i][mul(h^a,INV[b^a])-2])
    assert c not in (h,a,b)
    t[i,h,a,b]=c
W=weights(t)
pairs=[]
for i in range(5):
    m={(h,k):v for (b,h,k),v in W[i,0].items() if b==1}
    deg={x:sum(v for e,v in m.items() if x in e) for x in range(2,8)}
    pairs.append((sum(m.values()),max(deg.values())))
    assert deg[F[i][-1]]==max(deg.values())
assert pairs==[(12,10),(10,10),(12,10),(12,9),(12,9)]
assert 56*sum(w-d for w,d in pairs)==projected(t)[0]==560
print('weighted star theorem and unrestricted DP agree:',pairs,'minimum 560')
