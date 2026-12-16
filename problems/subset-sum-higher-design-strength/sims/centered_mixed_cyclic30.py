#!/usr/bin/env python3
"""Exact diagnostics for centered mixed cyclic complement proof (A30).
Only standard-library arithmetic; no float or probabilistic decisions.
"""
from functools import lru_cache

from math import comb, gcd


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


@lru_cache(None)
def divisors(n):
    return tuple(i for i in range(1, n + 1) if n % i == 0)


@lru_cache(None)
def factor(n):
    out = []
    p = 2
    while p*p <= n:
        a = 0
        while n % p == 0:
            a += 1
            n //= p
        if a:
            out.append((p, a))
        p += 1
    if n > 1:
        out.append((n, 1))
    return tuple(out)


@lru_cache(None)
def phi(n):
    v = n
    for p, _ in factor(n):
        v = v//p*(p-1)
    return v


@lru_cache(None)
def mu(n):
    fs = factor(n)
    return 0 if any(a > 1 for _, a in fs) else (-1)**len(fs)


def unit_triangle(q, r):
    return sum(r-i+1 for i in range(1, r+1) if gcd(i, q) == 1)


def raw_pure(D, E, k, e):
    """Sum over exact orders and full-product layers; no grouped coefficients."""
    ans = 0
    for d in divisors(E):
        if d % e:
            continue
        g = d//e
        for h in range(k//d+1):
            cutoff = k-h*d
            rows = sum(cutoff-i+1 for i in range(1, cutoff+1) if gcd(i, d)==g)
            ans += (-1)**h*C(D*E//d, h)*(phi(d)//phi(e))*rows
    return ans


def grouped_pure(D, E, k, e):
    ans = 0
    for d in divisors(E):
        if d % e:
            continue
        M, g = D*E//d, d//e
        for v in range(1, e):
            if gcd(v, e) != 1 or g*v > k:
                continue
            j, r = divmod(k-g*v, d)
            ans += (phi(d)//phi(e))*(-1)**j*((r+1)*C(M-2, j)-d*C(M-3, j-1))
    return ans


def zero_subset_counts(n):
    """Literal subset DP on C_n minus zero, through the reduced range."""
    L = (n-1)//2
    dp = [[0]*n for _ in range(L+1)]
    dp[0][0] = 1
    for x in range(1, n):
        for ell in range(min(L, x), 0, -1):
            src, dst = dp[ell-1], dp[ell]
            for t, v in enumerate(src):
                dst[(t+x)%n] += v
    return [row[0] for row in dp]


def diagonal_check():
    cnt = 0
    for N in range(1, 100, 2):
        ds = divisors(N)
        dp = zero_subset_counts(N)
        for ell, z in enumerate(dp):
            a = sum(phi(g)*(-1)**(ell//g)*C(N//g-1, ell//g) for g in ds)
            assert a == (-1)**ell*N*z
            assert (z == 0) == (ell == 1)
            cnt += 1
    return cnt


def W(D, E, k, d):
    j = k//(D*d)
    return phi(d)*(-1)**j*C(E//d-1, j)


def raw_matrix(D, E, k, e, T):
    """Mixed moment weight computed before Mobius transform."""
    ans = 0
    for g in divisors(E//e):
        d = e*g
        ans += W(D,E,k,d)*sum(mu(f)*T[g*f] for f in divisors(e))
    return ans


def transformed_matrix(D, E, k, e):
    """Coefficient of Z_a, independent direct divisibility expansion."""
    ds=divisors(E)
    row={a: 0 for a in ds}
    for g in divisors(E//e):
        wt=W(D,E,k,e*g)
        for f in divisors(e):
            for a in divisors(g*f):
                row[a] += mu(f)*wt
    return row


def triangular_check():
    nrows=nprofiles=0
    for E in [9,15,21,25,27,33,45,63,75,105,135,165,175,189,225,315,945]:
        fs=factor(E)
        ds=divisors(E)
        for D in [3,5,7,9,11,13,15,17,19,21,25]:
            if gcd(D,E)!=1:
                continue
            for u in range(D, min(D*E//2, 15*D)+1,D):
                k=u-1
                if k < 2 or 2*k > D*E-3:
                    continue
                T={a: sum((j+3)*(a%11+2) for j in range(1,k//a+1) if gcd(j,D)==1) for a in ds}
                Z={a:sum(mu(f)*T[a//f] for f in divisors(a)) for a in ds}
                nprofiles+=1
                for e in ds:
                    if e==1:
                        continue
                    row=transformed_matrix(D,E,k,e)
                    ef=dict(factor(e))
                    S=set(ef)
                    ES=1
                    pivot=1
                    for p,A in fs:
                        if p in S:
                            ES*=p**A
                            pivot*=p**(A-ef[p]+1)
                    sign=(-1)**len(S)
                    diag=sign*sum(W(D,E,k,ES*g) for g in divisors(E//ES))
                    assert row[pivot]==diag
                    assert (diag==0)==(k//(D*ES)==1)
                    for a,v in row.items():
                        if v:
                            af=dict(factor(a))
                            assert S <= set(af)
                            assert all(af[p] <= A-ef[p]+1 for p,A in fs if p in S)
                            if set(af)==S:
                                assert pivot%a==0
                    assert raw_matrix(D,E,k,e,T)==sum(row[a]*Z[a] for a in ds)
                    nrows+=1
    return nprofiles,nrows


def small_margin_check():
    rows=[]
    for L in range(11,34,2):
        gs=divisors(L)[1:]
        g0=gs[0]
        c=L-1-L//g0
        for D in range(3,100//L+1,2):
            m=D*L
            if m>=100 or gcd(D,L)!=1:
                continue
            R=m-m//g0-1
            lhs=4*C(R,c)
            rhs=m*m*(2*D-1)*(2*D-2)*sum(g*g for g in gs)
            assert lhs>rhs
            rows.append((D,L,lhs,rhs))
    assert len(rows)==15
    return rows


def scalar_factorization():
    nchecks=0
    for p in (3,5,7,11,13,17,19,23,29):
        for m in range(3,56,2):
            for s in range(1,(m-1)//2+1):
                for a in range(1,p+1):
                    k=p*s+a-1
                    u=k+1
                    n=p*m
                    h=a*(p-a)
                    R=a*(a-1)*(m-1)*(m-2)-(p-1)*s*(p*(m-2*s)+2*a*(m-2))
                    F=(n*a-p*u)*(p-1)*(n-2*u)-(n-2)*(n-p)*h
                    assert F==p*p*R
                    if p==3:
                        # Exact p=3 scalar after dividing by B.
                        numerator=(m-2)*(a*(a-1)*(m-s-1)+(3-a)*(2-a)*s)-12*s*(m-s-1)
                        assert abs(numerator)>=2*(m-s-1)
                    nchecks+=1
    return nchecks


def exact_character_bridges():
    # Compare grouped pure moment with raw row expansion, including prime powers
    # and composite test orders, for selected sparse/near-middle aligned sizes.
    cnt=0
    for D,E in [(3,35),(5,21),(7,45),(9,35),(11,75),(13,105),(15,77),(7,135)]:
        ds=divisors(E)
        us=sorted(set([D,2*D,3*D]+[D*j for j in range(max(1,E//D-1),E//D+4)]+[D*((E-1)//2-j) for j in range(4)]))
        for u in us:
            k=u-1
            if k<2 or 2*k>D*E-3:
                continue
            for e in ds[1:]:
                assert grouped_pure(D,E,k,e)==raw_pure(D,E,k,e)
                cnt+=1
    return cnt


if __name__=='__main__':
    print('diagonal literal zero-sum subset checks', diagonal_check())
    print('divisor-poset profiles/rows', triangular_check())
    rows=small_margin_check()
    print('finite margin rows', len(rows),[(D,L) for D,L,_,_ in rows])
    print('p=3 small L base margins', C(27,3),375*7,C(29,5),3*49*7*5)
    assert C(27,3)>375*7 and C(29,5)>3*49*7*5
    assert C(53,5)>245*63**2
    assert 100**3>806400
    print('p=5 L=7 large D base margin', C(53,5),245*63**2)
    residual=[(k,raw_pure(3,35,k,5)) for k in range(35,52,3)]
    assert residual==[(35,208932),(38,69468),(41,-409146),(44,119964),(47,523104),(50,-417460)]
    print('literal residual pure moments',residual)
    print('scalar algebra and p=3 gap profiles',scalar_factorization())
    print('raw/grouped character bridges',exact_character_bridges())
    print('PASS')
