#!/usr/bin/env python3
"""Exact order-21 component recurrence, with optional raw point-count verification.
Run: python3 star_recurrence_agent19.py 30 [star_zeta.csv]
Input CSV comes from star_zeta_agent19.cpp, columns m, modulus, c21, A_1,...,A_63.
"""
import collections
import csv
import sys

# Representative mask: (multiplicity, first g Weil power sums over F4)
ROWS = {
    1: (6, [-3]),
    3: (3, [-5, -13, 31]),
    5: (12, [-5, -5, -5]),
    7: (12, [-3, -3, -15, -27, 57]),
    21: (8, [-3, -11, -3, 37, -183]),
    15: (3, [-5, -9, -17, -121, 95, 519, 79]),
    23: (12, [-5, -1, -5, -25, 135, -193, 163]),
    31: (6, [-3, -7, 9, -23, 57, -55, 809, -55, -999]),
    63: (1, [-5, -5, -17, 139, -545, -437, 79, 1291, -3329, 6475, 24943]),
}


def curve_type(mask):
    sizes = [((mask >> (2*j)) & 3).bit_count() for j in range(3)]
    return tuple(sizes.count(i) for i in range(3))


def polynomial(initial):
    g = len(initial)
    c = [1]
    for k in range(1, g+1):
        num = -sum(c[k-i]*initial[i-1] for i in range(1, k+1))
        assert num % k == 0
        c.append(num//k)
    for k in range(g+1, 2*g+1):
        c.append(c[2*g-k]*4**(k-g))
    return c


def power_sums(c, max_m):
    degree = len(c)-1
    p = [degree]
    for k in range(1, max_m+1):
        if k <= degree:
            p.append(-k*c[k] - sum(c[j]*p[k-j] for j in range(1, k)))
        else:
            p.append(-sum(c[j]*p[k-j] for j in range(1, degree+1)))
    return p


def run(max_m, raw_path=None):
    groups = collections.defaultdict(list)
    for mask in range(1,64):
        groups[curve_type(mask)].append(mask)
    assert len(groups) == len(ROWS) == 9
    assert sum(2*(2*m.bit_count()-1)*v[0] for m,v in ROWS.items()) == 642
    p = {}
    for mask,(multiplicity,initial) in ROWS.items():
        assert multiplicity == len(groups[curve_type(mask)])
        assert len(initial) == 2*mask.bit_count()-1
        coeffs = polynomial(initial)
        p[mask] = power_sums(coeffs, max(max_m,11))
        assert p[mask][1:1+len(initial)] == initial
        print('mask',mask,'polynomial coefficients',coeffs)
    C = [None]
    for m in range(1,max(max_m,11)+1):
        num = 4**m + (1 if m%2==0 else -63)
        num -= sum(mul*(-1)**mask.bit_count()*p[mask][m]
                   for mask,(mul,_) in ROWS.items())
        assert num >= 0 and num%768 == 0
        C.append(num//768)
    assert C[1:12] == [0,0,0,0,0,0,35,112,342,1520,5445]
    if raw_path:
        for row in csv.reader(open(raw_path)):
            m,modulus,actual,*traces = map(int,row)
            assert len(traces)==63 and 1<=m<=11
            assert C[m] == actual
            for mask in ROWS:
                for other in groups[curve_type(mask)]:
                    assert traces[other-1] == p[mask][m], (m,other,mask)
        print('Raw 63-mask point counts agree with the exact recurrences.')
    for m in range(1,max_m+1):
        print(m,C[m])
    print('PASS')

if __name__ == '__main__':
    run(int(sys.argv[1]) if len(sys.argv)>1 else 30,
        sys.argv[2] if len(sys.argv)>2 else None)
