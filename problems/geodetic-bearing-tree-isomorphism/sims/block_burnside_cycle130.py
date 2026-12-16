"""Exact local root count via cycle-orbit Burnside, with no labeled partition enumeration."""
from itertools import combinations, product
from functools import lru_cache
from collections import Counter
from math import factorial,prod,gcd

@lru_cache(None)
def cycle_types(m, lo=1):
    if m==0:return ((),)
    return tuple((k,)+tail for k in range(lo,m+1) for tail in cycle_types(m-k,k))

@lru_cache(None)
def perm_count(ct):
    return factorial(sum(ct))//prod(l**k*factorial(k) for l,k in Counter(ct).items())

@lru_cache(maxsize=200000)
def fixed(D, cycles):
    """cycles is sorted (degree, length), distinct positions even if equal."""
    if not cycles:return 1
    # Anchor maximal degree; largest degree gives strongest group-size cap.
    a=cycles[-1]; rest=cycles[:-1];ans=0
    for k in range(len(rest)+1):
        for inds in combinations(range(len(rest)),k):
            sel=set(inds); selected=(a,)+tuple(rest[i] for i in inds)
            L=sum(l for d,l in selected); g=gcd(*(l for d,l in selected));cap=D-a[0]
            # Number of phase choices for a block orbit of length q.
            w=sum(q**k for q in range(1,g+1) if g%q==0 and L<=cap*q)
            if w:ans+=w*fixed(D,tuple(x for j,x in enumerate(rest) if j not in sel))
    return ans

@lru_cache(maxsize=200000)
def count(D,ds,ns,As):
    opts=[cycle_types(m) for m in ns];ans=0
    for ct in product(*opts):
        w=prod(perm_count(t)*A**len(t) for t,A in zip(ct,As))
        cycles=tuple(sorted((d,l) for d,t in zip(ds,ct) for l in t))
        ans+=w*fixed(D,cycles)
    den=prod(factorial(m) for m in ns)
    assert ans%den==0
    return ans//den

if __name__=='__main__':
    import random, degree8_block_entropy130 as exact8
    rng=random.Random(130)
    for _ in range(5000):
        n=rng.randrange(1,8); k=rng.randrange(1,n+1)
        ds=tuple(sorted(rng.randrange(8) for _ in range(k)))
        cuts=[0]+sorted(rng.sample(range(1,n),k-1))+[n]
        ns=tuple(cuts[i+1]-cuts[i] for i in range(k))
        As=tuple(rng.randrange(1,21) for _ in range(k))
        a=count(8,ds,ns,As);b=exact8.count(ds,ns,As)
        assert a==b,(ds,ns,As,a,b)
    print('5000 seeded exact cross-checks PASS',fixed.cache_info(),count.cache_info())
