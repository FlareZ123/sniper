#!/usr/bin/env python3
"""Deterministic binary generator lift for weight-enumerator comparison.

Input rows are nonnegative integers, bit j is coordinate j. The construction
uses only polynomial-time GF(2^m) operations and row reduction, not any weight
enumeration. The optional self-test uses small parameters and exact integers.
"""
from collections import Counter
from fractions import Fraction
from itertools import count
from random import Random
import argparse, json, sys

if hasattr(sys, 'set_int_max_str_digits'):
    sys.set_int_max_str_digits(0)


def basis(rows):
    piv = {}
    for z in rows:
        while z:
            j = z.bit_length() - 1
            if j in piv:
                z ^= piv[j]
            else:
                piv[j] = z
                break
    return [piv[j] for j in sorted(piv)]


def span(rows):
    out = [0]
    for r in rows:
        out += [x ^ r for x in out]
    return out


def dual_basis(rows, n):
    # Reduced echelon basis with least significant pivots.
    v = [x for x in rows if x]
    j = 0
    piv = []
    for i in range(n):
        k = next((k for k in range(j, len(v)) if (v[k] >> i) & 1), None)
        if k is None:
            continue
        v[j], v[k] = v[k], v[j]
        for k in range(len(v)):
            if k != j and (v[k] >> i) & 1:
                v[k] ^= v[j]
        piv.append(i)
        j += 1
    pset = set(piv)
    return [(1 << i) | sum(((v[k] >> i) & 1) << p for k, p in enumerate(piv))
            for i in range(n) if i not in pset]


def rem(f, g):
    while f.bit_length() >= g.bit_length():
        f ^= g << (f.bit_length() - g.bit_length())
    return f


