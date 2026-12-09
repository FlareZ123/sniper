"""Exact diagnostics for A37's zero-singleton interval rounding theorem.
No external dependencies. The analytic manuscript proves all input sizes;
this script tests independent random hereditary demand tables and rational
partition mixtures, with literal restrictions and objective-safe pivots.
"""
from fractions import Fraction as Q
from math import isqrt
from random import Random
from collections import Counter

rng = Random(371206)
stats = Counter()


def intervals(p):
    return zip(p, p[1:])


def load(p, d, r):
    return sum(d[a][b] >= r for a, b in intervals(p))


def profile(blocks, d, R):
    return [sum((w*load(p, d, r) for _, _, S in blocks for p, w in S.items()), Q(0))
            for r in range(R)]


def null_direction(A):
    """One exact nonzero kernel vector, or None for independent columns."""
    nr, nc = len(A), len(A[0])
    A = [[Q(v) for v in row] for row in A]
    pivots = []
    i = 0
    for j in range(nc):
        h = next((h for h in range(i, nr) if A[h][j]), None)
        if h is None:
            continue
        A[i], A[h] = A[h], A[i]
        v = A[i][j]
        A[i] = [x/v for x in A[i]]
        for h in range(nr):
            if h != i and A[h][j]:
                v = A[h][j]
                A[h] = [x-v*y for x, y in zip(A[h], A[i])]
        pivots.append(j)
        i += 1
        if i == nr:
            break
    free = next((j for j in range(nc) if j not in pivots), None)
    if free is None:
        return None
    z = [Q(0)]*nc
    z[free] = Q(1)
    for i, j in enumerate(pivots):
        z[j] = -A[i][free]
    return z


def sparsify(blocks, d, R, m):
    f = profile(blocks, d, R)
    pos = f[1] if R > 1 else Q(0)
    if pos == 0:
        reps = []
    else:
        width = pos/m
        bins = {}
        for r in range(1, R):
            if f[r] > 0:
                x = f[r]/width
                b = (x.numerator+x.denominator-1)//x.denominator
                bins.setdefault(b, r)
        reps = list(bins.values())
    assert len(reps) <= m
    cols = [(i, p, w) for i, (_, _, S) in enumerate(blocks) for p, w in S.items()]
    # Singleton-support groups are already fixed. Retaining them here is
    # harmless; a kernel direction must be zero on each such group.
    while True:
        A = [[int(j == i) for j, p, w in cols] for i in range(len(blocks))]
        A += [[load(p, d, r) for j, p, w in cols] for r in reps]
        z = null_direction(A)
        if z is None:
            break
        assert all(sum(a*b for a, b in zip(row, z)) == 0 for row in A)
        if sum(v*(len(p)-1) for (j,p,w),v in zip(cols,z)) > 0:
            z = [-v for v in z]
        step = min(w/(-v) for (j,p,w),v in zip(cols,z) if v < 0)
        new = [(j,p,w+step*v) for (j,p,w),v in zip(cols,z)]
        assert all(w >= 0 for j,p,w in new)
        assert sum(w*(len(p)-1) for j,p,w in new) <= sum(w*(len(p)-1) for j,p,w in cols)
        cols = [(j,p,w) for j,p,w in new if w]
        stats['pivots'] += 1
    Snew = [{} for _ in blocks]
    for i,p,w in cols:
        Snew[i][p] = w
    out = [(a,b,S) for (a,b,_),S in zip(blocks,Snew)]
    assert all(sum(S.values()) == 1 for a,b,S in out)
    assert sum(len(S)-1 for a,b,S in out) <= len(reps)
    g = profile(out,d,R)
    assert g[0] <= f[0]
    assert all(g[r] == f[r] for r in reps)
    assert all(g[r] <= f[r]+pos/m for r in range(1,R))
    stats['sparsifications'] += 1
    return out


def charges(a,b,S,cuts,d):
    d0 = d1 = Q(0)
    for p,w in S.items():
        for u,v in intervals(p):
            for j in cuts:
                if u < j < v:
                    d0 += w
                    if d[u][j] > 0 and d[j][v] > 0:
                        d1 += w
    return d0,d1


