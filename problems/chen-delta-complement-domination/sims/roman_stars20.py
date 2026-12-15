#!/usr/bin/env python3
"""Exhaustive labeled graphs / arbitrary set partitions through n=5.
   Exact Roman minimization by subsets of vertices labeled 2.
   The tested star bound is a companion theorem, not a novelty claim.
"""
from itertools import combinations
from functools import lru_cache


def graph_from_bits(n, code):
    a = [0]*n
    for k,(i,j) in enumerate(combinations(range(n),2)):
        if code>>k&1:
            a[i] |= 1<<j
            a[j] |= 1<<i
    return tuple(a)


def parts(n):
    # Restricted growth strings, exactly one representation per partition.
    def go(a, k):
        if len(a)==n:
            yield tuple(sum(1<<j for j,x in enumerate(a) if x==i) for i in range(k))
        else:
            for i in range(k+1):
                yield from go(a+[i], max(k,i+1))
    yield from go([],0)


def vertices(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length()-1
        mask ^= b


@lru_cache(maxsize=131072)
def roman(a, mask):
    best = mask.bit_count()
    s = mask
    while s:
        union = s
        for i in vertices(s):
            union |= a[i]&mask
        best = min(best, 2*s.bit_count() + (mask & ~union).bit_count())
        s = (s-1)&mask
    return best


def complement_partition(a, bs):
    b = list(a)
    for mask in bs:
        for i in vertices(mask):
            b[i] ^= mask ^ (1<<i)
    return tuple(b)


def budget(size):
    return 2 if size==1 else 4 if size==2 else size+3


def star_correction(a, bs, tight):
    # Each candidate (occupied blocks, number of leaf blocks) is a star.
    # The center has one prescribed 2 and its edges hit distinct target blocks.
    opts = {}
    for j,b in enumerate(bs):
        if not (tight>>j&1) or b.bit_count()==1:
            continue
        for v in vertices(b):
            if b.bit_count()==2 and not (a[v]&b):
                continue
            neighbors = sum(1<<k for k,c in enumerate(bs) if k!=j and tight>>k&1 and a[v]&c)
            s=neighbors
            while s:
                occ=s|(1<<j)
                opts[occ]=max(opts.get(occ,0),s.bit_count())
                s=(s-1)&neighbors
    @lru_cache(None)
    def best(mask):
        if not mask:
            return 0
        first=mask&-mask
        return max([best(mask^first)]+[val+best(mask^occ) for occ,val in opts.items() if occ&first and occ&mask==occ])
    return best(tight)


def old_matching(a, bs):
    k=len(bs)
    qs=[0]*k
    for i,b in enumerate(bs):
        for j,c in enumerate(bs):
            if j>i and (b.bit_count()>1 or c.bit_count()>1) and any(a[v]&c for v in vertices(b)):
                qs[i] |= 1<<j
                qs[j] |= 1<<i
    @lru_cache(None)
    def solve(mask):
        if not mask:return 0
        bit=mask&-mask;i=bit.bit_length()-1
        return max([solve(mask^bit)]+[1+solve(mask^bit^(1<<j)) for j in vertices(qs[i]&mask)])
    return solve((1<<k)-1)


def count_coeffs(n):
    a=[0]*(n+1);a[0]=1
    for factors in ([0,1,2], [0,4,5], *([0,j] for j in range(6,n+1,2))):
        a=[sum(a[k-j] for j in factors if k>=j) for k in range(n+1)]
    for k in range(2,n+1):
        a[k]+=a[k-2]
    return a


def test(maxn=5):
    total=improved=0
    for n in range(1,maxn+1):
        allmask=(1<<n)-1
        partitions=list(parts(n))
        ncases=nimp=0
        for c in range(1<<(n*(n-1)//2)):
            a=graph_from_bits(n,c)
            for bs in partitions:
                b=complement_partition(a,bs)
                local=[roman(a,s)+roman(b,s) for s in bs]
                bd=sum(budget(s.bit_count()) for s in bs)
                slack=bd-sum(local)
                tight=sum(1<<i for i,s in enumerate(bs) if local[i]==budget(s.bit_count()))
                new=slack+star_correction(a,bs,tight)+star_correction(b,bs,tight)
                old=old_matching(a,bs)
                exact=roman(a,allmask)+roman(b,allmask)
                assert new>=old, (n,c,bs,new,old)
                assert exact+new<=bd, (n,c,bs,exact,new,bd)
                ncases+=1
                nimp+=new>old
        print(f'n={n}: graph-partition cases={ncases}, strictly stronger={nimp}',flush=True)
        total+=ncases;improved+=nimp
        roman.cache_clear()
    coeffs=count_coeffs(20)
    assert coeffs[3:9]==[1,3,3,6,5,8]
    assert sum(coeffs[3:9])==26
    print('total',total,'strictly stronger',improved)
    print('equality counts n=0..20:',coeffs)

if __name__=='__main__':
    test()
