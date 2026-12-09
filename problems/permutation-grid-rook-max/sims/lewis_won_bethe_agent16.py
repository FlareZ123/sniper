#!/usr/bin/env python3
"""Independent exact comparison for Lewis--Won 3.14. Python 3 + NumPy/SciPy.
Floating-point scaling merely proposes a rational transport; no float is trusted
in the final inequalities. Run without -O so all certificate checks execute.
"""
import math
from collections import Counter
from functools import lru_cache
import numpy as np
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_bipartite_matching, connected_components, maximum_flow

BITS = 30
M, S = 1 << BITS, 1 << 128


def ceildiv(a, b):
    return -(-a // b)


@lru_cache(None)
def logbounds(x):
    """Integer outward bounds for M*log2(x) by interval squaring."""
    assert isinstance(x, int) and x > 0
    k = x.bit_length() - 1
    lo = (x*S) >> k
    hi = ceildiv(x*S, 1 << k)
    a = k*M
    for j in range(1, BITS+1):
        lo, hi = lo*lo//S, ceildiv(hi*hi, S)
        bit = M >> j
        if lo >= 2*S:
            a += bit
            lo, hi = lo//2, ceildiv(hi, 2)
        elif hi < 2*S:
            pass
        else:
            return a, a+2*bit
        assert S <= lo <= hi <= 2*S
    return a, a+1


def board(w):
    n = len(w)
    assert sorted(w) == list(range(n))
    inv = [0]*n
    for i, j in enumerate(w):
        inv[j] = i
    hp = [(i, s) for i in range(n) for s in (-1, 1)
          if (s == -1 and w[i] > 0) or (s == 1 and w[i] < n-1)]
    vp = [(j, s) for j in range(n) for s in (-1, 1)
          if (s == -1 and inv[j] > 0) or (s == 1 and inv[j] < n-1)]
    h, v = {p: i for i, p in enumerate(hp)}, {p: j for j, p in enumerate(vp)}
    N = 2*n-2
    assert len(h) == len(v) == N
    rows, cols = [], []
    for i in range(n):
        for j in range(n):
            if j != w[i]:
                rows.append(h[i, 1 if j > w[i] else -1])
                cols.append(v[j, 1 if i > inv[j] else -1])
    A = csr_matrix((np.ones(len(rows)), (rows, cols)), shape=(N,N))
    assert A.nnz == n*(n-1) and np.all(A.data == 1)
    return A


def layered(n):
    S0, best, bm = [1], 0, 0
    for m in range(1, n//2+1):
        S0 = [0]+[(S0[k-1] if k-1 < len(S0) else 0)+
                   (k*S0[k] if k < len(S0) else 0) for k in range(1,m+1)]
        value = sum((S0[k]*math.factorial(k)*k**(n-2*m))**2 for k in range(1,m+1))
        if value > best:
            best, bm = value, m
    return best, bm


def proposal(A, bethe):
    N = A.shape[0]
    match = maximum_bipartite_matching(A, perm_type='column')
    assert min(match) >= 0
    inv = np.argsort(match)
    r, c = A.nonzero()
    D = csr_matrix((np.ones(len(r)), (r, inv[c])), shape=A.shape)
    _, lab = connected_components(D, directed=True, connection='strong')
    keep = lab[r] == lab[inv[c]]
    r, c = r[keep], c[keep]
    def sinkhorn(weights, iterations):
        B = csr_matrix((weights,(r,c)), shape=A.shape)
        BT = B.T.tocsr()
        b = np.ones(N)
        for _ in range(iterations):
            a = 1/(B@b)
            b = 1/(BT@a)
        a = 1/(B@b)
        return a[r]*weights*b[c]
    p = sinkhorn(np.ones(len(r)), 250 if bethe else 500)
    if bethe:
        for _ in range(20):
            p = sinkhorn(1/np.maximum(1-p, 1e-8),250)
    return r,c,p


def certificate(n,k,bethe=True,K=1000000):
    assert math.gcd(n,k) == 1
    A = board([i*k % n for i in range(n)])
    N = A.shape[0]
    r,c,p = proposal(A,bethe)
    # Use the floating transport only to propose floor weights. Complete by
    # unit-capacity integer flow, then verify every edge and both marginals.
    p = p/max(np.bincount(r,p,minlength=N).max(),
              np.bincount(c,p,minlength=N).max(),1)
    z = np.floor(K*p).astype(np.int64)
    dr = K-np.bincount(r,weights=z,minlength=N).astype(np.int64)
    dc = K-np.bincount(c,weights=z,minlength=N).astype(np.int64)
    assert min(dr) >= 0 and min(dc) >= 0 and sum(dr) == sum(dc)
    source,sink = 2*N,2*N+1
    Fg = csr_matrix((np.concatenate([np.ones(len(r),dtype=np.int64),dr,dc]),
                    (np.concatenate([r,np.full(N,source),np.arange(N)+N]),
                     np.concatenate([c+N,np.arange(N),np.full(N,sink)]))),
                    shape=(2*N+2,2*N+2))
    flow = maximum_flow(Fg,source,sink)
    assert flow.flow_value == sum(dr)
    extra = np.asarray(flow.flow[r,c+N]).ravel()
    assert min(extra) >= 0 and max(extra) <= 1
    z += extra
    assert min(z) >= 0 and max(z) <= K
    rs,cs = [0]*N,[0]*N
    assert len(set(zip(r.tolist(),c.tolist()))) == len(r)
    for i,j,t in zip(r,c,z):
        i,j,t = int(i),int(j),int(t)
        assert A[i,j] == 1
        rs[i] += t
        cs[j] += t
    assert rs == cs == [K]*N
    hist = Counter(int(t) for t in z if t)
    assert sum(t*count for t,count in hist.items()) == K*N
    L,m = layered(n)
    lK,uK = logbounds(K)
    upperL = logbounds(L)[1]
    # Every quantity below is integer. V,B bound M*K*log2(per(A)/L).
    E = sum(count*t*(lK-logbounds(t)[1]) for t,count in hist.items() if t<K)
    V = E+K*(sum(logbounds(i)[0] for i in range(1,N+1))-
             N*logbounds(N)[1]-upperL)
    B = E+sum(count*(K-t)*(logbounds(K-t)[0]-uK)
              for t,count in hist.items() if t<K)-K*upperL
    print('n,k,m,flow,hist:',n,k,m,flow.flow_value,len(hist),
          'vdW,Bethe scaled bounds:',V,B,flush=True)
    return V,B


if __name__ == '__main__':
    # Validate log intervals against independent exact powers on a bounded grid.
    for x in range(1,100):
        l,u = logbounds(x)
        m = 1 << 12
        exact_floor = pow(x,m).bit_length()-1
        assert l*m <= (exact_floor+1)*M and u*m >= exact_floor*M
    v,b = certificate(268,111)
    assert b > 0
    v,b = certificate(334,145,False)
    assert v > 0
    v,b = certificate(601,137,False)
    assert v > 0
    print('PASS: all comparisons are exact integer inequalities')
