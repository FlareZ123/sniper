#!/usr/bin/env python3
"""Exact arithmetic certificate for two-deletion pair obstruction on C_(3q).

The analytic proof reduces to constancy modulo q of base slope counts D(rho).
This script verifies the finite residue table and both finite exceptions; it
also compares the derived congruences to literal triple-count formulas.
"""
from itertools import combinations
from math import gcd
from collections import Counter

FCONST = (0, -3, 4, -3, 0, 1)


def ram3(x):
    return 2 if x % 3 == 0 else -1


def labels(case):
    # A = deleted direction, Y and Z = chosen coset pair.
    return (0, 1, 2) if case == 0 else (1, 0, 2)


def residue_data(case, b, qr, sr):
    """Return D, v, N, with 12 D(1)=D, 4s=v, q|N necessary."""
    e = qr % 3
    if case == 0:
        assert b == 0
        D = 3 if sr % 2 else -3
        a = -1 if e == 1 else 1
        B = a
    else:
        r = (qr + sr - b) % 3
        D = FCONST[(qr + sr - r) % 6] - FCONST[(sr - r) % 6]
        a = -1
        r = (b + 1) % 3
        B = -1 if e == 1 else 1 - r - (sr - r) % 3
    v = a * (D - 4 * B)
    A, Y, Z = labels(case)
    r0, r1, r2 = (qr + sr - 2) % 3, (sr - 1) % 3, (sr - 2) % 3
    R0 = ram3(b-Y-Z)
    R12 = ram3(b-Y-Z-(qr-1)*Y) + ram3(b-Y-Z-(qr-1)*Z)
    R3 = ram3(b-Y-Z-qr*A)
    N = (-v*(v+4)*(v+8) + 16*(v+4*(1-r0))*R0
         - 16*(v+4*(2-r1))*R12 - 16*(v+4*(1-r2))*R3 + 48*D)
    return D, v, N


def residue_table():
    return [(case,b,qr,sr,*residue_data(case,b,qr,sr))
            for case in range(2) for b in range(3)
            if case or b == 0 for qr in (1,5) for sr in range(6)]


def finite_candidates(rows):
    # Include composites; only divisibility and q coprime to 6 are needed.
    out = []
    for case,b,qr,sr,D,v,N in rows:
        assert 0 < abs(N) <= 887 and -11 <= v <= 3
        for q in range(5, abs(N)+1):
            if q % 6 != qr or N % q:
                continue
            for j in range(4):  # 4s-v is in [0,3q] if divisible by q
                t = v + j*q
                if t >= 0 and t % 4 == 0:
                    s = t//4
                    if 2*s <= q-3 and s % 6 == sr:
                        out.append((q,s,case,b))
    return sorted(out)


def count_res(L,r):
    return max(0,(L-r)//3+1)


def D_slope(q,s,case,b,rho):
    k = q+s
    ans = 0
    for u in range(1,q):
        t = rho*u % q
        if not t:
            continue
        L = min(q-1,k-t-u)
        if L < 0:
            continue
        if case == 0:
            if (t-u) % 3 == b:
                ans += L+1
        else:
            ans += count_res(L,(u+b)%3)
    return ans


def D_total(q,s,case,b):
    # Literal double sum over base t,u, with exact count of allowed i.
    k = q+s
    ans = 0
    for t in range(1,q):
        for u in range(1,q):
            L = min(q-1,k-t-u)
            if L < 0:
                continue
            if case == 0:
                if (t-u)%3 == b:
                    ans += L+1
            else:
                ans += count_res(L,(u+b)%3)
    return ans


def P_value(q,s,case,b):
    A,Y,Z = labels(case)
    r0,r1,r2 = (q+s-2)%3,(s-1)%3,(s-2)%3
    return (-s*(s+1)*(s+2) + (s+1-r0)*ram3(b-Y-Z)
            -(s+2-r1)*(ram3(b-Y-Z-(q-1)*Y)+ram3(b-Y-Z-(q-1)*Z))
            -(s+1-r2)*ram3(b-Y-Z-q*A))


def literal_checks():
    rows = 0
    for q in range(5,100):
        if gcd(q,6) != 1:
            continue
        # These identities need q coprime to 6, not primality.
        for s in range((q-3)//2+1):
            for case in range(2):
                for b in range(3):
                    d1 = D_slope(q,s,case,b,1)
                    dm1 = D_slope(q,s,case,b,-1)
                    dt = D_total(q,s,case,b)
                    assert (9*dt-P_value(q,s,case,b)) % q == 0
                    if case == 0 and b != 0:
                        assert d1 == 0 and dm1 > 0
                    else:
                        D,v,N = residue_data(case,b,q%6,s%6)
                        assert (12*d1-D) % q == 0
                        # The coefficient of s in 3D(-1) is a = +/-1.
                        a = (1 if q%3==2 else -1) if case==0 else -1
                        assert (12*(dm1-d1)-a*(4*s-v)) % q == 0
                    rows += 1
    return rows


def main():
    rows = residue_table()
    assert len(rows) == 48
    assert finite_candidates(rows) == [(5,1,1,2),(19,2,1,2)]
    assert D_slope(19,2,1,2,1) == 37
    assert D_slope(19,2,1,2,2) == 33
    counts = []
    for a in (1,5):
        allowed = [y for y in range(15) if y not in (0,a)]
        B = Counter(sum(S)%15 for S in combinations(allowed,6))
        counts.append([B[x] for x in range(15) if (x-2*a)%3==0])
    assert counts == [[115,114,114,113,114],[114,114,114,114,114]]
    assert all(v % 26 != 0 for row in counts for v in row)
    nchecks = literal_checks()
    print("PASS:",len(rows),"residue rows,",nchecks,"literal formula profiles;",
          "two residual profiles, both excluded")
    for row in rows:
        print(row)


if __name__ == "__main__":
    main()
