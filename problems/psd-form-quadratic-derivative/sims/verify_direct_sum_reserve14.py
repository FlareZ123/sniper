#!/usr/bin/env python3
"""Exact polynomial replay for A14's direct-sum reserve converse.
No external dependencies. Analytic necessity and compactness are in manuscript.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import factorial
from random import Random


def add(p, q, scale=1):
    out = defaultdict(F, p)
    for key, value in q.items():
        out[key] += value * scale
    return {k: v for k, v in out.items() if v}


def scale(p, c):
    return {k: c*v for k, v in p.items() if c*v}


def mul(p, q):
    out = defaultdict(F)
    for a, va in p.items():
        for b, vb in q.items():
            out[tuple(x+y for x, y in zip(a,b))] += va*vb
    return {k: v for k,v in out.items() if v}


def monomial(dim, powers):
    exp = [0]*dim
    for i, d in powers.items():
        exp[i] = d
    return {tuple(exp): F(1)}


def power(p, k):
    dim = len(next(iter(p)))
    v = monomial(dim, {})
    for _ in range(k):
        v = mul(v, p)
    return v


def lin(v):
    n = len(v)
    out = {}
    for i, a in enumerate(v):
        if a:
            out[tuple(int(j == i) for j in range(n))] = F(a)
    return out


def comp(total, n):
    if n == 1:
        yield (total,)
    else:
        for a in range(total+1):
            for b in comp(total-a, n-1):
                yield (a,) + b


def star(n):
    # Work in squared-coordinate energies. The coefficient for a moment
    # of degree-three energy monomial is the corresponding degree-six
    # multinomial coefficient in ordinary coordinates.
    d=n+1
    q = scale(monomial(d, {0:2}), n)
    A = scale(monomial(d, {0:1}), n)
    S = scale(monomial(d, {0:3}), n)
    for i in range(1,d):
        q = add(q, monomial(d, {0:1,i:1}), 6)
        q = add(q, monomial(d, {i:2}))
        A = add(A, monomial(d, {i:1}))
        S = add(S, monomial(d, {0:2,i:1}), 15)
        S = add(S, monomial(d, {0:1,i:2}), 15)
        S = add(S, monomial(d, {i:3}))
    r=8-n
    target=add(scale(mul(q,A), 15), S, -r)
    atoms=[]
    for i,j in combinations(range(1,d),2):
        for z in (0,4):
            point=[0]*d
            point[i]=point[j]=1
            point[0]=z
            atoms.append((F(1,2), point))
    for i in range(1,d):
        point=[0]*d; point[i]=1; atoms.append((F(8),point))
    point=[0]*d; point[0]=1; atoms.append((F(8*n),point))
    count=0
    for exp in comp(3,d):
        actual=sum(w*prod(p[i]**a for i,a in enumerate(exp)) for w,p in atoms)
        c=F(factorial(6),prod(factorial(2*x) for x in exp))
        assert c*actual == target.get(exp, 0), (n,exp,c*actual,target.get(exp,0))
        count+=1
    assert F(16*n,r+n)==2*n
    return count


def prod(it):
    out=1
    for x in it:
        out*=x
    return out


def pair_expansion(v,w,x,y):
    l,m=lin(v),lin(w)
    plus=add(scale(l,x),m,y)
    minus=add(scale(l,x),m,-y)
    L=scale(add(power(plus,6),power(minus,6)),F(1,2))
    u=x**4*y**2; t=x**2*y**4
    R=scale(power(l,6),u*u/t)
    R=add(R,power(m,6),t*t/u)
    R=add(R,mul(power(l,4),power(m,2)),15*u)
    R=add(R,mul(power(l,2),power(m,4)),15*t)
    assert L==R
    return len(set(L)|set(R))


def block_budget(groups):
    # Arbitrary rational positive w,a and prescribed lambda. Test that
    # pure cost of all mixed pair atoms is exactly S_i * sum other n_j.
    n=[sum(a*a/w for w,a in g) for g in groups]
    r=F(5,3)
    N=sum(n)
    assert sum(F(16)*ni/(r+N) for ni in n)==F(16)*N/(r+N)
    count=0
    for i,group in enumerate(groups):
        for w,a in group:
            pure=sum((w*w/a)*(b*b/z) for j,g in enumerate(groups) if j!=i for z,b in g)
            assert pure==(w*w/a)*(N-n[i])
            count+=1
    return count


def main():
    print('star monomial checks:',sum(star(n) for n in range(1,13)))
    rng=Random(141216)
    checks=0
    for _ in range(80):
        v=[rng.randrange(-3,4) for _ in range(3)]
        w=[rng.randrange(-3,4) for _ in range(3)]
        if not any(v) or not any(w): continue
        x=F(rng.randrange(1,5),rng.randrange(1,5)); y=F(rng.randrange(1,5),rng.randrange(1,5))
        checks+=pair_expansion(v,w,x,y)
    print('pair polynomial coefficient checks:',checks)
    checks=0
    for _ in range(120):
        groups=[[(F(rng.randrange(1,8),rng.randrange(1,8)),F(rng.randrange(1,8),rng.randrange(1,8))) for _ in range(rng.randrange(1,7))] for _ in range(rng.randrange(2,7))]
        checks+=block_budget(groups)
    print('exact rational block budgets:',checks)
    checks=0
    for k in range(1,21):
        for n in range(1,21):
            assert (F(16*n,n+k)<=16-k)==(n+k<=16)
            checks+=1
    print('axis budget checks:',checks)
    print('PASS')

if __name__=='__main__':
    main()
