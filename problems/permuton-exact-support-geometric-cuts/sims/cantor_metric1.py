#!/usr/bin/env python3
"""Exact finite regressions for the Cantor metric multiplier theorem.

No numerical Fourier approximation or continuum proof is claimed here.
"""
from itertools import product
from fractions import Fraction


def endpoints(m):
    a = [0]
    for i in range(m):
        a += [x + 2 * 3**i for x in a]
    return a


def circle_gaps(q, m):
    M = 3**m
    a = sorted({q * x % M for x in endpoints(m)})
    return [y-x for x,y in zip(a, a[1:]+[a[0]+M])]


def uncovered(q, m, t):
    M = 3**m
    return sum((max(Fraction(g, M)-2*t, 0) for g in circle_gaps(q,m)), Fraction(0))


def check_brackets():
    count = 0
    for m in range(3, 10):
        M = 3**m
        for q in range(1, min(30,M)):
            if q % 3 == 0:
                continue
            for h in range(1,m+1):
                t = Fraction(1,3**h)
                coarse = uncovered(q,m,t)
                fine = uncovered(q,m+1,t)
                lower = uncovered(q,m,t+Fraction(q,M))
                assert lower <= fine <= coarse
                count += 1
    return count


def check_window_second_moment():
    # Integer finite cyclic analogue of the support-via-L2 inequality.
    count = 0
    for m in range(2,7):
        M = 3**m
        A = endpoints(m)
        for q in range(1, min(16,M)):
            if q % 3 == 0:
                continue
            indicator = [0]*M
            for a in A:
                indicator[q*a % M] = 1
            assert sum(indicator)==len(A)
            for B in (1,2,3,7,M//3):
                if B>M:
                    continue
                C = sum(indicator[:B])
                counts = []
                for i in range(M):
                    counts.append(C)
                    C += indicator[(i+B)%M]-indicator[i]
                mean_numerator = len(A)*B
                assert sum(counts)==mean_numerator
                assert counts.count(0)*mean_numerator**2 <= sum(
                    (M*c-mean_numerator)**2 for c in counts)
                count+=1
    return count


def check_mod3_code():
    c=(-1,-1,-1,0,0,1,1,1)
    m=8
    S={tuple(sum(c[j]*b[i+j] for j in range(len(c))) for i in range(m))
       for b in product((0,1), repeat=m+len(c)-1)}
    residues={tuple(x%3 for x in s) for s in S}
    assert len(S)==14221
    assert len(residues)==3**m
    assert all(-3<=x<=3 for s in S for x in s)
    return len(S),len(residues)


if __name__=='__main__':
    print('finite endpoint brackets:',check_brackets())
    print('exact cyclic L2 checks:',check_window_second_moment())
    print('integer words and ternary residues:',check_mod3_code())
    print('PASS')
