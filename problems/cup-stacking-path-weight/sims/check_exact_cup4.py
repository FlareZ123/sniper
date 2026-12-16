#!/usr/bin/env python3
"""Integer-only replay of the finite exclusions in the all-path theorem."""
from bisect import bisect_left

S = [1, 3, 8, 20, 49, 119]

def W(x):
    d = abs(x)
    assert d <= S[-1]
    return 0 if d == 0 else 2 + bisect_left(S, d)

def unrestricted(K):
    # States (sorted support, total move weight); no ambient window.
    F = [{((), 0)}]
    G = [set()]
    for k in range(1, K+1):
        g = set()
        for A, c in F[k-1]:
            for r in (-k, k):
                B = tuple(sorted((r,) + tuple(r+x for x in A)))
                if 0 not in B:
                    assert len(B) == k and len(set(B)) == k
                    g.add((B, c+k))
        G.append(g)
        f = set(g)
        for j in range(1, k//2+1):
            for A, c in F[j]:
                for B, e in F[k-j]:
                    if set(A).isdisjoint(B):
                        f.add((tuple(sorted(A+B)), c+e))
        F.append(f)
    return G, F

def positions(mask):
    while mask:
        x = mask & -mask
        yield x.bit_length()-1
        mask ^= x

def tight_forests(M):
    F = [{0}]
    for k in range(1, M+1):
        g = set()
        for j in range(k):
            for left in F[j]:
                if left.bit_length() > k:
                    continue
                a = sum(1 << (k-x) for x in positions(left)) | (1 << k)
                for right in F[k-1-j]:
                    B = a | (right << k)
                    if B.bit_length() > M+1:
                        continue
                    if sum(W(x)-W(x-k) for x in positions(B)) == 2*k:
                        g.add(B)
        f = set(g)
        for j in range(1, k//2+1):
            for a in F[j]:
                for b in F[k-j]:
                    if not a & b:
                        f.add(a | b)
        F.append(f)
    return F

def main():
    G,F = unrestricted(7)
    assert [len(x) for x in F] == [1,2,5,14,44,136,450,1530]
    # Checking both signs gives a symmetric overinclusive test, independent
    # of which root among +/-k was used to generate a support.
    min_def = []
    for k in range(3,8):
        d = [2*c-sum(map(W,A)) for A,c in G[k] if min(A)<0<max(A)]
        min_def.append(min(d, default=None))
        assert all(x>4 for x in d)
    print('PASS universal mixed-group census',len(G[7]),'size-seven states; min defects',min_def)
    Z = tight_forests(14)
    assert [len(z) for z in Z] == [1,1,1,2,2,2,3,4,4,3,2,2,1,0,0]
    assert (1<<15)-2 not in Z[14]
    print('PASS zero-defect prefix 14; counts',list(map(len,Z)))
    F = [0]
    for m in range(1,21):
        F.append(min(m-j+F[m-2*j-1]+2*F[j] for j in range((m-1)//2+1)))
    assert F == [0,1,3,4,6,9,11,12,14,17,19,22,24,27,31,32,34,37,39,42,44]
    assert [2*F[m]-sum(W(x) for x in range(1,m+1)) for m in range(21)] == [0,0,1,0,0,2,2,0,0,1,0,1,0,1,4,1,0,1,0,1,0]
    print('PASS interval recurrence and low-level defects')

if __name__ == '__main__':
    main()
