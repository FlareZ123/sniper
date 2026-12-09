"""Exact diagnostics for large-parameter vincular Hankel positivity.
No finite computation is used in the proof."""
from math import comb
from collections import Counter
from itertools import permutations

def rank_polynomials(nmax, family):
    v = [Counter({0: 1})]
    yield Counter({0: 1})
    yield Counter({0: 1})
    for n in range(2, nmax+1):
        w = [Counter() for _ in range(n)]
        for k in range(n):
            for j, p in enumerate(v):
                shift = (j if j < k else 0) if family == 1 else (k if j >= k else 0)
                for h, val in p.items(): w[k][h+shift] += val
        v = w
        yield sum(v, Counter())

def max2(n):
    if n == 0: return 0, 1
    k = 1
    while k*(k+1)//2 < n: k += 1
    r = n-k*(k-1)//2
    cost = sum(s*(s+1) for s in range(k-1))+(k-1)*r
    return comb(n,2)-cost, comb(k,r)

def stats(perm):
    a = b = 0
    for j in range(len(perm)-1):
        m = min(perm[j],perm[j+1])
        w = sum(t < m for t in perm[:j])
        if perm[j] < perm[j+1]: a += w
        else: b += w
    return a,b

if __name__ == '__main__':
    P = [list(rank_polynomials(32,c)) for c in (1,2)]
    for n in range(1,33):
        p1,p2 = P[0][n],P[1][n]
        if n >= 3:
            M = comb(n-1,2)
            assert max(p1)==M and p1[M]==1
            for exp,coef in p1.items():
                d=M-exp
                if d: assert coef <= comb(4*d+3,2*d+1)
        M,L=max2(n)
        assert max(p2)==M and p2[M]==L,(n,M,L,max(p2),p2[max(p2)])
    print('Exact rank-polynomial degrees, leading counts and deficit bounds through n=32 passed.')
    for n in range(1,9):
        pp=[Counter(),Counter()]
        for perm in permutations(range(n)):
            for c,h in enumerate(stats(perm)): pp[c][h]+=1
        assert all(pp[c]==P[c][n] for c in range(2))
    print('Independent exhaustive permutation distributions through n=8 passed.')
    x=95
    v=[1]; a=[1,1]
    for n in range(2,101):
        v=[sum(x**j*v[j] for j in range(k))+sum(v[k:]) for k in range(n)]
        a.append(sum(v))
    assert a[0]*a[2]==2*a[1]**2
    assert all(a[n-1]*a[n+1]>=25*a[n]**2 for n in range(2,100))
    print('Exact numerical cross-ratios at x=95 through center index n=99 passed.')
