"""Literal independent tests of affine subfamily partition/certificate bounds.
Uses the exact character-vector block enumerator from check_affine_pairs20.py.
Checks every nonempty subfamily at k<=2 and seeded larger subfamilies.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations_with_replacement
from math import comb
from random import Random
from check_affine_pairs20 import block, predicted


def affspan(S):
    p = min(S)
    W = {0}
    for x in S:
        v = x ^ p
        if v not in W:
            W |= {w ^ v for w in W}
    return frozenset(p ^ w for w in W)


def verify(A):
    M = len(A)
    pairs = defaultdict(list)
    for i, j in combinations_with_replacement(range(M), 2):
        pairs[tuple(x+y for x, y in zip(A[i][2], A[j][2]))].append((i,j))
    ds = {i for i in range(M) if len(pairs[tuple(2*x for x in A[i][2])]) == 1}
    D = len(ds)
    E = sum(len(v) == 1 and v[0][0] != v[0][1] for v in pairs.values())
    assert D >= 1
    U = D + E
    assert E >= comb(M,2)-3*M*D**3 and M <= 13*U**3
    full_bad = [sum(i != j and not predicted(A[i],A[j]) for j in range(M)) for i in range(M)]
    assert max(full_bad) <= 6*D**3

    @lru_cache(None)
    def partition(i):
        if i in ds:
            return (i,)
        q,r = next((q,r) for q,r in pairs[tuple(2*x for x in A[i][2])] if q != r)
        S,Q,R = A[i][1],A[q][1],A[r][1]
        assert Q|R == S and not Q&R and len(Q)==len(R)==len(S)//2
        result = partition(q)+partition(r)
        assert len(set(result)) == len(result) and all(j in ds for j in result)
        assert frozenset().union(*(A[j][1] for j in result)) == S
        assert sum(len(A[j][1]) for j in result) == len(S)
        return result

    hist=Counter()
    certs=0
    for i, (_,S,_) in enumerate(A):
        ps=partition(i)
        j=max(ps,key=lambda l:(len(A[l][1]),-l))
        T=A[j][1]
        h=(len(S)//len(T)).bit_length()-1
        assert len(T)*(1<<h)==len(S) and (1<<h)<=len(ps)<=D
        hist[h]+=1
        q=1<<max(h-1,0)

        @lru_cache(None)
        def routes(C,left):
            if left==0:
                assert C==S
                return 1
            choices=ps if C==S else [l for l in ps if not A[l][1]<=C]
            assert len(choices)>=q
            result=0
            for l in choices:
                J=affspan(C|A[l][1])
                assert C<=J<=S
                assert C==S or len(J)>len(C)
                result+=routes(J,left-1)
            return result
        nr=routes(T,h)
        assert nr>=q**h
        certs+=nr
    for h,mh in hist.items():
        assert mh*2**(h*(h-1)) <= D**(h+1), (M,D,h,mh)
    return M,D,E,certs


def main():
    rng=Random(2026121520)
    cases=points=certs=0
    for k in (1,2,3,4):
        B=block(k)
        if k<=2:
            fams=([B[i] for i in range(len(B)) if mask>>i&1] for mask in range(1,1<<len(B)))
        else:
            # Include full block, random masks, and random unions of lower-dimensional pieces.
            samples=[B]
            for _ in range(96 if k==3 else 32):
                p=rng.choice((0.08,0.2,0.4,0.6,0.9))
                A=[s for s in B if rng.random()<p]
                if A:
                    samples.append(A)
            fams=iter(samples)
        n=0
        for A in fams:
            m,d,e,c=verify(A)
            cases+=1;points+=m;certs+=c;n+=1
        print(f'k={k}: {n} subfamilies passed')
    print(f'PASS {cases} subfamilies, {points} partitioned points, {certs} counted generating routes')

if __name__=='__main__':
    main()
