"""Independent exact finite Ehrhart certificate for complete polygon face lattices.
Uses alternating prefix/suffix transitions and interpolation in (2t+5)^2,
not Newton sums, forward differences, or the authors' finite certificate.
Python 3 standard library only.
"""
from fractions import Fraction as Q
from itertools import accumulate
from math import factorial


def crown_count(n, m):
    count = 0
    for a in range(m):
        v = [int(i == a) for i in range(m)]
        for _ in range(n):
            v = list(accumulate(v))
            v = list(reversed(list(accumulate(reversed(v)))))
        count += v[a]
    return count


def poly_mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out


def coefficients(n):
    nodes = [(2*t+5)**2 for t in range(-2, n)]
    crowns = [crown_count(n, m) for m in range(1, n+1)]
    vals = [0, 0] + [sum((t+2-m)*crowns[m-1]
                         for m in range(1, t+2)) for t in range(n)]
    out = [Q(0)] * (2*n+3)
    for i, (x, v) in enumerate(zip(nodes, vals)):
        if v == 0:
            continue
        den = 1
        p = [1]
        for j, z in enumerate(nodes):
            if i != j:
                p = poly_mul(p, [25-z, 20, 4])
                den *= x-z
        for k, a in enumerate(p):
            out[k] += Q(v*a, den)
    expected = sum((n+2-m)*crown_count(n, m) for m in range(1,n+2))
    assert sum(a*n**k for k,a in enumerate(out)) == expected
    assert out[0] == 1
    return out


def main():
    b = Q(200,189)*Q(1,3)*Q(1,2) + Q(4,3)*Q(2,9)*Q(1,2)*Q(25,92)/(1-Q(25,72))
    assert b == Q(145900,612927) < Q(1,4)
    L = 2*(1-Q(1,2**26))*factorial(26)/Q(22,7)**52
    assert L > 11
    assert factorial(28) > 30*100**14
    for n in range(3,24):
        coeffs = coefficients(n)
        neg = [k for k,c in enumerate(coeffs) if c < 0]
        assert all(c != 0 for c in coeffs)
        if n <= 12:
            assert not neg
        else:
            assert coeffs[1 if n%2 else 2] < 0
        expected = [k for k in range(1,2*n-24) if k%4 in ({0,1} if n%2 else {2,3})]
        assert neg == expected
        print(n, 'negative indices', neg, 'target', coeffs[1 if n%2 else 2])
        if n == 13:
            assert coeffs[1] == -Q(298495711,35302608)
    print('All exact tests passed.')


def auxiliary_sign_checks():
    W = [Q(1)]
    for q in range(1,24):
        W.append(-sum(W[q-i]/(4**i*factorial(2*i+1)) for i in range(1,q+1)))
    H = [[Q(5,2)], [Q(1)]]
    for q in range(1,24):
        for p in (0,1):
            b = Q(5,2) if p == 0 else Q(1-2*q)
            exponent = 2*q-1-p
            D = (2*Q(1,2)**exponent+Q(3,2)**exponent)/factorial(exponent)
            H[p].append(b*W[q]+D)
            if q==13:
                assert D < abs(b*W[q])/3
    for p in (0,1):
        for q in range(13):
            b = Q(5,2) if p==0 else abs(1-2*q)
            assert 0 < H[p][q] <= 4000*b*abs(W[q])
        for q in range(13,24):
            n = q+1
            total = Q(0)
            for r in range(1,q+1):
                j=n-r
                major=Q(5,4)*Q(5,16)**r/factorial(r)
                for h in range(r):
                    major *= Q(j+3*h,3*(j+h)*(2*(n-h)-1))
                total += major*abs(H[p][q-r]/H[p][q])
            assert total < Q(3,4), (p,q,total)
    rho=Q(25,98)
    assert Q(16,9)*rho/(1-rho)+Q(16000,3)*rho**12/(1-rho) < Q(2,3)
    print('Independent full-sign rational inequalities passed.')


if __name__ == '__main__':
    main()
    auxiliary_sign_checks()
