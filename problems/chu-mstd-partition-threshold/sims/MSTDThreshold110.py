#!/usr/bin/env python3
"""Exact constructive certificate for interval MSTD partitions (Agent 110)."""
import argparse
import math

S = (0, 2, 3, 4, 7, 11, 12, 14)
H = (1, 5, 15, 16, 19)
A = tuple(x + 2 for x in S)

def block(a, d):
    return tuple(a + d*x for x in S)

def packing(n):
    """Disjoint affine copies of S in range(n)."""
    q, r = divmod(n, 21)
    if not q:
        return []
    P = [(21*j+b, 1) for j in range(q) for b in (0, 6)]
    inner = packing(q)
    P.extend((21*a+h, 21*d) for h in H for a,d in inner)
    return P

def sufficient(n, k, t=None):
    N = n - 1
    if N < 0 or k < 3:
        return False
    if t is None:
        t = math.isqrt(N)
    if not 32 <= t or 4*t > N:
        return False
    e, p, q = 0, 1, 1
    while p <= n:
        e += 1
        p *= 21
        q *= 5
    return 8*(k-3+4*t+2*(N//t)+4)+5*(q-1) <= n

def construct(n, k, t=None):
    """Construct an actual k-class partition, if there are enough good blocks.

    This checks the actual good-block count, often succeeding below the
    conservative sufficient inequality of the theorem.
    """
    N = n-1
    if t is None:
        t = math.isqrt(N)
    if not (k >= 3 and t >= 32 and 4*t <= N):
        raise ValueError('need k>=3, t>=32 and 4*t<=n-1')
    B = tuple(N-17+x for x in S)
    E = (set(range(2*t+1)) | set(range(N-2*t, N+1)) |
         set(range(0, n, t)) | set(range(N, -1, -t)))
    assert set(A) | set(B) <= E
    groups = [A, B]
    used = set(A) | set(B)
    for a,d in packing(n):
        if len(groups) == k-1:
            break
        Q = block(a,d)
        if not E.intersection(Q):
            assert not used.intersection(Q)
            groups.append(Q)
            used.update(Q)
    if len(groups) != k-1:
        raise ValueError('insufficient disjoint unprotected affine copies')
    groups.append(tuple(x for x in range(n) if x not in used))
    return groups

def support(C):
    """Exact Python-integer bitsets for literal sums and signed differences."""
    N = max(C)
    mask = sum(1 << x for x in C)
    rev = sum(1 << (N-x) for x in C)
    sums = diffs = 0
    for x in C:
        sums |= mask << x
        diffs |= rev << x
    return sums, diffs

def check_partition(groups, n, k):
    assert len(groups) == k
    assert sorted(x for C in groups for x in C) == list(range(n))
    for C in groups:
        assert C
        s,d = support(C)
        assert s.bit_count() > d.bit_count()
    s,d = support(groups[-1])
    N = n-1
    full = (1 << (2*N+1))-1
    assert s == full ^ (1 << 5)
    assert d == full ^ (1 << 6) ^ (1 << (2*N-6))


def self_test():
    assert sorted(set(range(21))-set(S)-set(x+6 for x in S)) == list(H)
    s,d = support(S)
    assert (s.bit_count(),d.bit_count()) == (26,25)
    for n in list(range(600))+[1024, 2048, 4096, 6560, 9260, 9261, 9262, 100000]:
        P = packing(n)
        L = [x for a,d in P for x in block(a,d)]
        assert len(set(L)) == len(L) and all(0<=x<n for x in L)
        e,p,q=0,1,1
        while p <= n:
            e+=1; p*=21; q*=5
        assert n-len(L) <= 5*(q-1)
    count=0
    for n in [1025, 1100, 1500, 2048, 3000, 4096, 6561, 9260, 9261, 9262, 20000]:
        t=math.isqrt(n-1)
        E=set(range(2*t+1)) | set(range(n-1-2*t,n)) | set(range(0,n,t)) | set(range(n-1,-1,-t))
        available=sum(not E.intersection(block(a,d)) for a,d in packing(n))
        for k in sorted({3, 3+available//2, 3+available}):
            check_partition(construct(n,k,t),n,k)
            count+=1
        k=3
        while sufficient(n,k+1,t):
            k+=1
        if sufficient(n,k,t):
            check_partition(construct(n,k,t),n,k)
            count+=1
    print('PASS: exact packing recurrence checks and',count,'literal MSTD partitions')

if __name__ == '__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--self-test',action='store_true')
    p.add_argument('--n',type=int)
    p.add_argument('--k',type=int)
    p.add_argument('--t',type=int)
    args=p.parse_args()
    if args.self_test:
        self_test()
    elif args.n is not None and args.k is not None:
        out=construct(args.n,args.k,args.t)
        check_partition(out,args.n,args.k)
        print(out)
    else:
        p.error('provide --self-test or --n and --k')
