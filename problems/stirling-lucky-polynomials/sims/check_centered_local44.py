#!/usr/bin/env python3
"""Exact finite diagnostics for dyadic restart and reset-neutral algebra.
The probabilistic estimates and Fourier theorem are analytic, not inferred here.
"""
from fractions import Fraction as F
from itertools import product
from math import prod


def step(q, a):
    return max(0, q + a - 1)


def restart_test():
    tests = 0
    for a0, b0 in product(range(4), repeat=2):
        for pairs in product(tuple(product(range(3), repeat=2)), repeat=4):
            a, b = a0, b0
            upper = max(a, b)
            since = 0
            met = upper == 0
            for u, v in pairs:
                a, b, upper = step(a, u), step(b, v), step(upper, max(u, v))
                assert upper >= max(a, b)
                if upper == 0:
                    assert a == b == 0
                    since = 0
                    met = True
                else:
                    since += abs(u - v)
                if met:
                    assert abs(a - b) <= since
                else:
                    assert abs(a - b) <= abs(a0-b0) + since
            tests += 1
    return tests


def comps(n, k):
    if k == 1:
        yield (n,)
    else:
        for a in range(1, n-k+2):
            for tail in comps(n-a, k-1):
                yield (a,) + tail


def entropy_test():
    checks = 0
    for d in range(1, 11):
        for n in range(1, d+1):
            for c in comps(d, n):
                l = [F(a,d) for a in c]
                for p in (1,2,3):
                    # Jensen on exp(p*sum l log(N*l)), after raising to d.
                    lhs = prod((n*x)**(p*a) for x,a in zip(l,c))
                    rhs = sum(x*(n*x)**p for x in l)**d
                    assert lhs <= rhs
                    checks += 1
    for n in range(1, 101):
        for p in range(1, 11):
            # N^(p+1) E[l_1^(p+1)] for symmetric Dirichlet(1/2).
            mom = prod(F(n*(1+2*j), n+2*j) for j in range(p+1))
            assert mom <= prod(1+2*j for j in range(p+1))
            checks += 1
    return checks


def cmp_step(queue, u):
    lucky = int(not queue or u < min(queue))
    return sorted(queue+[u,u])[1:], lucky


def actual_step(gaps, queue, u, v):
    i = next(i for i,(l,r) in enumerate(gaps) if l < u < r)
    l,r = gaps[i]
    a,b = l+(r-l)*v[0], l+(r-l)*(v[0]+v[1])
    ng = gaps[:i]+[(l,a),(a,b),(b,r)]+gaps[i+1:]
    lucky = int(not queue or u < min(queue))
    return ng, sorted(queue+[a,b])[1:], lucky


def reset_neutral_test():
    gaps = [(F(i,64),F(i+1,64)) for i in range(64)]
    actual = [F(i,64) for i in (12,17,29,39,50,59)]
    full = [F(i,64) for i in (11,15,23,37,48,60)]
    low = [F(3,128), F(11,128)]
    high = [F(77,128),F(101,128)]
    splits = [(F(1,3),F(1,3),F(1,3)),(F(1,5),F(2,5),F(2,5)),(F(1,2),F(1,4),F(1,4))]
    tests=0
    for mask in range(1<<len(full)):
        reset = [x for i,x in enumerate(full) if mask>>i&1]
        for vs in product(splits,repeat=4):
            out=[]
            for rev in (False,True):
                ops=list(zip(low+high,vs))
                if rev:
                    ops[0],ops[1]=ops[1],ops[0]
                g,a,c,r = gaps,actual,full,reset
                va,vc,vr=[],[],[]
                for u,v in ops:
                    g,a,la=actual_step(g,a,u,v)
                    c,lc=cmp_step(c,u)
                    r,lr=cmp_step(r,u)
                    va.append(la);vc.append(lc);vr.append(lr)
                out.append((g,a,c,r,va,vc,vr))
            assert out[0][:4]==out[1][:4]
            for j in (4,5,6):
                assert out[0][j]==[1,0,0,0]
                assert out[1][j]==[1,1,0,0]
            tests+=1
    return tests


def dyadic_test():
    for n in range(1,10001):
        ends=[1]
        while ends[-1]<n:
            ends.append(min(n,2*ends[-1]))
        assert ends[-1]==n
        assert all(m<t<=2*m for m,t in zip(ends,ends[1:]))
        assert sum(t>n//2 for t in ends)<=2
    return 10000


if __name__=='__main__':
    print('restart histories',restart_test())
    print('entropy and Dirichlet identities',entropy_test())
    print('reset-neutral orientations',reset_neutral_test())
    print('dyadic partitions',dyadic_test())
    print('PASS')