def phase(blocks,d,R,m):
    assert blocks and m >= 1
    F = sum(b-a for a,b,S in blocks)
    f = profile(blocks,d,R)
    M = f[0]
    P = f[1] if R > 1 else Q(0)
    assert P <= M and P <= F-M
    s = P/F
    k = 2*m
    D0 = D1 = Q(0)
    small = Q(0)
    Ps = Q(0)
    chunks = []
    for a,b,S in blocks:
        if b-a <= k:
            small += (b-a)-sum(w*(len(p)-1) for p,w in S.items())
            Ps += sum(w*load(p,d,1) for p,w in S.items())
            chunks.append((a,b,S))
            continue
        choices = []
        for off in range(k):
            cuts = [j for j in range(a+1,b) if (j-a)%k == off]
            d0,d1 = charges(a,b,S,cuts,d)
            choices.append(((1-s)*d0+(s+Q(1,m))*d1,d0,d1,cuts))
        mean = sum(w*(len(p)-1) for p,w in S.items())
        pos = sum(w*load(p,d,1) for p,w in S.items())
        assert sum(x[1] for x in choices) == b-a-mean
        assert sum(x[1]-x[2] for x in choices) >= pos
        _,d0,d1,cuts = min(choices)
        D0 += d0; D1 += d1
        for u,v in intervals([a]+cuts+[b]):
            T = {}
            for p,w in S.items():
                q = (u,)+tuple(x for x in p if u < x < v)+(v,)
                T[q] = T.get(q,Q(0))+w
            chunks.append((u,v,T))
    assert Ps <= small
    assert D0-D1 <= Q(F,m)
    assert all(b-a <= k for a,b,S in chunks)
    h = profile(chunks,d,R)
    assert h[0] == M+D0
    assert all(h[r] <= f[r]+D1 for r in range(1,R))
    out = sparsify(chunks,d,R,m)
    g = profile(out,d,R)
    bound = F*(Q(5,8*m)+Q(1,2*m**3))
    credit = (1-s)*D0+(s+Q(1,m))*D1+P/m
    assert max(g[r]-f[r] for r in range(R)) <= credit <= bound
    frac = [(a,b,S) for a,b,S in out if len(S)>1]
    fixed = [(a,b,S) for a,b,S in out if len(S)==1]
    assert sum(b-a for a,b,S in frac) <= 2*m*m
    stats['phases'] += 1
    return frac,fixed,bound


def terminal(blocks,d,R):
    F = sum(b-a for a,b,S in blocks)
    f = profile(blocks,d,R)
    M = f[0]
    if M <= F-M:
        out = [(a,b,{min(S,key=lambda p:(len(p),p)):Q(1)}) for a,b,S in blocks]
    else:
        out = [(a,b,{tuple(range(a,b+1)):Q(1)}) for a,b,S in blocks]
    g = profile(out,d,R)
    assert max((g[r]-f[r] for r in range(R)),default=0) <= min(M,F-M)
    return out


def solve(blocks,d,R):
    F = sum(b-a for a,b,S in blocks)
    f = profile(blocks,d,R)
    fixed = []
    if F <= 50:
        fixed = terminal(blocks,d,R)
    else:
        m = (isqrt(2*F)+2)//4
        assert m >= 3 and 2*(2*m-1)**2 <= F <= 2*(2*m+1)**2
        blocks,done,_ = phase(blocks,d,R,m)
        fixed += done
        n = m
        while blocks and n >= 5:
            m = (n+1)//2
            blocks,done,_ = phase(blocks,d,R,m)
            fixed += done
            n = m
        fixed += terminal(blocks,d,R)
    g = profile(fixed,d,R)
    E = max(g[r]-f[r] for r in range(R))
    assert E <= 0 or 2*E*E <= 25*F
    assert all(len(S)==1 for a,b,S in fixed)
    stats['instances'] += 1
    return E


def make_instance(N, R, groups, support):
    d = [[0]*(N+1) for _ in range(N+1)]
    for length in range(2,N+1):
        for a in range(N-length+1):
            b = a+length
            # Many zero-demand nonsingletons as well as arbitrary jumps.
            raw = rng.randrange(R) if rng.random()<0.3 else 0
            d[a][b] = max(d[a+1][b],d[a][b-1],raw)
    cuts = sorted(rng.sample(range(1,N), min(groups-1,N-1)))
    blocks = []
    for a,b in intervals([0]+cuts+[N]):
        S = {}
        for _ in range(support):
            p0 = rng.choice([0.05,0.2,0.5,0.8,0.95])
            p = (a,)+tuple(j for j in range(a+1,b) if rng.random()<p0)+(b,)
            S[p] = S.get(p,0)+rng.randrange(1,20)
        den = sum(S.values())
        S = {p:Q(w,den) for p,w in S.items()}
        blocks.append((a,b,S))
    return blocks,d,R


def arithmetic():
    for n in range(5,10001):
        m = (n+1)//2
        e = Q(5*(n-2*m)**2,4*m)+Q(n*n,m**3)
        assert e <= 11*(Q(1,m)-Q(1,n))
        stats['special_arithmetic'] += 1
    for F in range(51,10001):
        m = (isqrt(2*F)+2)//4
        # Cost plus envelope reserve <= 5 sqrt(F/2), exact rational square check.
        cost = F*(Q(5,8*m)+Q(1,2*m**3))+5*m-Q(5,4)-Q(11,m)
        assert cost <= 0 or 2*cost*cost <= 25*F
        stats['initial_arithmetic'] += 1


if __name__ == '__main__':
    arithmetic()
    for i in range(60):
        N = rng.randrange(3,141)
        R = rng.randrange(2,18)
        groups = rng.randrange(1, min(8,N)+1)
        support = rng.randrange(2,7)
        solve(*make_instance(N,R,groups,support))
    # Several larger instances, keeping sparse local supports.
    for N in [200,257,350,500,700,1000]:
        solve(*make_instance(N,8,7,3))
    print('PASS', dict(stats))
