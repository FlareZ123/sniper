"""Exact diagnostics for the odd-group counterexample to Hogan-Scott-Tsarev 6.2.
The proof is analytic. No solver or external package is required.
"""
from itertools import combinations
from collections import Counter
from random import Random


def construction(s, t=1):
    assert s >= 3 and s % 2 == 1 and t >= 1 and t % 2 == 1
    k = (s*s+1)//2
    n = 2*k*t
    size = t*(n-1)
    groups = [list(range(i*s*t,(i+1)*s*t)) for i in range(s)]
    aux = list(range(s*s*t,n))
    pairs = list(combinations(range(s),2))
    colours = {}
    for i,j in pairs:
        for u in groups[i]:
            for v in groups[j]:
                colours[u,v] = (i,j)
    if t == 1:
        # Pair the first s-1 diagonal groups; last group is on its own.
        for i in range(s):
            for e in combinations(groups[i],2):
                colours[e] = ('d',i//2)
        v = aux[0]
        # Give all edges to the last group its singleton diagonal colour.
        pool = [(u,v) for u in range(s*(s-1))]
        for u in groups[-1]:
            colours[u,v] = ('d',s//2)
        for p in range(s//2):
            for e in pool[:s]:
                colours[e] = ('d',p)
            del pool[:s]
        for e in pool:
            colours[e] = ('d',s//2)
    else:
        # Fill each cross colour from edges incident to the auxiliary block.
        extra = [(u,v) for u in range(s*s*t) for v in aux]
        extra += list(combinations(aux,2))
        it = iter(extra)
        for p in pairs:
            for _ in range(t*(t-1)):
                colours[next(it)] = p
        pool = list(it)
        for group in groups:
            pool.extend(combinations(group,2))
        assert len(pool) == ((s+1)//2)*size
        for i,e in enumerate(pool):
            colours[e] = ('d',i//size)
    assert len(colours) == n*(n-1)//2
    counts = Counter(colours.values())
    assert len(counts) == k and set(counts.values()) == {size}
    return groups, aux, colours


def discrepancy(M,colours,t):
    cnt=Counter(colours[tuple(sorted(e))] for e in M)
    return sum(abs(cnt[c]-t) for c in set(colours.values()))


def verify_matching(M,groups,aux,colours,t):
    s=len(groups)
    n=s*s*t+t
    assert sorted(u for e in M for u in e)==list(range(n))
    f=discrepancy(M,colours,t)
    assert f%2==0
    if t==1:
        assert f>=2*((s+1)//4)
    else:
        assert 2*f>=s-3*t
    return f


def extremal_witness(groups,aux):
    """Construct an exact optimum for t=1 paired-diagonal colouring."""
    s=len(groups); r=(s-1)//2
    # One minus and one plus in each pair, except both plus in last pair if r odd.
    minus=[2*i for i in range(r-r%2)]
    plus=[i for i in range(s-1) if i not in minus]
    assert len(minus)%2==len(plus)%2==0
    x={p:1 for p in combinations(range(s),2)}
    for a,b in zip(minus[::2],minus[1::2]):x[a,b]=0
    for a,b in zip(plus[::2],plus[1::2]):x[a,b]=2
    pool=[list(g) for g in groups]
    M=[]
    for (a,b),c in x.items():
        for _ in range(c):M.append((pool[a].pop(),pool[b].pop()))
    for i in range(s-1):
        assert len(pool[i])==(2 if i in minus else 0)
        if pool[i]:M.append(tuple(pool[i]))
    assert len(pool[-1])==1
    M.append((pool[-1][0],aux[0]))
    return M


def all_matchings(V):
    if not V:
        yield [];return
    u=V[0]
    for i,v in enumerate(V[1:],1):
        for M in all_matchings(V[1:i]+V[i+1:]):
            yield [(u,v)]+M


def main():
    rng=Random(62026)
    tests=0
    for s in range(3,34,2):
        g,a,c=construction(s)
        M=extremal_witness(g,a)
        assert verify_matching(M,g,a,c,1)==2*((s+1)//4)
        for _ in range(40):
            V=list(range(s*s+1));rng.shuffle(V)
            verify_matching(list(zip(V[::2],V[1::2])),g,a,c,1);tests+=1
    g,a,c=construction(3)
    hist=Counter(verify_matching(M,g,a,c,1) for M in all_matchings(list(range(10))))
    assert sum(hist.values())==945 and min(hist)==2
    for t in (3,5,7):
        for s in (3,5,9,13,17):
            g,a,c=construction(s,t)
            for _ in range(20):
                V=list(range((s*s+1)*t));rng.shuffle(V)
                verify_matching(list(zip(V[::2],V[1::2])),g,a,c,t);tests+=1
    print('PASS 16 exact optimal witnesses, all 945 K10 matchings,',tests,'seeded matching checks; K10 histogram',dict(sorted(hist.items())))

if __name__=='__main__':main()
