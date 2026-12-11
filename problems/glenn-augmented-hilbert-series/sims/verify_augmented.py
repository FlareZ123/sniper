#!/usr/bin/env python3
"""Independent finite cross-checks of the three augmented-series candidates.
No external dependencies. For P1, the oracle computes all allowed-support
factorization lengths by exact dynamic programming, without finite-ray pruning.
The tested rational sum is obtained by CRT residue splitting and subtraction of
competitor intervals, not a scan of values of omega.
"""
from itertools import combinations, product
from math import gcd, lcm
from heapq import heappop, heappush


def apery(A, a):
    ds = [None] * a
    ds[0] = 0
    heap = [(0, 0)]
    while heap:
        d, r = heappop(heap)
        if ds[r] != d:
            continue
        for b in A:
            s, v = (r+b) % a, d+b
            if ds[s] is None or v < ds[s]:
                ds[s] = v
                heappush(heap, (v, s))
    assert all(x is not None for x in ds)
    return ds


def atomize(A):
    B = []
    for a in sorted(set(A)):
        if not B:
            B.append(a)
            continue
        D = [True] + [False] * a
        for b in B:
            for i in range(b, a+1):
                D[i] |= D[i-b]
        if not D[a]:
            B.append(a)
    assert gcd(*B) == 1
    return tuple(B)


def data(A):
    A = atomize(A)
    ap = {a: apery(A, a) for a in A}
    Y = sorted(set(y for aa in ap.values() for y in aa))
    J = {y: tuple(a for a in A if y in ap[a]) for y in Y}
    # Keep one ray for a given (base, threshold, intercept). For each tail
    # weight keep its maximum feasible length; this pruning is not used in oracle.
    rays = set()
    for y, allowed in J.items():
        a, K = allowed[0], allowed[1:]
        d = {0: 0}
        for k in K:
            for w in range(k, (a-1)*max(allowed)+1):
                if w-k in d:
                    d[w] = max(d.get(w, -1), d[w-k]+1)
        for W, L in d.items():
            if L < a:
                rays.add((a, W-y, y-W+a*L))
    return A, ap, J, sorted(rays)


def oracle(J, x):
    best = 0
    for y, allowed in J.items():
        N = x+y
        if N < 0:
            continue
        dp = [0] + [-1]*(N)
        for b in allowed:
            for i in range(b, N+1):
                if dp[i-b] >= 0:
                    dp[i] = max(dp[i], dp[i-b]+1)
        best = max(best, dp[N])
    return best


