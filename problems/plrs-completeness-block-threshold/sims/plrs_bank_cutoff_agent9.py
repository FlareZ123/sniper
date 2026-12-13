#!/usr/bin/env python3
"""Exact rational certificates for the A9 bank-3..8 all-order reductions."""
from fractions import Fraction as F
from math import comb
rows=[
 (3,4,25,2765,F(6,5),(2765,3304,3939,4685)),
 (4,4,28,18362,F(13,10),(18362,23550,30199,38739)),
 (5,4,33,284833,F(7,5),(284833,388230,529847,723588)),
 (6,4,38,6148144,F(3,2),(6148144,8805032,12634440,18148170)),
 (7,5,46,561168247,F(8,5),(561168247,837508398,1252855074,1875477099)),
 (8,5,53,48662052252,F(8,5),(48662052252,75365722477,116566612294,180491060684)),
]
for K,e,M,C,rho,expected in rows:
    d=22-K
    assert comb(e,3)-(e-2)<=K<comb(e+1,3)-(e-1)
    U=[1,2]
    for i in range(2,M+4):
        U.append((U[i-3] if i>=3 else 0)+7*(comb(i+2,2)+(K-2)*(U[i-4] if i>=4 else 0))//10)
    assert tuple(U[M:M+4])==expected
    assert all(U[M+j]<=C*rho**j for j in range(4))
    assert C*(rho**4-rho-F(7*(K-2),10))>=F(7,10)*comb(M+6,2)
    assert rho>=F(M+7,M+5)
    B=3*d+8*e*(comb(M+3,3)-4)+8*(K-2)*M
    assert C*B<d*d*2**(M-5)
    assert rho*F(M,M-1)**3<2
    print(f"K={K}, all m>={M} excluded")
