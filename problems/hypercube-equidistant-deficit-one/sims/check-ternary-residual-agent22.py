#!/usr/bin/env python3
"""Exact small instances of the ternary zero-core residual certificate.
Only standard library. The asymptotic construction and bounds are analytic.
"""
from itertools import product, combinations
from random import Random
from math import comb


def rank3_basis(rows):
    piv = {}
    for row in rows:
        v = [x % 3 for x in row]
        for i, a in enumerate(v):
            if not a:
                continue
            if i in piv:
                v = [(x-a*y) % 3 for x, y in zip(v, piv[i])]
            else:
                piv[i] = [(a*x) % 3 for x in v]
                break
    return list(piv.values())


def rank2(rows):
    piv = {}
    for v in rows:
        while v:
            j = v.bit_length()-1
            if j in piv:
                v ^= piv[j]
            else:
                piv[j] = v
                break
    return len(piv)


def code_weights(basis, n):
    counts = [0]*(n+1)
    for a in product(range(3), repeat=len(basis)):
        w = sum(sum(c*v[j] for c, v in zip(a,basis)) % 3 != 0
                for j in range(n))
        counts[w] += 1
    return counts


def exact_zero_core(rows, n):
    # rows are even binary masks, last coordinate the reserve.
    a = [[1-2*((r>>j)&1) for j in range(n-1)] for r in rows]
    basis = rank3_basis(a)
    weights = code_weights(basis, n-1)
    numerator = sum(c*(-1 if w&1 else 1)*(1<<(n-1-w))
                    for w,c in enumerate(weights))
    denominator = 3**len(basis)
    assert numerator % denominator == 0
    z = numerator//denominator
    exact = 0
    even = 0
    residual = 0
    for x in range(1<<(n-1)):
        core = [n-1-2*(x ^ (r & ((1<<(n-1))-1))).bit_count() for r in rows]
        if all(v % 3 == 0 for v in core):
            exact += 1
            if x.bit_count()%2==0:
                even += 1
                assert all((v+1-2*(r>>(n-1)))%3 for v,r in zip(core,rows))
        if x.bit_count()%2==0 and all(v+1-2*(r>>(n-1)) for v,r in zip(core,rows)):
            residual += 1
    assert z == exact and z == 2*even and residual >= even
    # Drop only the negative character terms, not all nontrivial terms.
    lower_num = (1<<(n-1))-sum(c*(1<<(n-1-w)) for w,c in enumerate(weights) if w&1)
    assert z*denominator >= lower_num
    return z, residual


def directions(d):
    return [v for v in product(range(3), repeat=d)
            if any(v) and next(x for x in v if x) == 1]


def dot3(a,b):
    return sum(x*y for x,y in zip(a,b))%3


def construction(d, seed):
    assert d % 2 == 1 and d >= 3
    X = list(product(range(3), repeat=d))
    M = len(X); n=M+1; b=n//2-1; p=d.bit_length()-1
    dirs = directions(d)
    reserved = [tuple(int(i==j) for i in range(d)) for j in range(p)]
    avail = [v for v in dirs if v not in reserved]
    Random(seed).shuffle(avail)
    full=1<<(2*p); T,e=divmod(b-full,3); T1=T//2; T0=T-T1
    assert T>=0 and len(avail)>=T1+2*T0+e
    def h(l,c):
        return (1<<M) | sum(1<<j for j,x in enumerate(X) if dot3(l,x)==c)
    Wbasis=[h(l,c) for l in reserved for c in (0,1)]
    W=[0]
    for v in Wbasis: W += [x^v for x in W]
    triplesA=[tuple(h(l,c) for c in range(3)) for l in avail[:T1]]
    triplesB=[]
    j=T1
    for _ in range(T0):
        x,y=h(avail[j],0),h(avail[j+1],0); j+=2
        triplesB.append((x,y,x^y))
    rows=W+[x for tri in triplesA+triplesB for x in tri]+[h(l,0) for l in avail[j:j+e]]
    all1=(1<<n)-1
    folded=[min(x,x^all1) for x in rows]
    assert len(rows)==len(set(folded))==b
    assert all(x.bit_count()%2==0 for x in rows)
    assert rank2(folded)==2*p+2*T+e
    Q=lambda x: (x.bit_count()//2)%2
    for tri in triplesA:
        assert tri[0]^tri[1]^tri[2]==all1 and sum(map(Q,tri))%2==1
    for tri in triplesB:
        assert tri[0]^tri[1]^tri[2]==0 and sum(map(Q,tri))%2==0
    for i,x in enumerate(Wbasis):
        for j,y in enumerate(Wbasis):
            assert (x&y).bit_count()%2 == int(i//2==j//2 and i!=j)
    cols=[sum(((r>>j)&1)<<i for i,r in enumerate(rows)) for j in range(n)]
    assert cols[0]&1 == 0 and all(c&1==0 for c in cols)
    distinct=len(set(cols))==n
    diffs={x^y for x,y in combinations(cols,2)}
    sidon=distinct and len(diffs)==comb(n,2)
    # Exact ternary rank on the point coordinates; no weight scan at large rank.
    d3=len(rank3_basis([[1-2*((r>>j)&1) for j in range(M)] for r in rows]))
    D=max(4,4*p)
    assert d3<=comb(d+D,D)
    return dict(d=d,n=n,b=b,p=p,T1=T1,T0=T0,e=e,binary_rank=2*p+2*T+e,
                ternary_rank=d3,distinct_columns=distinct,unique_pair_differences=sidon,
                mismatch_lower=min(T1,T0))


def main():
    rng=Random(20261202)
    cases=0; zero=0
    for n in (4,8,12):
        even=[v for v in range(1<<(n-1)) if v.bit_count()%2==0]
        # Include both reserve orientations and intentionally rank-deficient cases.
        for _ in range(16):
            rows=rng.sample(even,n//2-1)
            rows=[r^((1<<n)-1) if rng.randrange(2) else r for r in rows]
            z,_=exact_zero_core(rows,n); cases+=1; zero+=z==0
    print(dict(exact_families=cases,zero_core_empty=zero))
    for d in (3,5):
        info=construction(d,20261202)
        print(info)
    # Exact example with no all-row mod-3 witness: all even patterns on 5
    # exceptional coordinates plus a common all-plus core. Both parity
    # classes on the 5-block have >=3 weights spaced by two.
    patterns=[x for x in range(32) if x.bit_count()%2==0]
    for x in range(32):
        vals={(5-2*(x^r).bit_count())%3 for r in patterns}
        assert vals=={0,1,2}
    print(dict(mod3_obstruction_patterns=len(patterns),all_local_assignments=32))


if __name__=='__main__':
    main()
