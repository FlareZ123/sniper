#!/usr/bin/env python3
"""Independent diagnostic of literal compositions, gluing and odd injection.
The mathematical proof is universal; this check is not its justification.
"""
from collections import defaultdict
from itertools import accumulate

def compositions(n):
    if n == 0:
        yield ()
    else:
        for a in range(1, n + 1):
            for tail in compositions(n-a):
                yield (a,) + tail

def perm(p):
    end = sum(p)
    out = []
    for a in p:
        out.extend(range(end-a, end))
        end -= a
    return tuple(out)

def cyc(p):
    f = perm(p)
    seen = set()
    v = 0
    while v not in seen:
        seen.add(v)
        v = f[v]
    return v == 0 and len(seen) == len(f)

def split(p, m):
    for i, t in enumerate(accumulate(p), 1):
        if t == m:
            return p[:i], p[i:]
        if t > m:
            break
    return None

def blockrev(p):
    out = []
    t = 0
    for a in p:
        out.extend(range(t+a-1, t-1, -1))
        t += a
    return tuple(out)

def comp(f,g):
    return tuple(f[i] for i in g)

def iscycle(f):
    seen = set()
    v = 0
    while v not in seen:
        seen.add(v)
        v = f[v]
    return v == 0 and len(seen) == len(f)

def glue(p,q,m,n):
    P,Q = split(p,m)
    S,T = split(q,n)
    assert Q[-1] == T[-1] == 1
    beta = Q[:-1] + (2,) + T[::-1][1:]
    return P[::-1] + S + beta[::-1]

def unglue(p,m,n):
    P,B = split(p,m+n)
    L,R = split(P,m)
    beta = B[::-1]
    pos = 0
    for i,a in enumerate(beta):
        if pos < m < pos+a:
            assert a==2 and pos==m-1
            return L[::-1] + beta[:i] + (1,), R + ((1,)+beta[i+1:])[::-1]
        pos += a
    raise AssertionError('missing bridge')

def odd(p,m):
    P,Q = split(p,m)
    assert Q[-1] == 1
    return P[::-1] + (2,) + Q[::-1][1:]

def unodd(q,m):
    s=0
    for i,a in enumerate(q):
        if s <= m < s+a:
            assert s==m and a==2
            return q[:i][::-1] + ((1,) + q[i+1:])[::-1]
        s += a
    raise AssertionError('missing middle')

# Generate balanced compositions independently as pairs of compositions of m.
A, B = {}, {}
product_checks = odd_checks = glue_checks = 0
for m in range(1,10):
    A[m]=[]; B[m]=[]
    for P in compositions(m):
        for Q in compositions(m):
            p=P+Q
            f=perm(p)
            alpha,beta=blockrev(P),blockrev(Q[::-1])
            product=comp(beta,alpha)
            assert product==tuple(f[f[i]] for i in range(m))
            assert cyc(p)==iscycle(product)
            product_checks += 1
            if cyc(p):
                B[m].append(p)
                if p[-1]==1:
                    A[m].append(p)
                    q=odd(p,m)
                    assert sum(q)==2*m+1 and cyc(q) and unodd(q,m)==p
                    odd_checks += 1
    print('half-size',m,'balanced',len(B[m]),'balanced ending-one',len(A[m]))
for m in range(1,10):
    for n in range(1,10):
        seen=set()
        for p in A[m]:
            for q in A[n]:
                r=glue(p,q,m,n)
                assert sum(r)==2*(m+n) and split(r,m+n) and cyc(r)
                assert unglue(r,m,n)==(p,q) and r not in seen
                seen.add(r); glue_checks += 1
print('PASS: block-product checks',product_checks,'odd injection',odd_checks,'gluing pairs',glue_checks)
