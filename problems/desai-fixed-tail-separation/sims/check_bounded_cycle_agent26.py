#!/usr/bin/env python3
"""Exact diagnostics for bounded-cycle rationality (no third-party dependencies)."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations
from math import comb, factorial, prod


def parts(n, m=1):
    if n == 0:
        yield ()
    for a in range(m, n + 1):
        for p in parts(n-a, a):
            yield (a,) + p


def cycle_type(p):
    seen = set()
    sizes = []
    for i in range(len(p)):
        if i not in seen:
            j, l = i, 0
            while j not in seen:
                seen.add(j)
                l += 1
                j = p[j]
            sizes.append(l)
    return tuple(sorted(sizes))


def fall(n, k):
    return prod(range(n-k+1, n+1)) if n >= k else 0


def gcomb(x, k):
    if x < 0:
        return (-1)**k * comb(k-x-1, k)
    return comb(x, k)


@lru_cache(None)
def subset_polynomial(mu):
    c = {0: 1}
    for d in mu:
        old = c.copy()
        for j, a in old.items():
            c[j+d] = c.get(j+d, 0)-a
    return {j:a for j,a in c.items() if a}


def X(n, k, j):
    return comb(n-1, k-1)-gcomb(j-1, k-1)


def G(n, k):
    return comb(n-1, k)+(-1)**(k-1)


@lru_cache(None)
def rising_inverse(n, k):
    values = [X(n,k,-1-r) for r in range(k)]
    cs = []
    for q in range(k):
        cs.append(F((-1)**q*values[0], n+q+1))
        values = [b-a for a,b in zip(values, values[1:])]
    return tuple(cs)


@lru_cache(None)
def R(n,k,d):
    return sum(c*gcomb(d+q,q) for q,c in enumerate(rising_inverse(n,k)))


def transform(mu,k):
    n = sum(mu)
    c = subset_polynomial(mu)
    return F(factorial(k-1),fall(n,k))*(G(n,k)+n*sum(
        F(a*(-1)**d,comb(n,d))*R(n,k,d) for d,a in c.items()))


def hook(mu,k):
    n = sum(mu)
    c = subset_polynomial(mu)
    h = 0
    z = F(G(n,k))
    for j in range(n):
        h += c.get(j,0)
        z += F((-1)**j*h*X(n,k,j),comb(n-1,j))
    return F(factorial(k-1),fall(n,k))*z


def literal_small():
    tests = 0
    for n in range(2,9):
        count = defaultdict(int)
        moment = defaultdict(int)
        for p in permutations(range(n)):
            mu = cycle_type(p)
            count[mu] += 1
            out = cycle_type(tuple((p[i]+1)%n for i in range(n)))
            for k in range(2,n+1):
                moment[mu,k] += sum(fall(d,k) for d in out)
        for mu,c in count.items():
            for k in range(2,n+1):
                assert transform(mu,k)==F(moment[mu,k],c*fall(n,k)),(mu,k)
                tests += 1
    return tests


def full_identification():
    tests = types = 0
    for n in range(2,19):
        seen = {}
        for mu in parts(n):
            profile = tuple(transform(mu,k) for k in range(2,n+1))
            assert profile==tuple(hook(mu,k) for k in range(2,n+1)),mu
            assert profile not in seen,(mu,seen.get(profile))
            seen[profile]=mu
            tests += n-1
            types += 1
    return tests,types


def fixed_tail_collisions():
    tails = [p for a in range(10) for p in parts(a)]
    tests = collisions = 0
    for parity in [0,1]:
        ns = [24+parity,26+parity,28+parity]
        prof2 = {p:tuple(transform(p+(n-sum(p),),2) for n in ns) for p in tails}
        prof3 = {p:tuple(transform(p+(n-sum(p),),3) for n in ns) for p in tails}
        for i,p in enumerate(tails):
            for q in tails[i+1:]:
                sp=(-1)**(parity+len(p)+1)
                sq=(-1)**(parity+len(q)+1)
                plus,minus=(p,q) if sp==1 else (q,p)
                swap=(sp!=sq and minus.count(1)>=2 and
                      tuple(sorted(minus[2:]+(2,)))==plus)
                assert (prof2[p]==prof2[q])==swap,(p,q,parity)
                if swap:
                    assert prof3[p]!=prof3[q],(p,q,parity)
                    collisions+=1
                tests+=1
    return tests,collisions


def three_family():
    tests=0
    for d in range(1,202,2):
        n=3*d+2
        mu=(d,d+1,d+1)
        assert transform(mu,2)==F(1,2)
        defect=-F(2*(d+1),(n-1)*(n-2)*(n+3)*comb(n,d))
        assert transform(mu,3)-transform((n,),3)==defect
        tests+=1
    return tests


def global_swap():
    tests=0
    for n in range(3,19):
        for kap in parts(n-2):
            if (-1)**(n+len(kap)) == -1:
                assert transform(kap+(2,),2)==transform(kap+(1,1),2)
                tests+=1
    return tests


if __name__=='__main__':
    print('literal product-law comparisons:',literal_small())
    print('full hook comparisons and distinct types:',full_identification())
    print('fixed-tail pair comparisons and exact collisions:',fixed_tail_collisions())
    print('all-growing triple checks:',three_family())
    print('global two-fixed-point/transposition swap checks:',global_swap())
    print('PASS')
