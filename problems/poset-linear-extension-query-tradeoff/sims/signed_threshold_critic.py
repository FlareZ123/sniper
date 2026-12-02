from itertools import product, combinations, permutations
from random import Random
from bisect import bisect_left

def check(signs,L):
    d,b=len(signs),len(signs[0])
    A=list(product(range(L),repeat=b)); n=len(A)
    orders=[sorted(A,key=lambda x:tuple(s*t for s,t in zip(row,x))) for row in signs]
    rank=[{x:j+1 for j,x in enumerate(order)} for order in orders]
    lower=[tuple(rank[i][x] for i in range(d)) for x in A]
    pts=[tuple(2*n*t for t in x) for x in lower]
    pts += [tuple(2*n*t+n if j==i else 2*n*(n+1)-t for j in range(d)) for i in range(d) for t in range(n)]
    for u,p in enumerate(pts):
        for v,q in enumerate(pts):
            if u==v:continue
            expected=u<n<=v and lower[u][(v-n)//n]<=(v-n)%n
            assert all(a<=b for a,b in zip(p,q))==expected
    assert len({order[-1] for order in orders})==d
    for i,j in combinations(range(d),2):
        tails=[]
        for x in orders[i]:
            v=rank[j][x]; k=bisect_left(tails,v)
            if k==len(tails):tails.append(v)
            else:tails[k]=v
        assert len(tails)==L
    def capacity(seq):
        mins=[n+1]*d; c=0
        for x in reversed(seq):
            mins=[min(t,v) for t,v in zip(mins,x)]
            c+=sum(t==v for t,v in zip(mins,x))>=2
        return c
    if L==2:
        mx=max(map(capacity,permutations(lower)))
    else:
        rng=Random(1701); mx=0
        for _ in range(500):
            seq=lower[:];rng.shuffle(seq);mx=max(mx,capacity(seq))
    assert mx<=1+d*(d-1)//2*(L-1)
    print(f'd={d}, L={L}, N={(d+1)*n}, embedding pairs={len(pts)*(len(pts)-1)}, capacity max observed={mx}, PASS')

for signs in [[(1,1,-1),(1,-1,1),(-1,1,1)],[(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)]]:
    for L in (2,3,4,5):check(signs,L)
