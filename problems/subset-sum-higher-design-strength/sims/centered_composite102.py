#!/usr/bin/env python3
"""Exact diagnostics for centered cyclic-direction singleton theorem.
Requires Python 3 and SymPy (cyclotomic polynomial only).
No bounded test is a premise of the analytic theorem.
"""
from math import comb, gcd
from sympy import Poly, cyclotomic_poly, symbols


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def cyclotomic_reducer(d):
    x = symbols('x')
    phi = [int(c) for c in reversed(Poly(cyclotomic_poly(d, x), x).all_coeffs())]
    h = len(phi) - 1
    assert phi[-1] == 1

    def reduce(v):
        a = list(v)
        for j in range(len(a)-1, h-1, -1):
            c = a[j]
            if c:
                for i in range(h):
                    a[j-h+i] -= c * phi[i]
        return tuple(a[:h])
    return reduce


def add(a, b):
    return tuple(x+y for x, y in zip(a, b))


def row(d, i):
    """Cyclotomic coefficient vector for the centered inner geometric row."""
    x = (d-1)//2
    inv = pow(i, -1, d)
    a = [0]*d
    for j in range(d-i):
        a[((j-x)*inv) % d] += 1
    return a


def interval_checks(limit=151):
    cases = 0
    for d in range(3, limit+1, 2):
        reduce = cyclotomic_reducer(d)
        units = [i for i in range(1, d) if gcd(i, d)==1]
        rows = {i: reduce(row(d, i)) for i in units}
        zero = reduce([0]*d)
        for c in units:
            total = zero
            for s in range(d):
                if gcd(s, d)==1:
                    total = add(total, rows[(c*s)%d])
                assert (total == zero) == (s in (0,d-1)), (d,c,s,total)
                cases += 1
    return cases


def scalar(p, m, k):
    l, r = divmod(k, p)
    a = r+1
    c0 = a*(a-1)//2
    c2 = (p-a)*(p-a-1)//2
    c1 = p*(p-1)-c0-c2
    return (-1)**l*(c0*choose(m-3,l)-c1*choose(m-3,l-1)+c2*choose(m-3,l-2))


def raw_scalar(p, m, k):
    return sum((-1)**h*choose(m,h)*sum(k-h*p-i+1 for i in range(1,k-h*p+1) if i%p)
               for h in range(k//p+1))


def scalar_checks():
    cases = 0
    for p in (3,5,7,11,13,17,19,23,29,31):
        for m in range(3,60,2):
            for k in range(2,(p*m-3)//2+1):
                assert scalar(p,m,k)==raw_scalar(p,m,k), (p,m,k)
                cases += 1
    return cases


def dp_case(d, p, rank):
    N = p**rank
    n = d*N
    cap = (n-3)//2
    target = ((d-1)//2)*N
    holes = {0,N}
    # Coordinates are (cyclic D coordinate, base-p digits of H coordinate).
    hd = [tuple((i//p**j)%p for j in range(rank)) for i in range(N)]
    hsub = [[sum((a-b)%p*p**j for j,(a,b) in enumerate(zip(hd[x],hd[y])))
             for x in range(N)] for y in range(N)]
    shifts = [[((x//N-y//N)%d)*N+hsub[y%N][x%N] for x in range(n)] for y in range(n)]
    # B is the literal subset DP on the punctured ground set.
    B = [[0]*n for _ in range(cap+1)]
    B[0][0] = 1
    used = 0
    for y in range(n):
        if y in holes:
            continue
        used += 1
        perm = shifts[y]
        for k in range(min(used,cap),0,-1):
            prev = B[k-1]
            B[k] = [v+prev[z] for v,z in zip(B[k],perm)]
    reduce = cyclotomic_reducer(d)
    profiles = 0
    for k in range(d-1,cap+1,d):
        if k<2:
            continue
        l = k//p
        s = l%d
        J = k//(p*d)
        L = N//p
        pref = (-1)**J*choose(L-1,J)
        sign = (-1)**(k-1)
        # Formal forced incidence (valid at holes as an extension).
        R = []
        for y in range(n):
            z = target
            value = 0
            for i in range(1,k+1):
                z = shifts[y][z]
                value += (-1)**(i-1)*B[k-i][z]
            R.append(value)
        R0 = [R[y*N] for y in range(d)]
        R1 = [R[y*N+1] for y in range(d)]
        assert all(R[y*N+w]==R1[y] for y in range(d) for w in range(1,N))
        # Difference between pure-D and mixed moments divided by N.
        observed = reduce([sign*R1[(-a)%d] for a in range(d)])
        expected = [0]*d
        for j in range(1,s+1):
            if gcd(j,d)==1:
                expected = list(add(expected,row(d,p*j%d)))
        expected = reduce([pref*c for c in expected])
        assert observed==expected, (d,p,rank,k,observed,expected)
        assert sign*sum(a-b for a,b in zip(R0,R1))==scalar(p,n//p,k)
        if s in (0,d-1):
            assert len(set(R0))==len(set(R1))==1
        uniform = len({R[y] for y in range(n) if y not in holes})==1
        assert uniform == (s in (0,d-1) and scalar(p,n//p,k)==0)
        profiles += 1
    return profiles


if __name__ == '__main__':
    print('primitive interval checks:',interval_checks())
    print('scalar convolution checks:',scalar_checks())
    cases = [(9,5,1),(15,7,1),(9,5,2),(21,5,1),(25,3,1),(15,11,1),(27,5,1),(3,5,2)]
    print('literal centered incidence profiles:',sum(dp_case(*v) for v in cases))
    print('PASS')
