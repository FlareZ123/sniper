"""Exact global linear envelope using the existing certified component costs."""
from itertools import combinations
from math import comb, ceil
from fractions import Fraction as Q
N,D,T=1287,360360,71
triples=sorted(sum(1<<i for i in c) for c in combinations(range(8),3))
opts=[]
for m in range(2,15):
    L=[255^x for x in triples[:m-1]]
    star=2*sum(Q(comb(12-r,4),N)*Q(sum(any(s&a==a for a in L)
        for s in [sum(1<<i for i in c) for c in combinations(range(8),r)]),comb(8,r))
        for r in range(5,9))
    assert (D*star).denominator==1
    opts.append((m,1,int(D*star)))
opts += [(m,t,int(Q(w)*D)) for m,t,w in [(4,2,Q(1,66)),(5,2,Q(17,924)),
    (5,3,Q(30,1001)),(6,2,Q(103,5148)),(6,3,Q(43,2002)),
    (7,2,Q(7560,D)),(7,3,Q(8320,D)),(7,4,Q(12100,D))]]
for m in range(8,15):
    for t in range(2,m-(5*m+12)//13+1):
        v=ceil((Q(127,49)*m+Q(95,56)*t)*D/N)
        if (m,t)==(10,5): v=9400
        opts.append((m,t,v))
assert len(opts)==58
assert all(w>=735*m+410*t for m,t,w in opts)
vals=[(Q(735*(496-I)+410*T+560*I-D)+
    Q(I*max(0,7*(I-165))*D,33*150150),I) for I in range(497)]
assert min(vals)==(Q(20268,55),254)
print(len(opts),min(vals),min(vals)[0]/D)
