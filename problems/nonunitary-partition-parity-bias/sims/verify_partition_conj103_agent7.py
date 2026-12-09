#!/usr/bin/env python3
"""Exact integer audit and elementary all-order tail certificate for Conj. 10.3."""


def inv_factor(a, k):
    a = a.copy()
    for n in range(k, len(a)):
        a[n] += a[n-k]
    return a


def diff(a, k):
    return [v-(a[n-k] if n >= k else 0) for n, v in enumerate(a)]


def proof_tail():
    # X-2Y >= coeff H*h-C, where h=D/(1+q), and D counts odd partitions.
    L, K = 5, 59
    factors = [2] + list(range(3, K, 2))
    T = sum(factors)
    M = T+max(factors)-1
    H = [0]*(M+1)
    for l in range(L+1):
        H[l*l] += 1
        H[l*l+1] += 1
    for n, w in [(0, -2), (1, -4), (2, -2), (4, 2)]:
        H[n] += w
    A = [H]
    for k in factors:
        A.append(inv_factor(A[-1], k))
    a = A[-1]
    C = -sum(min(0, v) for v in a[:K])
    assert C == 6299

    # C_L = sum_{l=1}^L sum_{j=0}^{l-1} q^(l*l+j) P_j(q^2).
    c = [0]*(M+1)
    P = [1]+[0]*M
    for j in range(L):
        if j:
            P = inv_factor(P, 2*j)
        for l in range(j+1, L+1):
            s = l*l+j
            for n in range(s, M+1):
                c[n] += P[n-s]

    def charge(n):
        return -sum(min(a[i], 0) for i in range(min(n-K+1, K))
                    if (n-i) % 2 == 1)

    # For all n >= T the polynomial majorant B dominates C+1+c(n).
    # B_i = product of remaining forward coefficient differences on B.
    B = [C+1+15*(n+1)**3 for n in range(M+1)]
    Bs = [None]*(len(factors)+1)
    Bs[-1] = B
    for i in range(len(factors)-1, -1, -1):
        Bs[i] = diff(Bs[i+1], factors[i])
    assert T >= L*L+2 and len(factors) >= 4
    # H vanishes there; polynomial of degree three annihilated by 4 differences.
    assert all(H[n] == Bs[0][n] == 0 for n in range(T, M+1))
    for i, k in enumerate(factors, 1):
        assert all(A[i][n] >= Bs[i][n] for n in range(T, T+k)), (i,k)
    # These windows prove all n>=T by induction, not extrapolation.
    margin = min(a[n]-charge(n)-c[n] for n in range(K, T))
    assert margin > 0
    assert max(n for n,v in enumerate(a[:K]) if v<0) == 56
    print('tail: K=', K, 'T=', T, 'M=', M, 'C=', C,
          'min finite margin=', margin, 'factor windows=', sum(factors))
    return K


def counts(N, nonunitary=False):
    """Independent exact fixed-total-part-count formulas.

    Unit: X = unrestricted lower odds below distinct upper evens;
          Y = distinct lower evens below unrestricted upper odds.
    Nonunit: X = A_m, Y = C_m; N is half-weight.
    """
    X, Y = [0]*(N+1), [0]*(N+1)
    P = [1]+[0]*N
    if nonunitary:
        for t in range(1, N+1):
            P = inv_factor(P, t)
            # r=0 contributes only to C (pure evens).
            for r in range(t//2+1):
                f=(2*r+1)*t-2*r*r
                g=t+2*r*r
                if r and f<=N:
                    for n in range(f,N+1):X[n]+=P[n-f]
                if g<=N:
                    for n in range(g,N+1):Y[n]+=P[n-g]
    else:
        X[0] = Y[0] = 1
        for t in range(1, N+1):
            P = inv_factor(P, 2*t)
            # l even parts, k odd parts, both classes permit empty blocks.
            for l in range(t+1):
                k=t-l
                f=k+l*(l+1)
                g=(2*l+1)*k+l*(l+1)
                if f>N: break  # f=t+l^2
                for n in range(f,N+1):X[n]+=P[n-f]
                if g<=N:
                    for n in range(g,N+1):Y[n]+=P[n-g]
    return X,Y


def distinct_count(N):
    d = [1]+[0]*N
    for k in range(1, N+1, 2):
        d = inv_factor(d,k)
    return d


def ordinary_count(N):
    p = [1]+[0]*N
    for k in range(1, N+1):
        p = inv_factor(p,k)
    return p


def literal(n, m=1):
    if n==0:
        yield ()
    for v in range(m,n+1):
        for rest in literal(n-v,v):
            yield (v,)+rest


def direct_unit(n):
    x=y=0
    for p in literal(n):
        o=[v for v in p if v%2]; e=[v for v in p if v%2==0]
        if len(set(e))<len(e):continue
        x+=not o or not e or max(o)<min(e)
        y+=not o or not e or max(e)<min(o)
    return x,y


def direct_nonunit(n):
    x=y=0
    for p in literal(2*n,2):
        o=[v for v in p if v%2]; e=[v for v in p if v%2==0]
        if len(set(o))<len(o):continue
        x+=bool(o) and (not e or max(o)<min(e))
        y+=not o or not e or max(e)<min(o)
    return x,y


def audit():
    K=proof_tail()
    # Only n=23,25..58 required by new proof.  The larger ranges below
    # independently audit the original author cutoffs, not the new tail.
    X,Y=counts(2089)
    assert all((X[n],Y[n])==direct_unit(n) for n in range(1,26))
    required=[23]+list(range(25,K))
    assert all(X[n]>2*Y[n] for n in required)
    assert all(X[n]>2*Y[n] for n in [23]+list(range(25,2090)))
    print('BW: new residual=',len(required),'author residual=',2066,
          'n=22..25=', [(n,X[n],Y[n]) for n in range(22,26)])

    # Original regular-marker exception threshold, exact arithmetic.
    exceptions=[]
    for r in range(1,5):
        t=2*r
        while (2*r-1)*t-2*r*r-5*r-5<0:
            f=(2*r+1)*t-2*r*r
            exceptions.append((r,t,f))
            t+=1
    assert len(exceptions)==17
    threshold=0
    for e,(_,t,f) in enumerate(exceptions):
        for j in range(5):
            M=50+5*e+j
            cs=[12+(M-f+i-1)//i for i in range(1,t+1)]
            assert all(0<=f+c*i-M-12*i<i for i,c in enumerate(cs,1))
            threshold=max(threshold,f+1+sum(i*(c-1) for i,c in enumerate(cs,1)))
    assert threshold==1534
    A,C=counts(threshold-1,nonunitary=True)
    p=ordinary_count(threshold-1)
    assert all((A[m],C[m])==direct_nonunit(m) for m in range(1,13))
    assert all(p[m]>=5*A[m] for m in range(1,threshold))
    assert [m for m in range(1,threshold) if p[m]==5*A[m]]==[4,7]
    assert all(C[m]>5*A[m] for m in range(1,threshold))
    assert [m for m in range(1,threshold) if C[m]==6*A[m]]==[4]
    print('nonunitary: original finite checks=',threshold-1,'equality m=4',A[4],C[4])
    d=distinct_count(2000)
    # Common denominator d(2000)^90; no float arithmetic.
    a,b=d[1999],d[2000]
    assert sum(a**(l*(l+1))*b**(90-l*(l+1)) for l in range(10))>6*b**90
    print('author log-concavity tail ratio inequality: exact PASS')


if __name__=='__main__':
    audit()
