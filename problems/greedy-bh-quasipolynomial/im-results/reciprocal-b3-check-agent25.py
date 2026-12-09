"""Exact B_3 reciprocal-sum counterexample; Python 3 standard library only."""
from fractions import Fraction as F
from itertools import combinations_with_replacement as cwr
G = (0,1,4,13,32,71,124,218,375,572,744,1208,1556,2441,3097,4047,5297,6703,7838,10986,12331,15464,19143,24545,28973,34405,37768,45863,50876,61371,68302,77917,88544,101916,122031)
A = (0,1,4,15,24,60,126,211,364,604,861,1126,1635)
def next_b3(a):
    m = a[-1]
    sums = [tuple(sum(t) for t in cwr(a,r)) for r in range(4)]
    assert len(set(sums[3])) == len(sums[3])
    forbidden = bytearray(2*m+1)
    for r in (1,2,3):
        for u in sums[3]:
            for v in sums[3-r]:
                d = u-v
                if d > r*m and d % r == 0:
                    forbidden[d//r-m-1] = 1
    return next(x for x in range(m+1,3*m+2) if not forbidden[x-m-1])
for i in range(2,len(G)):
    assert next_b3(G[:i]) == G[i], i
sa = [sum(t) for t in cwr(A,3)]
assert len(set(sa)) == len(sa)
K,N = len(G),90
U = sum(F(1,x+1) for x in G) + F(N-K,G[-1]+1) + F(3,(N-1)**2)
L = sum(F(1,x+1) for x in A)
assert U < F(183822,100000) < F(183853,100000) < L
print('Verified greedy prefix',len(G),'and alternative prefix',len(A))
print('Strict rational separation: greedy < 1.83822 < 1.83853 < alternative.')
print('Exact gap lower bound exceeds',F(31,100000))
