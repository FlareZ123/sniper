"""Exact augmentation-classification and sharp boundary regression for signed slices."""
from itertools import combinations
from math import factorial, comb

def matchings(V):
    if not V:
        yield ()
        return
    a, *tail = V
    tail = tuple(tail)
    yield from matchings(tail)
    for b in tail:
        for rest in matchings(tuple(i for i in tail if i != b)):
            yield ((a,b),) + rest

def subsets(L):
    for bits in range(1 << len(L)):
        yield tuple(L[i] for i in range(len(L)) if bits >> i & 1)

def pair_patterns(lit, i, j):
    return [lit[i][a] & lit[j][b] for a in range(2) for b in range(2)]

def disjoint_unions(supports, i=0, mask=0):
    if i == len(supports):
        yield mask
    else:
        yield from disjoint_unions(supports, i+1, mask)
        if not (mask & supports[i]):
            yield from disjoint_unions(supports, i+1, mask | supports[i])

def check(d,k):
    V=tuple(range(d))
    rows=list(combinations(V,k))
    U=(1<<len(rows))-1
    pos=[sum(1<<j for j,R in enumerate(rows) if i in R) for i in V]
    lit=[(U^p,p) for p in pos]
    expected={0:frozenset(),U:frozenset()}
    for pair in lit:
        for m in pair:
            assert m not in expected
            expected[m]=frozenset()
    for i,j in combinations(V,2):
        for S in subsets(pair_patterns(lit,i,j)):
            m=sum(S) # pair truth patterns are disjoint
            req=frozenset({(i,j)})
            if m in expected:
                assert not expected[m], (d,k,i,j,m)
            else:
                expected[m]=req
    local_count=2+2*d+10*comb(d,2)
    assert len(expected)==local_count
    if min(k,d-k)==3:
        b=int(k==3)
        for M in matchings(V):
            if len(M)>=2:
                m=sum(lit[i][b] & lit[j][b] for i,j in M)
                assert m not in expected, (d,k,M)
                expected[m]=frozenset(M)
    count=0
    realized=set()
    for M in matchings(V):
        used={i for e in M for i in e}
        masks=[m for i in V if i not in used for m in lit[i]]
        masks += [m for i,j in M for m in pair_patterns(lit,i,j)]
        actual=set(disjoint_unions(masks))
        pred={m for m,req in expected.items() if req.issubset(M)}
        assert actual==pred, (d,k,M,actual-pred,pred-actual)
        realized.update(actual)
        count+=1
    assert realized==set(expected)
    target=local_count
    if min(k,d-k)==3:
        target+=sum(factorial(d)//(2**m*factorial(m)*factorial(d-2*m)) for m in range(2,d//2+1))
    assert len(realized)==target
    print(f"d={d} k={k}: {count} matchings, {target} distinct columns, exact per-matching feasible sets agree")

def check_sharp(d,k):
    assert k==2
    rows=list(combinations(range(d),k))
    base=[]
    for a,b in [(0,0),(0,1),(1,0),(1,1)]:
        R={r for r in rows if (0 in r)==bool(a) and (1 in r)==bool(b)}
        C={(0,a),(1,b)}
        if (a,b)==(1,1):
            C|={(i,0) for i in range(2,d)}
        base.append((R,C))
    for i in range(2,d):
        for a in range(2):
            R={r for r in rows if (i in r)==bool(a)}
            if a==0:
                R.remove((0,1))
            base.append((R,{(i,a)}))
    actual=set()
    for R,C in base:
        assert R and C
        new={(r,c) for r in R for c in C}
        assert actual.isdisjoint(new)
        actual|=new
    assert actual=={(r,(i,int(i in r))) for r in rows for i in range(d)}
    assert len(base)==2*d and max(len(C) for R,C in base)==d
    print(f"d={d} k=2: verified {2*d}-rectangle partition with width {d}")

if __name__=="__main__":
    for d,k in [(7,3),(7,4),(8,3),(8,4),(8,5),(9,3),(9,4)]:
        check(d,k)
    for d in range(6,13):
        check_sharp(d,2)
