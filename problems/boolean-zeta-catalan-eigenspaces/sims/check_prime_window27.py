#!/usr/bin/env python3
"""Exact checks for odd-prime theta recursion, root-one multiplicities, and Smith profiles.
The literal matrix/upper-Hessenberg recurrence follows Agent 60's boolean_factor_census60.py.
No external dependency; all computations are over integer residue rings or Z[t].
"""
from functools import lru_cache
from math import comb, isqrt
import argparse


def prime(p):
    return p >= 2 and all(p % j for j in range(2, isqrt(p) + 1))


def matrix(m, s, mod):
    d = m // 2 + 1 if s == 1 else (m + 1) // 2
    def H(i, j):
        return (comb(j, i) if i <= j else 0) + (comb(m-j, i-j) if i >= j else 0)
    return [[(H(i, j) + (s*H(i, m-j) if 2*j != m else 0)) % mod
             for j in range(d)] for i in range(d)]


def charpoly(A, p):
    """Similarity to upper Hessenberg, then leading-principal recurrence."""
    A = [r[:] for r in A]
    n = len(A)
    for k in range(n-2):
        j = next((i for i in range(k+1, n) if A[i][k]), None)
        if j is None:
            continue
        l = k+1
        if j != l:
            A[j], A[l] = A[l], A[j]
            for i in range(n):
                A[i][j], A[i][l] = A[i][l], A[i][j]
        v = pow(A[l][k], -1, p)
        for i in range(l+1, n):
            c = A[i][k]*v % p
            if c:
                for j in range(k,n):
                    A[i][j] = (A[i][j] - c*A[l][j]) % p
                for j in range(n):
                    A[j][l] = (A[j][l] + c*A[j][i]) % p
    P = [[1]]
    for j in range(n):
        z = [0] + P[j][:]
        for k, v in enumerate(P[j]):
            z[k] = (z[k] - A[j][j]*v) % p
        c = 1
        for i in range(j-1, -1, -1):
            c = c*A[i+1][i] % p
            if not c:
                break
            u = c*A[i][j] % p
            if u:
                for k, v in enumerate(P[i]):
                    z[k] = (z[k] - u*v) % p
        P.append(z)
    return tuple(P[-1])


@lru_cache(maxsize=None)
def literal(m, s, p):
    if m < 0:
        return (1,)
    return charpoly(matrix(m, s, p), p)


def mul(f, g, p):
    a = [0]*(len(f)+len(g)-1)
    for i, x in enumerate(f):
        if x:
            for j, y in enumerate(g):
                a[i+j] = (a[i+j]+x*y) % p
    return tuple(a)


@lru_cache(maxsize=None)
def recursive(m, s, p):
    if m < p:
        return literal(m, s, p)
    r = 1+(m-1) % (p-1)
    b = p-1-r
    return mul(mul(recursive(m-p-1, -s, p), literal(r, s, p), p),
               literal(b, (-1)**r*s, p), p)


def divlin(f, a, p):
    if len(f) < 2:
        return (), f[0]
    q = [0]*(len(f)-1)
    q[-1] = f[-1]
    for i in range(len(q)-2, -1, -1):
        q[i] = (f[i+1] + a*q[i+1]) % p
    return tuple(q), (f[0]+a*q[0]) % p


def root_mult(f, a, p):
    n = 0
    while len(f) > 1:
        q, r = divlin(f, a, p)
        if r:
            break
        n += 1
        f = q
    return n, f


def vp(a, p):
    if not a:
        raise ValueError('vp(0) is not finite')
    k = 0
    while a % p == 0:
        a //= p
        k += 1
    return k


def root_one_expected(m, s, p):
    q, j = divmod(m+1, p+1)
    j -= 1
    return q + int(j >= 1 and (-1)**q*s == -1)


def trim(f):
    a = list(f)
    while a and not a[-1]:
        a.pop()
    return a


def rem(f, g, p):
    a = list(f)
    inv = pow(g[-1], -1, p)
    while len(a) >= len(g):
        k = len(a)-len(g)
        c = a[-1]*inv % p
        for j, y in enumerate(g):
            a[k+j] = (a[k+j]-c*y) % p
        a = trim(a)
    return a


def squarefree(f, p):
    a = list(f)
    b = trim([i*a[i] % p for i in range(1,len(a))])
    while b:
        a, b = b, rem(a,b,p)
    return len(a) == 1


