#!/usr/bin/env python3
"""Exact coefficient certificate for the all-length 4 vs >=6 theorem.

A successful source block of 7 arrivals has at most j preferences in its
j highest sites, for j=1,...,5. Count this relaxation by a suffix automaton.
Only integer arithmetic; no parking-state approximation or fitted signs.
"""
from collections import defaultdict
from math import comb


def transitions(s, h):
    start = (0,) * s
    adj, todo = {}, [start]
    seen = {start}
    while todo:
        q = todo.pop()
        counts = [sum(1 <= x <= j for x in q) for j in range(1, h+1)]
        row = []
        for p in range(h+1):
            if p and any(counts[j-1] >= j for j in range(p, h+1)):
                continue
            v = q[1:] + (p,)
            row.append((v, int(p == 0)))
            if v not in seen:
                seen.add(v)
                todo.append(v)
        adj[q] = row
    return start, adj


def count_polynomials(s, h, K):
    """Coefficient of X^d counts category words with exactly d low letters."""
    start, adj = transitions(s, h)
    ids = {q:i for i,q in enumerate(adj)}
    tr = [[(ids[v], low) for v,low in adj[q]] for q in adj]
    d = {ids[start]: [1]}
    result = [[1]]
    for m in range(1, K+1):
        e = {}
        for q,p in d.items():
            for v,low in tr[q]:
                b = e.get(v)
                if b is None:
                    b = e[v] = [0] * (m+1)
                for j,a in enumerate(p):
                    if a:
                        b[j+low] += a
        d = e
        total = [0] * (m+1)
        for p in d.values():
            for j,a in enumerate(p):
                total[j] += a
        result.append(total)
    return result, len(adj)


def mul(a,b):
    c = [0] * (len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j] += x*y
    return c


def power(a,k):
    r = [1]
    for _ in range(k):
        r = mul(r,a)
    return r


def shift(p,n):
    """Ordinary coefficients of p(n+z)."""
    return [sum(p[j]*comb(j,i)*n**(j-i) for j in range(i,len(p)))
            for i in range(len(p))]


def subtract(a,b):
    return [(a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0)
            for i in range(max(len(a),len(b)))]


def eval_poly(p,x):
    a = 0
    for c in reversed(p):
        a = a*x+c
    return a


def main():
    t,s,h,K,N = 4,6,5,25,8
    polys, states = count_polynomials(s,h,K)
    assert states == 16807
    assert sum(polys[K]) == 5248125585208188
    # For m<=6, no threshold above 5 matters. The exact classical
    # formula is an independent normalization check (including m=0).
    checks = 0
    for n in range(6,21):
        assert eval_poly(polys[0],n-h) == 1
        for m in range(1,7):
            assert eval_poly(polys[m],n-h) == (n-m+1)*(n+1)**(m-1)
            checks += 1
    # n=8+z, D=n-4, H=nD-4, P=D(n+1)^4.
    D = [N-t,1]
    H = [N*(N-t)-t,2*N-t,1]
    P = mul(D,power([N+1,1],t))
    num_coeffs = 0
    for m in range(s+2,K+1):
        C = shift(polys[m],N-h)
        if m == K:
            diff = subtract(power(H,m),mul(C,power(D,m)))
        else:
            e = m-t-1
            diff = subtract(mul(P,power(H,e)),mul(C,power(D,e)))
        assert diff[0] > 0 and min(diff) >= 0, (m,diff)
        num_coeffs += len(diff)
        print(f"m={m} coefficients={len(diff)} constant={diff[0]} PASS")
    print(f"PASS states={states} classical_checks={checks} "
          f"polynomials={K-s-1} coefficients={num_coeffs}")


if __name__ == '__main__':
    main()
