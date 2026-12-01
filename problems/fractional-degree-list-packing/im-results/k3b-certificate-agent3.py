"""Finite certificate for K_{3,b}, 3 <= b <= 6.
Only deterministic integer set-cover recursion establishes the result.
Seeded sampling selects a small set of row arrangements, not a statistical test.
Python 3.10+ standard library; run python k3b-certificate-agent3.py.
"""
from itertools import combinations, permutations
from random import Random
from functools import lru_cache

def profiles(b):
    for t in range(b+1):
        for x in range(b-t+1):
            for y in range(x,b-t+1):
                for z in range(y,b-t+1):
                    if y+z+t<=b:
                        yield (b-t-x-y,b-t-x-z,b-t-y-z,x,y,z,t)

def rows(prof):
    r=[[],[],[]]
    n=0
    for typ,count in zip((1,2,4,3,5,6,7),prof):
        for _ in range(count):
            for i in range(3):
                if typ>>i&1:
                    r[i].append(n)
            n+=1
    return r,n

def make(b,prof):
    r,n=rows(prof)
    trip=list(combinations(range(n),3))
    index={t:i for i,t in enumerate(trip)}
    singles=[[] for _ in range(n)]
    pairs={p:[] for p in combinations(range(n),2)}
    for i,t in enumerate(trip):
        for c in t:
            singles[c].append(i)
        for p in combinations(t,2):
            pairs[p].append(i)
    def bad(p,q):
        m=[0]*n
        for row in (r[0],p,q):
            for j,c in enumerate(row):
                m[c]|=1<<j
        v=set()
        for c,a in enumerate(m):
            if a.bit_count()>2*b//3:
                v.update(singles[c])
        for (c,d),ids in pairs.items():
            if (m[c]&m[d]).bit_count()>b//3:
                v.update(ids)
        for col in zip(r[0],p,q):
            if len(set(col))==3:
                v.add(index[tuple(sorted(col))])
        return tuple(sorted(v))
    return r,trip,bad

def hit(b,sets,n):
    if not sets:
        return ()
    if not sets[0]:
        return None
    cols=[0]*n
    for i,s in enumerate(sets):
        for t in s:
            cols[t]|=1<<i
    @lru_cache(None)
    def solve(left,k):
        if not left:
            return ()
        if not k:
            return None
        j=(left&-left).bit_length()-1
        cov=[(cols[t]&left,t) for t in sets[j]]
        cov.sort(key=lambda x:x[0].bit_count(),reverse=True)
        if k==1:
            for c,t in cov:
                if c==left:
                    return (t,)
            return None
        if max((c&left).bit_count() for c in cols)*k<left.bit_count():
            return None
        for c,t in cov:
            s=solve(left^c,k-1)
            if s is not None:
                return (t,)+s
        return None
    return solve((1<<len(sets))-1,b)

def check(b,prof):
    r,trip,bad=make(b,prof)
    rng=Random(3112026)
    ps,qs=[list(permutations(a)) for a in r[1:]]
    cert=set()
    for _ in range(1000):
        cert.add(bad(rng.choice(ps),rng.choice(qs)))
    sets=sorted(cert,key=lambda s:(len(s),s))
    assert hit(b,sets,len(trip)) is None,(b,prof)
    return len(sets)

if __name__=='__main__':
    expected={3:16,4:30,5:50,6:80}
    for b in expected:
        pp=list(profiles(b))
        assert len(pp)==expected[b]
        counts=[check(b,p) for p in pp]
        print(b,len(pp),'profiles certified;',sum(counts),'distinct bad-set instances')
