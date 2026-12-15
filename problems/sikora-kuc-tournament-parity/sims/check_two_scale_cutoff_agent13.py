#!/usr/bin/env python3
"""Exact checks for the two-scale cutoff and the diffuse full-neighbor obstruction.
The measure-theoretic and asymptotic statements are proved in the manuscript;
these finite calculations are regression checks, not a proof of optimizer extraction.
"""
from fractions import Fraction as F
from random import Random
from itertools import product
from collections import Counter


def discard_expectation(columns, masses, eta, low, high, q):
    n = len(columns[0])
    w = [sum(col) for col in columns]
    degree = [sum(x >= eta for x in col) for col in columns]
    expected = F(0)
    expected_formula = F(0)
    for bits in product((0, 1), repeat=n):
        s = sum(bits)
        prob = q**s * (1-q)**(n-s)
        loss = F(0)
        for col, mass, d in zip(columns, masses, degree):
            selected = sum(v >= eta and b for v, b in zip(col,bits))
            if low < d <= high or (d <= low and selected >= 2):
                loss += mass * sum(v for v,b in zip(col,bits) if b and v >= eta)
        expected += prob * loss
    for col, mass, d in zip(columns, masses, degree):
        heavy = sum(v for v in col if v >= eta)
        if low < d <= high:
            expected_formula += q*mass*heavy
        elif 1 < d <= low:
            expected_formula += q*mass*heavy*(1-(1-q)**(d-1))
    upper = q*sum(v*a for v,a,d in zip(w,masses,degree) if low < d <= high)
    upper += q*q*max(0,low-1)*sum(v*a for v,a,d in zip(w,masses,degree) if d <= low)
    assert expected == expected_formula <= upper


def random_rows(n, seed, success=False):
    rng = Random(seed)
    a = [0]*n
    k = n-1 if success else n
    for i in range(k):
        for j in range(i+1,k):
            if rng.randrange(2): a[i] |= 1<<j
            else: a[j] |= 1<<i
    if success:
        target = ((n-1)//2) % 2
        for i in range(n-1):
            indeg = (n-2) - a[i].bit_count()
            if indeg % 2 != target:
                a[n-1] |= 1<<i
            else:
                a[i] |= 1<<(n-1)
        assert all((n-1-x.bit_count())%2 == target for x in a)
    return a


def row_certificate(m):
    # Finite existence check only; the general proof uses the binomial tail.
    a = random_rows(m, 13000+m, True)
    b = random_rows(m*m, 14000+m)
    # Use a weaker finite threshold than the asymptotic m/5 to avoid requiring
    # every small random sample to satisfy the large-m concentration event.
    for i, x in enumerate(a):
        for j in range(i+1,m):
            assert ((x^a[j]) & ~((1<<i)|(1<<j))).bit_count() >= m//8
    t = m*m
    for i, x in enumerate(b):
        assert t-1-x.bit_count() >= t//4
        for j in range(i+1,t):
            assert ((x^b[j]) & ~((1<<i)|(1<<j))).bit_count() >= (t-2)//4


def obstruction_checks():
    rng=Random(6610)
    nchecks=0
    for m in (11,23,41,101):
        # Each core consists of m equally weighted bins.  A selected submark
        # has arbitrary fractional occupancy in each bin.  Residual types
        # are balanced across bin labels; each type has mass 1/(2*m*m).
        lam=F(1,2); u=F(1,2); t=m*m
        for _ in range(25):
            marks=[]
            for i in range(m):
                # Disjoint submarks inside this core, represented by quarters
                # of each bin.  Keep only marks with mass >= twice one bin.
                alloc=[[0]*m for _ in range(2)]
                for j in range(m):
                    for unit in range(4):
                        k=rng.randrange(3)
                        if k<2: alloc[k][j]+=1
                for bins in alloc:
                    if sum(bins)>=8: marks.append(bins)
            if not marks: continue
            unit=lam/(4*m*m)
            type_mass=u/t
            H=set(rng.sample(range(t),rng.randrange(0,max(1,t//10))))
            neighbor_cap=F(3,m)
            max_neighbors=int(neighbor_cap/type_mass)
            total_core_mass=sum(sum(bins)*unit for bins in marks)
            oriented=F(0); omitted=F(0)
            for bins in marks:
                nb=set(rng.sample(range(t),min(max_neighbors,t)))
                # Every selected mark contains at least twice one bin mass,
                # so the constant sign incurs at least its literal minority.
                lost=Counter(y%m for y in H|nb)
                for j, b in enumerate(bins):
                    d=b*unit
                    assert 2*d <= sum(bins)*unit
                    omitted += d*type_mass*lost[j]
                    oriented += d*type_mass*(m-lost[j])
            assert oriented + omitted == u*total_core_mass/m
            assert oriented >= u*total_core_mass/m-lam*len(H)*type_mass/m-len(marks)*lam/(m*m)*neighbor_cap
            nchecks+=1
    return nchecks


def main():
    rng=Random(1306610)
    for _ in range(600):
        n=rng.randrange(1,7); c=rng.randrange(1,8)
        cols=[[F(rng.randrange(0,8),8) for _ in range(n)] for _ in range(c)]
        masses=[F(rng.randrange(1,6),10) for _ in range(c)]
        eta=F(rng.randrange(1,5),8)
        low=rng.randrange(1,n+1); high=rng.randrange(low,n+1)
        q=F(rng.randrange(1,5),7)
        discard_expectation(cols,masses,eta,low,high,q)
    for m in (31,41): row_certificate(m)
    n=obstruction_checks()
    print(f'PASS: 600 exact subset-expectation cases, 2 finite row-separated host certificates, {n} exact diffuse edit-budget cases.')


if __name__=='__main__': main()
