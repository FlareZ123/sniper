"""Exact circular-residue capacity bound and deletion construction.

No numerical LP is used by the solver. A Bellman-Ford feasible integer
potential gives a 0/1 dual subset. The manuscript proves equality of the
primal capacity maximum and the minimum over these subsets.
"""
from itertools import combinations_with_replacement
from math import gcd


def dual_subset(L, D, s, K, P):
    """Return a subset of P residues meeting every allowed D-arc in <=K,
    or None. Starts are 0,...,min(s,L)-1. All weights are integers."""
    assert 1 <= D <= L and s >= 1 and 0 <= K <= D and 0 <= P <= L
    A = min(s, L)
    edges = []  # u,v,w means potential[v] - potential[u] <= w
    for i in range(L):
        edges.extend([(i, i+1, 1), (i+1, i, 0)])
    for a in range(A):
        b = a+D
        if b <= L:
            edges.append((a, b, K))
        else:
            edges.append((a, b-L, K-P))
    edges.extend([(0, L, P), (L, 0, -P)])
    dist = [0]*(L+1)
    for _ in range(L+1):
        changed = False
        for u,v,w in edges:
            if dist[v] > dist[u]+w:
                dist[v] = dist[u]+w
                changed = True
        if not changed:
            break
    else:
        return None  # negative cycle
    subset = tuple(i for i in range(L) if dist[i+1]-dist[i] == 1)
    assert len(subset) == P
    assert all(0 <= dist[i+1]-dist[i] <= 1 for i in range(L))
    assert all(sum((v-a)%L < D for v in subset) <= K for a in range(A))
    return subset


def capacity(L, D, s, M, R):
    """Exact max clipped load, with a matching integer dual certificate.
    M arbitrary number of windows, R arbitrary integer clipping level."""
    assert M >= 0 and R >= 0
    best = None
    for K in range(D+1):
        lo, hi = 0, L+1  # feasible size 0, impossible size L+1
        while hi-lo > 1:
            mid = (lo+hi)//2
            if dual_subset(L,D,s,K,mid) is not None:
                lo = mid
            else:
                hi = mid
        S = dual_subset(L,D,s,K,lo)
        assert S is not None
        val = M*K + R*(L-lo)
        cand = (val, K, S)
        if best is None or cand < best:
            best = cand
    return best


def lower_bound(m, n):
    """Near-interval residue lower bound (exact relaxation, not w^1)."""
    assert 1 <= m <= n
    q, r = divmod(n,m)
    d = r-q
    if d <= 0:
        return n
    lo, hi = 0, m+1  # full starts at hi, relaxation feasible
    while hi-lo > 1:
        mid = (lo+hi)//2
        F,*_ = capacity(m+1,d+1,mid,m,r)
        if F >= m*d:
            hi = mid
        else:
            lo = mid
    return n+hi


def brute_capacity(L,D,s,M,R):
    ans = 0
    for starts in combinations_with_replacement(range(min(s,L)),M):
        load = [0]*L
        for a in starts:
            for i in range(D):
                load[(a+i)%L] += 1
        ans = max(ans, sum(min(R,x) for x in load))
    return ans


def deletion_matrix(g,q,d):
    """The last row of the Latin-block interval matrix is deleted."""
    assert g>=2 and q>=1 and d>=2
    m = g*d-1
    n = (q*g+1)*d
    return [[d*(i//d+j//d)+(i%d+j%d)%d for j in range(n)]
            for i in range(m)]


def check_matrix(A,t):
    m,n=len(A),len(A[0])
    assert all(len(set(row)) == n and max(row)-min(row) < n+1 for row in A)
    assert all(len(set(col)) == m and max(col)-min(col) < m+1 for col in zip(*A))
    assert set(x for row in A for x in row) == set(range(t))


def main():
    count=0
    for L in range(2,8):
        for D in range(1,L+1):
            for s in range(1,L+1):
                for M in range(1,5):
                    for R in range(1,M+1):
                        assert capacity(L,D,s,M,R)[0] == brute_capacity(L,D,s,M,R)
                        count+=1
    print('Exact primal/dual exhaustive small cases:',count)
    # Strictly wrapped example from the original parameter range.
    L,D,M,R=101,60,100,60
    for s in (74,75):
        F,K,S=capacity(L,D,s,M,R)
        print('wrapped example:',s,F,'dual K',K,'subset',S)
        assert F=={74:5880,75:5900}[s]
    # Exact-family scalar identity and literal matrices at modest sizes.
    count=matrices=0
    for g in range(2,8):
        for q in range(1,6):
            for d in range(g+(g*g-1)*q+1,g+(g*g-1)*q+11):
                m=g*d-1; r=d+q; n=q*m+r
                a,b=divmod(m,d+1)
                assert a==g-1 and b==d-g
                F=b*min(m,r*(a+1))+(d+1-b)*min(m,r*a)
                assert m*d-F==d-g-(g*g-1)*q >0
                assert n==(q*g+1)*d
                if m*n <= 100000:
                    check_matrix(deletion_matrix(g,q,d),n+(g-1)*d)
                    matrices+=1
                count+=1
    print('Exact deletion-family deficit checks:',count,'literal matrices:',matrices)


if __name__=='__main__':
    main()
