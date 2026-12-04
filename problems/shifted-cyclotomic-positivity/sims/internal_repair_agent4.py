#!/usr/bin/env python3
"""Exact local coefficient identity replay for selected internal-repair instances.
No finite search is a premise of the theorem.
"""
from itertools import product
from math import gcd, prod


def verify(xs, n, vs):
    T = prod(xs)
    a = [T // x for x in xs]
    assert T % n == 0 and all(gcd(xs[i], xs[j]) == 1 for i in range(3) for j in range(i))
    d = T // n
    C = T + d
    ns = [gcd(n, x) for x in xs]
    assert all(t > 1 for t in ns)
    assert (C - a[0]) % xs[0] == 0
    assert all(C % v == 0 and (C - v) % xs[i] == 0 for i, v in zip((1, 2), vs))
    assert 2 * max(a + [d] + vs) < C
    D2 = 4*T + 2*d - 2*sum(a) + sum((ns[i]-1)*vs[i-1] for i in (1, 2))
    M = D2 // 2
    inv = [pow(w, -1, x) for w, x in zip(a, xs)]

    def crt(v):
        u = tuple(v*j % x for j, x in zip(inv, xs))
        return u, (sum(t*w for t, w in zip(u, a))-v)//T

    def h(cr, u):
        alpha, H = cr
        return H - sum(v < w for v, w in zip(u, alpha))

    delta = crt(d)
    assert delta[0][0] == 1 and ns[0] == xs[0]
    rhos = [crt(k*d)[0] for k in range(n)]
    reservoir = {}
    for u in product(*map(range, xs)):
        Z = {}
        for rho in rhos:
            if any(v == w for v, w in zip(u, rho)):
                continue
            ell = sum(v < w for v, w in zip(u, rho))-sum(t*w for t,w in zip(rho,a))//T
            Z[ell] = Z.get(ell, 0) + 1
        reservoir[u] = Z
    sums = [0]*(M+1)
    checks = 0
    for e1,e2 in product(range(ns[1]),range(ns[2])):
        E = e1*vs[0] + e2*vs[1]
        p1 = d-vs[0]+(ns[1]*vs[0] if e1==0 else 0)
        p2 = d-vs[1]+(ns[2]*vs[1] if e2==0 else 0)
        cr1, cr2, cr12 = crt(p1), crt(p2), crt(p1+p2)
        assert cr1[0][1] == cr2[0][2] == 0
        for u, Z in reservoir.items():
            base = E-sum(a)+sum(t*w for t,w in zip(u,a))
            h0,h1,h2,h12 = (h(cr,u) for cr in (delta,cr1,cr2,cr12))
            for l in range(-3,4):
                degree = base+l*T
                if degree > M:
                    continue
                A0 = int(u[0]>0 and l>=2)-int(u[0]!=1 and l-2+h0>=0)
                A1 = int(u[1]>0)*(int(l>=2)-int(l-2+h1>=0))
                A2 = int(u[2]>0)*(int(l>=2)-int(l-2+h2>=0))
                K = max(l-2,0)-max(l-2+h1,0)-max(l-2+h2,0)+max(l-2+h12,0)
                singles = (3 if all(u) else 1 if sum(t==0 for t in u)==1 else 0) if l==1 else 0
                coefficient = Z.get(l,0)+singles+A0+A1+A2+K
                assert coefficient >= 0, (xs,n,vs,e1,e2,u,l,coefficient)
                if degree < 0:
                    assert coefficient == 0, (xs,n,vs,e1,e2,u,l,degree,coefficient)
                else:
                    sums[degree] += coefficient
                checks += 1
    # Direct independent formal series expansion of the shortened product.
    coeff = [1]+[0]*M
    for w in a+[d]+vs:
        for j in range(w,M+1):
            coeff[j] += coeff[j-w]
    for w in [C-t for t in a+[d]]+[ns[i]*vs[i-1] for i in (1, 2)]:
        for j in range(M,w-1,-1):
            coeff[j] -= coeff[j-w]
    assert sums == coeff and min(coeff) >= 0
    print(f'T={T} C={C} x={xs} n={n} v={vs} H={delta[1]} groups={checks} midpoint={M+1} max={max(coeff)} PASS')
    return checks, M+1


if __name__ == '__main__':
    cases = [([9,4,5],90,[14,7]), ([9,4,5],90,[26,7]),
             ([5,8,9],30,[4,3]), ([5,8,9],30,[124,93]),
             ([3,85,8],120,[187,121])]
    counts = [verify(*case) for case in cases]
    print('total groups',sum(x for x,_ in counts),'midpoint coefficients',sum(y for _,y in counts),'PASS')