def smith_mod(A, p, k):
    """Truncated p-adic Smith exponents, k represents all >=k incl. zero."""
    A = [r[:] for r in A]
    mod = p**k
    n = len(A)
    out = []
    level = 0
    while A and level < k:
        size = len(A)
        pivot = next(((i,j) for i in range(size) for j in range(size) if A[i][j] % p), None)
        if pivot is None:
            A = [[x//p for x in r] for r in A]
            mod //= p
            level += 1
            continue
        i, j = pivot
        A[0], A[i] = A[i], A[0]
        for row in A:
            row[0], row[j] = row[j], row[0]
        inv = pow(A[0][0], -1, mod)
        new = []
        for row in A[1:]:
            c = row[0]*inv % mod
            new.append([(x-c*y) % mod for x,y in zip(row[1:], A[0][1:])])
        A = new
        out.append(level)
    return out+[k]*(n-len(out))


def central_polynomial(n):
    if n == 0:
        return [1]
    a = [0,1]
    for j in range(1,n):
        c = n-2*j
        b = [0]*(len(a)+1)
        for i,x in enumerate(a):
            b[i] += c*x
            b[i+1] += x
        a = b
    return a


def translate(a,c):
    return [sum(a[j]*comb(j,i)*c**(j-i) for j in range(i,len(a))) for i in range(len(a))]


def prod_linear(roots):
    a = [1]
    for r in roots:
        b = [0]*(len(a)+1)
        for i,x in enumerate(a):
            b[i] -= r*x
            b[i+1] += x
        a = b
    return a


def poly_add(a,b,scale=1):
    z = [0]*max(len(a),len(b))
    for i,x in enumerate(a): z[i] += x
    for i,x in enumerate(b): z[i] += scale*x
    return trim(z)


def falling_identities(n):
    # F is the consecutive integer-root polynomial centered at 1/2.
    F = prod_linear(range(1-n,n+1))
    if n:
        R = prod_linear(range(1-n,n))
        assert F == poly_add([0]+R,R,-n)
        assert poly_add(translate(F,1),F,-1) == [2*n*x for x in R]
        # 2P=(2t-1)F.  Its translation difference is twice the even
        # monic central factorial S times (2n+1).
        P2 = poly_add([0]+[2*x for x in F],F,-1)
        S = [0]+R
        assert poly_add(translate(P2,1),P2,-1) == [2*(2*n+1)*x for x in S]
        Q2 = [x if i%2 else 0 for i,x in enumerate(P2)]
        Rnext = prod_linear(range(-n,n+1))
        assert trim(Q2) == poly_add([2*x for x in Rnext],R,n*(2*n+1))
    else:
        assert F == [1]


def k_profile(d):
    # Smith exponents of K_d=2I+derivative on degree <d polynomials.
    tails = [d]
    a = 1
    while True:
        t = (d+2**(a-1))//2**a
        tails.append(t)
        if not t: break
        a += 1
    return [i for i in range(len(tails)-1) for _ in range(tails[i]-tails[i+1])]


def check_two_primary(m):
    n = (m-1)//2
    d = n+1
    q = (m+3)//6
    r = d-q
    k = 4+d.bit_length()
    mod = 2**k
    K = [[(2*(i==j)+j*(j==i+1))%mod for j in range(d)] for i in range(d)]
    kp = k_profile(d)
    assert smith_mod(K,2,k) == kp
    assert kp[-1] == d.bit_length()
    bv = sorted(vp(j,2) for j in range(1,n+1))
    assert all(v==0 for v in kp[:q]) and all(v==0 for v in bv[:q])
    expected = {(1,-1):[0]*q+[1]*r,
                (-1,1):[0]*q+[1]*r,
                (1,1):[0]*q+[1+v for v in kp[q:]],
                (-1,-1):[0]*q+[1+v for v in bv[q:]]+[k]}
    for (s,shift),exps in expected.items():
        A = matrix(m,s,mod)
        for i in range(d): A[i][i] = (A[i][i]+shift)%mod
        assert smith_mod(A,2,k) == exps,(m,s,shift,'two-primary')
    return len(expected)


def residue_sieve(max_exponent, max_prime):
    """Uniform odd-degree exclusion via the low-degree modular spectrum union.

    For p=1 mod 4, eta=s*(-1)^((m-1)/2) is preserved in each theta quotient.
    For p=3 mod 4 use the union of both signs.  Thus an absent residue excludes
    that integer in every odd degree of the specified eta, not just small m.
    """
    cand = {(eta,sg):list(range(2,max_exponent+1)) for eta in (1,-1) for sg in (1,-1)}
    used = []
    for p in range(3,max_prime+1,2):
        if not prime(p): continue
        used.append(p)
        for eta in (1,-1):
            S = set()
            for m in range(1,p,2):
                signs = [eta*(-1)**((m-1)//2)] if p%4 == 1 else [1,-1]
                for s in signs:
                    f = literal(m,s,p)
                    for x in range(p):
                        if x in S: continue
                        v = 0
                        for c in f[::-1]: v = (v*x+c)%p
                        if v==0: S.add(x)
            if p==5 and eta==1:
                assert 2 not in S  # negative integer -3 absent in B when m=3 mod 4
            for sg in (1,-1):
                mask = [(sg*pow(2,a,p)-1)%p in S for a in range(p-1)]
                cand[eta,sg] = [a for a in cand[eta,sg] if mask[a%(p-1)]]
        if cand[1,1]==[2] and cand[-1,1]==[3] and not cand[1,-1] and not cand[-1,-1]:
            break
    assert cand == {(1,1):[2],(1,-1):[],(-1,1):[3],(-1,-1):[]}, cand
    print(f'PASS uniform signed-power sieve: a=2..{max_exponent}; {len(used)} odd primes through {used[-1]}; only (eta,sign,a)=(1,1,2),(-1,1,3)')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--max-degree', type=int, default=101)
    parser.add_argument('--max-prime', type=int, default=61)
    parser.add_argument('--max-exponent', type=int, default=1000000)
    parser.add_argument('--sieve-prime', type=int, default=193)
    args = parser.parse_args()
    N, P = args.max_degree, args.max_prime
    primes = [p for p in range(3,P+1) if prime(p)]
    for n in range(1,N+1):
        a = central_polynomial(n)
        assert len(a) == n+1 and a[-1] == 1
        assert all(not x for i,x in enumerate(a) if (i-n)%2)
        assert trim([x-y for x,y in zip(translate(a,1),translate(a,-1))]) == [2*n*x for x in central_polynomial(n-1)]
    for n in range(0,(N+1)//2):
        falling_identities(n)
    twos = sum(check_two_primary(m) for m in range(1,N+1,2))
    rec_count = root_count = smith_count = 0
    for p in primes:
        for m in range(0,N+1):
            for s in (1,-1):
                f = literal(m,s,p)
                assert f == recursive(m,s,p),(m,s,p,'theta recurrence')
                rec_count += 1
                if m%2:
                    assert root_mult(f,1,p)[0] == root_one_expected(m,s,p),(m,s,p,'root one')
                    root_count += 1
                    # Every odd-primary Smith exponent, checked directly over p^k.
                    k = 1
                    while p**k <= m:
                        k += 1
                    mod = p**k
                    A = matrix(m,s,mod)
                    for i in range(len(A)):
                        A[i][i] = (A[i][i]-1) % mod
                    if s == 1:
                        expected = sorted(vp(i,p) for i in range(1,m+1,2))
                    else:
                        expected = sorted(vp(i,p) for i in range(2,m+1,2))+[k]
                    assert smith_mod(A,p,k) == expected,(m,s,p,'Smith')
                    smith_count += 1
    # In the broad prime window, check the exact reduction of the root-one cluster.
    # The manuscript proves valuation 1 using the determinant formulas, so a cluster
    # of multiplicity 2 is Eisenstein after shifting by 1. Squarefreeness of the
    # remaining factor certifies an inertia transposition if the char-zero polynomial
    # is squarefree; the checker records only the mod-p sufficient condition.
    windows = {s:0 for s in (1,-1)}
    witnesses = {s:{} for s in (1,-1)}
    for m in range(5,N+1,2):
        q = (m+3)//6
        for p in range(max(3,m//3+1),m):
            if not prime(p):
                continue
            for s in (1,-1):
                if s == -1 and not 2*p+3 <= m:
                    continue
                f = recursive(m,s,p)
                for _ in range(q):
                    f,r = divlin(f,0,p)
                    assert r == 0
                if s == -1:
                    f,r = divlin(f,1,p)
                    assert r == 0
                mult,g = root_mult(f,1,p)
                assert mult == 2,(m,p,s)
                values = range(1,m+1,2) if s == 1 else range(2,m+1,2)
                assert sum(vp(i,p) for i in values) == 1,(m,p,s)
                windows[s] += 1
                if squarefree(g,p):
                    witnesses[s].setdefault(m,p)
    missing = [m for m in range(5,N+1,2) if m not in witnesses[1]]
    print(f'PASS central factorial identity {N}; modular blocks {rec_count}; root-one multiplicities {root_count}; direct local Smith profiles {smith_count}')
    print(f'PASS falling-factorial bases {(N+1)//2}; direct 2-primary profiles {twos}; K_d profiles {(N+1)//2}')
    print(f'PASS Eisenstein clusters: positive {windows[1]}, negative {windows[-1]}')
    print(f'Inertia-transposition sufficient conditions: positive {len(witnesses[1])} degrees; negative {len(witnesses[-1])} degrees; missing positive degrees {missing}')
    print('positive witnesses:',sorted(witnesses[1].items()))
    print('negative witnesses:',sorted(witnesses[-1].items()))
    if args.max_exponent:
        residue_sieve(args.max_exponent,args.sieve_prime)


if __name__ == '__main__':
    main()