def irreducible(m):
    # A reducible monic polynomial has a monic factor of degree <= m/2.
    # Constant term zero is excluded; enumerate all other factors directly.
    for f in range((1 << m) | 1, 1 << (m+1), 2):
        if all(rem(f, g) for j in range(1, m//2+1)
               for g in range((1 << j) | 1, 1 << (j+1), 2)):
            return f
    raise AssertionError('no irreducible polynomial')


def mul(a, b, mod, q):
    c = 0
    while b:
        if b & 1:
            c ^= a
        b >>= 1
        a <<= 1
        if a & q:
            a ^= mod
    return c


def rs_rows(m, d):
    """First d binary basis rows of full-field RS, in coefficient/bit order."""
    q = 1 << m
    assert 0 <= d <= m*q
    mod = irreducible(m)
    power = [1] * q
    rows = []
    for j in range((d+m-1)//m):
        for i in range(m):
            if len(rows) == d:
                return rows
            z = sum(mul(1 << i, p, mod, q) << (m*a)
                    for a, p in enumerate(power))
            rows.append(z)
        power = [mul(p, a, mod, q) for a, p in enumerate(power)]
    assert len(rows) == d
    return rows


def choose_m(n, rho, alpha):
    """All parameters are rational; choose m by exact integer comparisons."""
    assert n >= 1 and 0 < rho < 1 and 0 < alpha < 1
    c = min(rho, 1-rho)
    b = rho.denominator
    u, v = alpha.numerator, alpha.denominator
    for m in count(b, b):
        q = 1 << m
        if q < max(8, 4/(1-rho), 4*n/rho):
            continue
        N = (n+1)*m*q
        if (c*q/2)**v >= N**u:
            return m


def lift(rows, n, rho, m):
    """Returns a full-rank binary generator and output length N."""
    assert n >= 1 and all(0 <= z < 1 << n for z in rows)
    rows = basis(rows)
    r = len(rows)
    q, L = 1 << m, m*(1 << m)
    s = rho*L
    assert s.denominator == 1
    s = int(s)
    assert s-r >= m and s+1 <= m*(q-1)
    D = rs_rows(m, s+1)
    h = D[s]
    E = [z << (L*j) for j in range(n) for z in D[:s]]
    E += [sum(h << (L*j) for j in range(n) if (g >> j) & 1) for g in rows]
    E += [z << (L*n) for z in D[:s-r]]
    return E, L*(n+1)



def mulpol(a, b):
    c = Counter()
    for i, x in a.items():
        for j, y in b.items():
            c[i+j] += x*y
    return +c


def powpol(a, k):
    c = Counter({0:1})
    while k:
        if k & 1:
            c = mulpol(c, a)
        k >>= 1
        if k:
            a = mulpol(a, a)
    return c


def enumerator(rows, h=0):
    return Counter((w ^ h).bit_count() for w in span(rows))


def minweight(rows):
    return min((w.bit_count() for w in span(rows) if w), default=10**9)


def ev(p, x):
    return sum(c*x**j for j,c in p.items())


def outer_formula(G, n, A, B, D):
    out = Counter()
    for w,c in enumerator(G).items():
        term = mulpol(powpol(A,n-w),powpol(B,w))
        out.update({j:c*a for j,a in term.items()})
    return mulpol(out,D)


def check_rs():
    # Exhaustive distances of the actual binary subcodes and actual duals.
    for m,rho,r in [(2,Fraction(1,2),1),(2,Fraction(1,2),2),
                    (3,Fraction(1,2),3),(3,Fraction(1,3),2),
                    (3,Fraction(2,3),2)]:
        q,L = 1 << m,m*(1 << m)
        s = int(rho*L)
        rows = rs_rows(m,s+1)
        assert len(basis(rows)) == s+1
        assert all(z.bit_count()%2 == 0 for z in rows)
        assert len(basis(rows[:s-r]+[(1<<L)-1])) == s-r
        d1 = minweight(rows)
        dual0 = dual_basis(rows[:s-r],L)
        d0 = minweight(dual0)
        assert d1 >= q-(s+1)//m
        assert d0 >= (s-r)//m+1
        assert all((x&y).bit_count()%2==0 for x in rows[:s-r] for y in dual0)
        A,B = enumerator(rows[:s]),enumerator(rows[:s],rows[s])
        for a in map(Fraction,['1/3','1/2','2','-2','-1/4','7/3']):
            assert 0 < ev(B,a) < ev(A,a)
        print('inner',m,str(rho),r,'primal/dual minima',d1,d0)


def check_whole_lifts():
    rng = Random(20261214)
    checks = 0
    for n,r in [(1,0),(1,1),(2,0),(2,1),(2,2),(3,1),(3,2)]:
        for _ in range(5):
            G = []
            while len(G) < r:
                G = basis(G + [rng.randrange(1 << n)])
            m,rho = 2,Fraction(1,2)
            L,s = 8,4
            rows = rs_rows(m,s+1)
            A,B,D = enumerator(rows[:s]),enumerator(rows[:s],rows[s]),enumerator(rows[:s-r])
            F,N = lift(G,n,rho,m)
            assert len(F) == N//2 == len(basis(F))
            assert all(x.bit_count()%2==0 for x in F)
            assert len(basis(F+[(1<<N)-1]))==len(F)
            assert enumerator(F) == outer_formula(G,n,A,B,D)
            assert minweight(F)>=2
            Fd = dual_basis(F,N)
            assert len(Fd)==N//2
            assert all(x.bit_count()%2==0 for x in Fd)
            assert minweight(Fd)>=2
            checks += 1
    print('whole generator/weight/dual lift checks',checks)


def parity_block(k, truth):
    # Independently reconstruct the affine block for every truth table.
    # y low k bits are v, highest bit z.
    h = [((y>>k)&1)*((truth>>(y&((1<<k)-1)))&1)
         for y in range(1<<(k+1))]
    cols=[]
    for a in range(1,1<<(k+1)):
        t=-(16//(1<<(k+1)))*sum(h[y]*(-1 if (a&y).bit_count()%2 else 1)
                                     for y in range(1<<(k+1)))
        cols.extend([(a,int(t<0))]*abs(t))
    M=sum(b for a,b in cols)
    for y in range(len(h)):
        assert sum(((a&y).bit_count()%2)^b for a,b in cols)==M+8*h[y]
    return cols,M


def check_gadget():
    tables=0
    for k in range(4):
        for truth in range(1<<(1<<k)):
            parity_block(k,truth)
            tables+=1
    rng=Random(118)
    for _ in range(150):
        # Arbitrary system on selector b=bit 0 plus three bits.
        N0=4
        constraints=[]
        for j in range(rng.randrange(1,4)):
            vs=sorted(rng.sample(range(N0),rng.randrange(1,4)))
            truth=rng.randrange(1<<(1<<len(vs)))
            constraints.append((vs,truth))
        N=N0+len(constraints)
        cols=[(0,1)]
        for i in range(N):
            cols += [(1<<i,0),(1<<i,1)]
        M=1+N
        for j,(vs,truth) in enumerate(constraints):
            loc,m=parity_block(len(vs),truth)
            M+=m
            mp=vs+[N0+j]
            cols.extend((sum(((a>>i)&1)<<p for i,p in enumerate(mp)),b) for a,b in loc)
        T=[sum(((a>>i)&1)<<j for j,(a,b) in enumerate(cols)) for i in range(N)]
        c=sum(b<<j for j,(a,b) in enumerate(cols))
        p=1+sum(1<<j for j in range(N0,N))
        K=[T[i]^(T[0] if ((p>>i)&1) else 0) for i in range(1,N)]
        V0,V1=K+[c],K+[c^T[0]]
        assert len(basis(V0))==len(basis(V1))==N
        e0,e1=enumerator(V0),enumerator(V1)
        gap=0
        for v in range(1<<N0):
            if all((t>>sum(((v>>p)&1)<<i for i,p in enumerate(vs)))&1
                   for vs,t in constraints):
                gap+=(-1 if v&1 else 1)
        from math import comb
        expected={M+8*j:gap*(-1)**j*comb(len(constraints),j)
                  for j in range(len(constraints)+1)}
        assert all(e0[j]-e1[j]==expected.get(j,0) for j in set(e0)|set(e1)|set(expected))
    print('independent Walsh truth tables',tables,'whole signed polynomial systems',150)


def selftest():
    check_gadget()
    check_rs()
    check_whole_lifts()
    print('PASS')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--test',action='store_true')
    p.add_argument('--input',help='JSON with n and rows (integer bitmasks)')
    p.add_argument('--rate',default='1/2')
    p.add_argument('--exponent',default='1/2')
    p.add_argument('--m',type=int,help='override field exponent, for small tests')
    a=p.parse_args()
    if a.test:
        selftest()
    elif a.input:
        v=json.load(open(a.input)); n=v['n']; rows=v['rows']
        rate,alpha=Fraction(a.rate),Fraction(a.exponent)
        m=a.m if a.m is not None else choose_m(n,rate,alpha)
        F,N=lift(rows,n,rate,m)
        print(json.dumps({'n':N,'m':m,'rows':F}))
    else:
        p.error('supply --test or --input')
