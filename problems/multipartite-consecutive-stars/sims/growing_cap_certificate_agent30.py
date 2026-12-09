#!/usr/bin/env python3
"""Exact scalar certificates for capacitated bounded-cover theorem."""

def max_fail(total, base, step, length):
    if base <= 0:
        return length
    lo, hi = 0, length
    while lo < hi:
        m = (lo + hi + 1) // 2
        if m * base + step * m * (m - 1) // 2 <= total:
            lo = m
        else:
            hi = m - 1
    return lo


def test(k, p, j, Q, L):
    rank = p - j
    M = k*k - 2*k - p - j
    if not (1 <= Q <= min(M, k-j-(k+p+1)//2)):
        return None
    if rank:
        if not 1 <= L < Q:
            return None
        n = Q - 1
        F = (n//L)*n + n%L
        for z in range(2, rank+1):
            F = n + (z*n//L)*(F-L)
        if F >= M:
            return None
    else:
        if L != 0:
            return None
        F = 0
    if j == 0:
        q0 = Q-2*p
        if q0 < 1 or q0*(q0+3)//2 <= k+1:
            return None
    caps = []
    for s in range(max(j,1), p+1):
        h = k+s+1
        t = s-j
        qmax = Q-2*(p-s)
        qmin = L+t if t else 1
        A = qmax-qmin+1
        if A < 1:
            return None
        B = max_fail(h+t*(A-1), qmin+1, 1, A)
        for b in range(1,2*p+2):
            e = t+s-1
            if s >= 2 and (s-1)*qmin >= b*s:
                e = min(e,t+1)
            D = max_fail(h*b*(b+1)//2+b*t*(A-1),
                         b*(h-e)-s*qmax+1,s,A)
            if B+D < A:
                caps.append((s,b,e,B,D,A))
                break
        else:
            return None
    return F, caps


def witness(k,p,j):
    # Reverse Q order often makes the small certificates easier to find.
    for Q in range(min(k*k-2*k-p-j,k-j-(k+p+1)//2),0,-1):
        for L in (range(Q-1,0,-1) if j < p else [0]):
            cert = test(k,p,j,Q,L)
            if cert is not None:
                return Q,L,cert
    raise AssertionError((k,p,j))


def check_tail(p,K):
    R = 3*p+3
    Q = (K-7*p)//2
    L = Q-R
    a = 2
    for z in range(2,p+1):
        a = 1+z*a
    assert K >= 10*p and L > p*(R-1)
    assert 3*K > 4*p*p+73*p-3
    # M-Q-(R-1)*a is increasing in k>=K.
    assert K*K-2*K-2*p > K//2+(R-1)*a
    # The all-full-source case s=0: Q(Q+3)/2>k+1 increases relative to k.
    assert Q*(Q+3)//2 > K+2


if __name__ == '__main__':
    total = 0
    for p,first,K in ((3,39,113),(4,57,172),(5,98,243)):
        check_tail(p,K)
        n = 0
        for k in range(first,K):
            for j in range(p+1):
                Q,L,cert = witness(k,p,j)
                assert test(k,p,j,Q,L) == cert
                n += 1
        total += n
        print(f'p={p}: k={first}..{K-1}, {n} exact scalar cases PASS; analytic tail k>={K} PASS',flush=True)
    print(f'Total {total} exact scalar cases PASS',flush=True)