def ceildiv(x, y):
    assert y > 0
    return -((-x)//y)


def subtract(intervals, lo, hi):
    out = []
    for a,b in intervals:
        if (hi is not None and hi < a) or (b is not None and b < lo):
            out.append((a,b))
            continue
        if a < lo:
            out.append((a,lo-1))
        if hi is not None and (b is None or hi < b):
            out.append((hi+1,b))
    return out


def rational_terms(A, ap, rays, extended):
    """List (start, period, initial value, increment, last index or None).
    Each encodes t^start * sum_{k=0}^h (initial+increment*k)t^(period*k).
    Split once by common modulus, then subtract every outranking interval.
    """
    m = A[0]
    L = lcm(m, *(a for a,T,C in rays))
    terms = []
    for r in range(L):
        d = m-ap[m][-r % m] if extended else ap[m][r % m]
        active = [(i,a,T,C) for i,(a,T,C) in enumerate(rays) if (r-T)%a == 0]
        for i,a,T,C in active:
            intervals = [(ceildiv(max(d,T)-r,L), None)]
            for j,b,U,D in active:
                if j == i:
                    continue
                lo = ceildiv(U-r,L)
                hi = None
                # b*length_i < a*length_j is evaluated with denominators
                # cleared; epsilon=0 for earlier tie winner, 1 otherwise.
                slope = (a-b)*L
                intercept = (a-b)*r+a*D-b*C
                rhs = (0 if j<i else 1)-intercept
                if slope > 0:
                    lo = max(lo, ceildiv(rhs,slope))
                elif slope < 0:
                    hi = (-rhs)//(-slope)
                elif rhs > 0:
                    continue
                if hi is not None and hi < lo:
                    continue
                intervals = subtract(intervals, lo, hi)
                if not intervals:
                    break
            for u,v in intervals:
                n = r+L*u
                assert (n+C)%a == 0
                terms.append((n,L,(n+C)//a,L//a,None if v is None else v-u))
    return terms


def expand(terms, lo, hi):
    result = {x: 0 for x in range(lo, hi+1)}
    winners = {x: 0 for x in range(lo,hi+1)}
    for n,P,c,s,h in terms:
        for k in range(max(0,ceildiv(lo-n,P)), min((hi-n)//P,h if h is not None else (hi-n)//P)+1):
            x = n+P*k
            result[x] += c+s*k
            winners[x] += 1
    assert max(winners.values(),default=0)<=1
    return result


def poly_mod(a,b):
    a = a[:]
    while len(a)>=len(b):
        v = a[-1]
        for j,c in enumerate(b):
            a[len(a)-len(b)+j]-=v*c
        assert a[-1]==0
        a.pop()
    return a


def poly_div(a,b):
    a = a[:]
    q = [0]*(len(a)-len(b)+1)
    for i in range(len(q)-1,-1,-1):
        q[i]=a[i+len(b)-1]
        for j,c in enumerate(b):
            a[i+j]-=q[i]*c
    assert not any(a)
    return q


PHI={}
def cyclo(n):
    if n not in PHI:
        p=[-1]+[0]*(n-1)+[1]
        for d in range(1,n):
            if n%d==0:
                p=poly_div(p,cyclo(d))
        PHI[n]=p
    return PHI[n]


def blocks(m):
    r=[]
    p=2
    while m>1:
        q=1
        while m%p==0:
            q*=p;m//=p
        if q>1:r.append(q)
        p+=1
    return r


def verify_p1():
    count=0
    for size in (1,2,3):
        for A0 in combinations(range(1,9),size):
            if gcd(*A0)!=1:continue
            A,ap,J,rays=data(A0)
            m=A[0]
            lo=-max(max(aa) for aa in ap.values())-3
            hi=60
            O={x: oracle(J,x) for x in range(lo,hi+1)}
            for ext in (False,True):
                R=expand(rational_terms(A,ap,rays,ext),lo,hi)
                for x in range(lo,hi+1):
                    expected=O[x] if ext or x>=ap[m][x%m] else 0
                    assert R[x]==expected,(A,x,ext,R[x],expected)
                    count+=1
            # Eventual constants and compulsory prime-power roots.
            C=[max(c for a,t,c in rays if a==m and t%m==r) for r in range(m)]
            for q in range(2,m+1):
                if m%q==0 and len(blocks(q))==1:
                    assert any(poly_mod(C,cyclo(q)))
    # All block examples, including exact cancellation of mixed-prime factors.
    for m in range(2,61):
        qs=blocks(m)
        A=(m,)+tuple((m//q)*(q+1) for q in qs)
        ap=apery(A,m)
        C=[ap[-r%m] for r in range(m)]
        for q in range(2,m+1):
            if m%q==0:
                assert bool(any(poly_mod(C,cyclo(q))))==(len(blocks(q))==1),(m,q,A,C)
    return count


def alt(L,w):
    return sum((-1)**k*w(A) for k in range(len(L)+1) for A in combinations(L,k))


def verify_p3():
    # Every bipartite incidence relation on 3 x 3 vertices, arbitrary fixed
    # nonlinear signed weights indexed by generator masks.
    count=0
    for mask in range(1<<9):
        def inc(a,v):return bool(mask & (1<<(3*a+v)))
        def common(F):return tuple(a for a in range(3) if all(inc(a,v) for v in F))
        def vertices(A):return tuple(v for v in range(3) if all(inc(a,v) for a in A))
        for aug in (False,True):
            def w(A):return (sum(1<<a for a in A)**2-7*len(A)+3)+(len(A) if aug else 0)
            N=alt(tuple(range(3)),lambda A: w(A) if not A or vertices(A) else 0)
            V=alt(tuple(range(3)),lambda F: w(()) if not F else -alt(common(F),lambda A: w(A) if A else 0))
            assert N==V
            count+=1
    return count


if __name__=='__main__':
    print('P1 exact coefficient comparisons:',verify_p1())
    print('P1 block-family denominator examples: multiplicities 2..60')
    print('P3 weighted/augmented incidence checks:',verify_p3())
