"""Exact independent enumeration of the daisy-cube counterexample."""
from itertools import combinations
from math import comb
from collections import Counter

def construct(n=298, k=12):
    S = [2*i for i in range(k)]
    simplex = {sum(1 << S[j] for j in range(k) if mask >> j & 1)
               for mask in range(1 << k)}
    return simplex | {1 << i for i in range(n)} | {
        (1 << i) | (1 << j) for i in range(n) for j in range(i+2, n)
    }

def verify(n=298, k=12):
    V = construct(n, k)
    assert 0 in V
    assert all(1 << i in V for i in range(n))
    cross = set()
    count = Counter()
    for mask in V:
        coords = [i for i in range(n) if (mask >> i) & 1]
        for i in coords:
            assert mask ^ (1 << i) in V
        cross.update(combinations(coords, 2))
        for choice in range(1 << len(coords)):
            count[choice.bit_count()] += 1
    assert cross == {(i,j) for i in range(n) for j in range(i+2,n)}
    M = comb(n-1,2)-comb(k,2)
    expected = [comb(k,j)*2**(k-j) + (n-k if j<=1 else 0)
                + (comb(2,j)*M if j<=2 else 0) for j in range(k+1)]
    assert [count[j] for j in range(k+1)] == expected
    assert count[1]>count[2]<count[3]
    print(f'n={n} k={k} vertices={len(V)} crosses={len(cross)}')
    print('coefficients', expected)
    print('nonmedian witness: {24,26}, {24,28}, {26,28}; majority {24,26,28} absent')
    assert all(sum(1<<i for i in p) in V for p in [(24,26),(24,28),(26,28)])
    assert sum(1<<i for i in [24,26,28]) not in V
    return expected

if __name__ == '__main__':
    verify(298,12)
    verify(295,12)
    for k in range(19,100):
        L = k*(k-5)*2**(k-3)+comb(k,2)+1
        U = k*(k-1)*(k-8)*2**(k-3)//6+comb(k,2)-1
        Lnext = (k+1)*(k-4)*2**(k-2)+comb(k+1,2)+1
        assert L>comb(2*k-1,2)
        assert U>=Lnext
    print('interval algebra regression PASS (k=19..99)')
