#!/usr/bin/env python3
"""Exact binary quotient/phase checks for product-rigid scalar fibres.
No external packages. Field construction uses polynomials of degree < n;
therefore equality of their evaluations at any degree-n element is exact.
"""
from collections import Counter
from itertools import combinations


def rank(rows):
    piv = {}
    for x in rows:
        while x:
            j = x.bit_length() - 1
            if j in piv:
                x ^= piv[j]
            else:
                piv[j] = x
                break
    return len(piv)


def xor(xs):
    a = 0
    for x in xs:
        a ^= x
    return a


def mul(x, y):
    return xor(x << j for j in range(y.bit_length()) if y >> j & 1)


def span_sum(basis, mask):
    return xor(x for i, x in enumerate(basis) if mask >> i & 1)


def construction(r, defect):
    Y = [1 << i for i in range(1, r)] + [1]
    if defect:
        B = [1 << ((2*r-1)*j) for j in range(r-1)]
        B.append(xor(mul(Y[j], B[j]) for j in range(r-1)))
    else:
        B = [1 << (r*j) for j in range(r)]
    products = [mul(y, b) for y in Y for b in B]
    n = max(products).bit_length()
    D = r*r-defect
    assert rank(Y) == rank(B) == r
    assert rank(products) == D
    if defect:
        assert xor(products[i*r+i] for i in range(r)) == 0
    # No reduction occurs in F_(2^n) at any generator of degree n.
    ys = [span_sum(Y, i) for i in range(1, 1 << r)]
    zs = [span_sum(B, i) for i in range(1, 1 << r)]
    prod = {mul(y, z): (i,j) for i,y in enumerate(ys) for j,z in enumerate(zs)}
    assert len(prod) == len(ys)*len(zs)
    # Direct projective-line test: a sum is a product iff the two factors
    # share a ruling. This is the binary special case of the rank-three test.
    pairs = 0
    for x, x2 in combinations(prod, 2):
        i,j = prod[x]; i2,j2 = prod[x2]
        assert ((x ^ x2) in prod) == (i == i2 or j == j2)
        pairs += 1
    print(f'construction r={r} defect={defect} degree={n} D={D} products={len(prod)} line_pairs={pairs} PASS')


def gauss(n, k, q=2):
    if k < 0 or k > n or n < 0:
        return 0
    a=b=1
    for i in range(k):
        a *= q**(n-i)-1
        b *= q**(k-i)-1
    assert a % b == 0
    return a//b


def predicted(r, a, q=2, s=None):
    # Kernel-nullity counts of matrices, optionally in a trace hyperplane
    # whose defining tensor has matrix rank s. Invert Gaussian moments.
    A = [0]*(r+1)
    for j in reversed(range(r+1)):
        allU = gauss(r,j,q)
        if s is None:
            N = allU*q**(r*(r-j))
        else:
            contains = gauss(r-s,j-s,q)
            N = contains*q**(r*(r-j))*(a == 0)
            if allU != contains:
                N += (allU-contains)*q**(r*(r-j)-1)
        A[j] = N-sum(gauss(t,j,q)*A[t] for t in range(j+1,r+1))
        assert A[j] >= 0
    return A


def quotient(r, defect, tag):
    D = r*r-defect
    diag = sum(1 << (i*r+i) for i in range(r))
    # perfect pairing: derangement, or permutation with exactly one fixed point
    perm = [(i+1)%r for i in range(r)] if not tag else [0]+[1+(i%(r-1)) for i in range(1,r)]
    assert sorted(perm)==list(range(r))
    b = sum(1 << (i*r+j) for i,j in enumerate(perm))
    assert not defect or (b & diag).bit_count()%2 == tag
    assert rank([(b >> (r*i)) & ((1<<r)-1) for i in range(r)]) == r
    vals=[]
    counts=Counter()
    for t in range(1<<D):
        M=t
        if defect and (t & diag).bit_count()%2:
            M |= 1 << D
        Z=M^b
        nu=r-rank([(Z >> (r*i)) & ((1<<r)-1) for i in range(r)])
        counts[nu]+=1
        vals.append((1<<nu)-1)
    assert [counts[i] for i in range(r+1)] == predicted(r,tag,s=r if defect else None)
    assert sum(counts.values())==1<<D
    assert sum(vals)==((1<<r)-1)*(1<<(D-r))
    # Walsh transform of all literal multiplicities.
    stride=1
    while stride<len(vals):
        for start in range(0,len(vals),stride*2):
            for i in range(start,start+stride):
                x,y=vals[i],vals[i+stride]
                vals[i]=x+y; vals[i+stride]=x-y
        stride*=2
    expect={0:((1<<r)-1)*(1<<(D-r))}
    for y in range(1,1<<r):
        for z in range(1,1<<r):
            tensor=sum(z << (i*r) for i in range(r) if y>>i&1)
            freq=tensor
            if defect and tensor>>D&1:
                freq ^= diag
            assert freq and freq not in expect
            sign=(-1)**((tensor&b).bit_count()%2)
            expect[freq]=sign*(1<<(D-r))
    assert {i:v for i,v in enumerate(vals) if v}==expect
    print(f'quotient r={r} defect={defect} tag={tag} matrices={1<<D} nullities={[counts[i] for i in range(r+1)]} nonzero_freq={len(expect)-1} PASS')


if __name__=='__main__':
    for r in (2,3,4):
        construction(r,0)
        if r<=3:
            quotient(r,0,0)
    for r in (4,5,6):
        construction(r,1)
    quotient(4,1,0)
    quotient(4,1,1)
