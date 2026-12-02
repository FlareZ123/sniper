from itertools import combinations, product
from math import comb

def critical(d):
    m=d//2
    V=set(range(d))
    if d%2:
        return [frozenset(s) for s in combinations(V,m+1)]
    return ([frozenset(s) for s in combinations(V,m) if 0 in s]
            +[frozenset(s) for s in combinations(V,m+1) if 0 not in s])

checks=0
for d in range(3,13):
    F=critical(d); V=frozenset(range(d)); b=comb(d,d//2+1)
    assert len(F)==b and len(set(F))==b
    for S in F:
        assert 2<=len(S)<d
        for T in F:
            if T!=S:
                assert T&S and T-S
                checks+=1
    for mask in range(1<<d):
        A=frozenset(i for i in V if mask>>i&1)
        assert any(S<=A or S<=V-A for S in F)
        checks+=1
    print(f'd={d}, b={b}: criticality and private colorings PASS')

# Exhaust all complement-free middle-layer families on 4 and 6 points.
for d in (4,6):
    m=d//2; full=(1<<d)-1
    middle=[sum(1<<i for i in s) for s in combinations(range(d),m)]
    pairs=[(s,full^s) for s in middle if s<(full^s)]
    shadow={s:{s|(1<<i) for i in range(d) if not s>>i&1} for s in middle}
    count=0
    for options in product((0,1,2),repeat=len(pairs)):
        family=[p[o-1] for p,o in zip(pairs,options) if o]
        union=set().union(*(shadow[s] for s in family))
        assert len(union)>=len(family)
        count+=1
    print(f'd={d}, {count} complement-free middle families: shadow PASS')

# Independently test exact signed-order comparisons for L=2.
for d in (3,4,5):
    F=critical(d); b=len(F)
    points=list(product(range(2),repeat=b))
    signs=[[1 if i in S else -1 for S in F] for i in range(d)]
    rank=[]
    for i in range(d):
        order=sorted(range(len(points)),key=lambda j:tuple(s*x for s,x in zip(signs[i],points[j])))
        r=[0]*len(points)
        for k,j in enumerate(order): r[j]=k
        rank.append(r)
    count=0
    for x,y in combinations(range(len(points)),2):
        inc={i for i in range(d) if rank[i][x]<rank[i][y]}
        assert 0<len(inc)<d
        for k,S in enumerate(F):
            if S<=inc or not S&inc:
                assert points[x][k]!=points[y][k]
        count+=1
    print(f'd={d}, L=2, {count} pairs: antichain and chain projection PASS')
print(f'Criticality/private-color checks: {checks}; ALL PASS')
