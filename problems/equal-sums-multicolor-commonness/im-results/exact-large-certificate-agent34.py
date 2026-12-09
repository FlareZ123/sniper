"""Exact certificate for literal weighted commonness of x+t*y=z+t*w, t>=15.
Only t=15,...,31 need matrix checks; the manuscript treats t>=32 analytically.
"""
from fractions import Fraction as Q

DNUM = [19347,17808,16433,15202,14100,13109,12216,11409,10679,10015,9410,8858,8353,7889,7463,7070,6707]

def check_tridiagonal(diag, off):
    p = diag[0]
    assert p > 0
    for a in diag[1:]:
        p = a - off*off/p
        assert p > 0

for t, num in enumerate(DNUM, 15):
    lam = Q(11,t)
    q = 1 - (8/lam + lam/2)/t
    delta = Q(num,10**6)
    c = 15*lam/(15-lam)
    assert q > 0 and 0 < delta <= Q(8,(t+1)**2)
    diag = [Q(2)-delta]*(t+1)
    diag[0] = diag[-1] = 1+q-delta
    check_tridiagonal(diag,Q(-1))
    diag = [1+t*delta]*t
    diag[0] = diag[-1] = Q(1,2)+t*delta
    diag[t//2] -= c
    check_tridiagonal(diag,Q(-1,2))
print('17 exact Robin and 17 exact trace matrices verified; t=15,...,31')
