"""Exact rational diagnostics for local residual cluster comparison.

Checks slot-oriented tree weight and stationarity, quadratic irregularity
cancellation, and normalized coefficient convolution/forward differences.
Not an asymptotic proof. Python standard library only.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb, factorial, prod


def fall(a, k):
    return prod(a - h for h in range(k))


def coefficients(edges, L):
    out = [F(1)] + [F(0)] * L
    def rec(start, used, j, w):
        if j:
            out[j] += w
        if j == L:
            return
        for i in range(start, len(edges)):
            e, q = edges[i]
            if not used.intersection(e):
                rec(i + 1, used.union(e), j + 1, w * q)
    rec(0, set(), 0, F(1))
    return out


def check_residual(n, k, i, edges):
    L = n - i
    V = list(range(k * L))
    deg = {v: sum((w for e, w in edges if v in e), F(0)) for v in V}
    W = sum((w for _, w in edges), F(0))
    mu = W / L
    var = sum((x - mu)**2 for x in deg.values())
    assert all(0 < x <= 1 for x in deg.values())
    assert sum(deg.values()) == k*W
    orientations = [(p, w/factorial(k)) for e,w in edges for p in permutations(e)]
    lookup = defaultdict(list)
    for e,w in orientations:
        for s,v in enumerate(e):
            lookup[s,v].append((e,w))
    stationary_count = tree_count = conv_count = 0
    for a,b in product(range(k),repeat=2):
        marginal = defaultdict(F)
        for u,w in orientations:
            for v,q in lookup[b,u[a]]:
                marginal[v] += w/W * q/(deg[u[a]]/k)
        assert all(marginal[e] == w/W for e,w in orientations)
        stationary_count += 1
    # Three-node path and star, enough for two-variable irregularity remainder.
    for par in (0,1):
        for a,b,c,d in product(range(k),repeat=4):
            exact = moment = first1 = first2 = square1 = square2 = F(0)
            for e,w in orientations:
                v1 = e[a]
                for f,q in lookup[b,v1]:
                    v2 = (e if par==0 else f)[c]
                    for g,h in lookup[d,v2]:
                        exact += w*q*h
                        probability = w/W * q/(deg[v1]/k) * h/(deg[v2]/k)
                        d1,d2 = deg[v1]-mu,deg[v2]-mu
                        moment += probability*deg[v1]*deg[v2]
                        first1 += probability*d1
                        first2 += probability*d2
                        square1 += probability*d1*d1
                        square2 += probability*d2*d2
            assert exact == W/(k*k)*moment
            assert first1 == first2 == var/(k*W)
            assert square1 <= var/(k*W) and square2 <= var/(k*W)
            assert abs(moment-mu*mu) <= 3*var/(k*W)
            tree_count += 1
    actual = coefficients(edges,L)
    c = [F(n*fall(k*(n-h),k),fall(k*n,k)) for h in range(i,n)]
    ref = [F(prod(c[:j]))/factorial(j) for j in range(L+1)]
    quotient=[]
    for j in range(L+1):
        quotient.append(actual[j]-sum((quotient[h]*ref[j-h] for h in range(j)),F(0)))
    r=[]
    for j in range(L+1):
        ratio = actual[j]/ref[j]
        reconstructed = sum((quotient[h]*fall(j,h)/prod(c[j-h:j]) for h in range(j+1)),F(0))
        assert reconstructed == ratio
        r.append(ratio)
        conv_count += 1
    for order in range(1,L+1):
        direct = sum(((-1)**(order-j)*comb(order,j)*r[j] for j in range(order+1)),F(0))
        via_kernel = F(0)
        for h in range(order+1):
            for j in range(h,order+1):
                z=F(j,L)
                G=F(prod(z-F(a,L) for a in range(h)))/prod(F(n,L)*F(fall(k*L*(1-z+F(a,L)),k),fall(k*n,k)) for a in range(1,h+1))
                assert G==fall(j,h)/prod(c[j-h:j])
                via_kernel += quotient[h]*(-1)**(order-j)*comb(order,j)*G
        assert direct==via_kernel
        conv_count += 1
    return stationary_count,tree_count,conv_count


def main():
    total=[0,0,0]
    # Irregular weighted paths and linear triple systems; all positive degrees.
    cases=[(5,2,2,[((0,1),F(1,3)),((1,2),F(1,5)),((2,3),F(2,7)),((3,4),F(1,4)),((4,5),F(1,6))]),
           (4,3,2,[((0,1,2),F(1,4)),((0,3,4),F(1,3)),((1,4,5),F(1,5)),((2,3,5),F(1,6))]),
           (5,3,2,[((0,1,2),F(1,5)),((3,4,5),F(1,4)),((6,7,8),F(1,3)),((0,3,6),F(1,6)),((1,4,7),F(1,7)),((2,5,8),F(1,8))])]
    for case in cases:
        counts=check_residual(*case)
        total=[a+b for a,b in zip(total,counts)]
    print('PASS: %d oriented stationary marginals, %d weighted tree/variance identities, %d coefficient and finite-difference identities' % tuple(total))

if __name__=='__main__':
    main()
