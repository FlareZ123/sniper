#!/usr/bin/env python3
"""Exact supplementary checks for the all-order known-sum inverse theorem.

No numerical eigenvalues or probable-prime tests are used.  SymPy is needed.
The generic algebra proof is in known_sum_inverse.md; the small matrix range
below is a regression check, not an exhaustive graph argument.
"""

import json
import sympy as sp

x, m, c = sp.symbols("x m c")
L, k, UC = sp.symbols("L k UC")
q = x**2 + (m - 3) * x + c - 2*m + 2
BU = (x + m - c - 1)*L - (x - 1)*UC
CL = (x + m - 1)*(k-L) + UC
assert sp.expand((x-1)*(x+m-1)*k-BU-(x-1)*CL-q*L) == 0
assert sp.expand(q.subs(x, 2)-c) == 0
assert sp.expand(sp.discriminant(q, x)-((m+1)**2-4*c)) == 0


def adjacency(mm, cc):
    K = sp.ones(mm)-sp.eye(mm)
    D = sp.diag(*([1]*cc+[0]*(mm-cc)))
    return K.row_join(D).col_join(D.row_join(K))


def poly_matrix(f, A):
    out = sp.zeros(A.rows)
    for coeff in sp.Poly(f, x).all_coeffs():
        out = out*A+coeff*sp.eye(A.rows)
    return out


def interior(mm, cc):
    assert 0 < cc < mm
    hh = mm-cc
    qq = q.subs({m:mm, c:cc})
    matched = x*(x-2) if cc >= 2 else sp.Integer(1)
    unmatched = x-1 if hh >= 2 else sp.Integer(1)
    gg = sp.expand(qq*matched*unmatched)
    Bs = sp.symbols("B0:"+str(mm))
    Cs = sp.symbols("C0:"+str(mm))
    kk = sp.Symbol("k")
    BB, CC = sum(Bs), sum(Cs)
    KK = (x-1)*(x+mm-1)*kk-sum(Bs[cc:])-(x-1)*CC
    HH = BB+CC-(x+mm-1)*kk
    output = [None]*(2*mm)
    for i in range(mm):
        if i < cc:
            if cc == 1:
                output[i] = unmatched*(qq*(HH-BB)+(x+mm-1)*KK)
                output[mm+i] = unmatched*(qq*BB-(x+mm-1)*KK)
            else:
                output[i] = unmatched*(qq*((x-1)*Bs[i]-Cs[i]+kk)-x*KK)
                output[mm+i] = unmatched*(qq*((x-1)*Cs[i]-Bs[i]+(1-x)*kk)+x*KK)
        else:
            if hh == 1:
                output[i] = matched*(qq*(BB-HH)-(x+mm-2)*KK)
                output[mm+i] = matched*(qq*(kk-BB)+(x+mm-2)*KK)
            else:
                output[i] = matched*(qq*Bs[i]-KK)
                output[mm+i] = matched*(qq*(Cs[i]-kk)+KK)
    variables = Bs+Cs+(kk,)
    M = sp.zeros(2*mm)
    n = sp.zeros(2*mm, 1)
    for i, out in enumerate(output):
        sp.Poly(out, x, *variables, domain=sp.ZZ)
        assert sp.Poly(out, *variables).total_degree() == 1
        for j, var in enumerate(Bs+Cs):
            M[i,j] = sp.expand(out).coeff(var)
        n[i,0] = sp.expand(out).coeff(kk)
    A = adjacency(mm, cc)
    defect = M*(x*sp.eye(2*mm)+A)+n*sp.ones(1,2*mm)-gg*sp.eye(2*mm)
    assert all(sp.expand(entry) == 0 for entry in defect)
    return sp.degree(gg, x)


def boundary(mm, cc):
    A = adjacency(mm, cc)
    if cc == 0:
        h = x if mm == 1 else (x+1)*(x-mm+1)
        assert poly_matrix(h, A) == sp.zeros(2*mm)
        return sp.degree(h, x)
    if mm == 1:
        assert A+sp.eye(2) == sp.ones(2)
        return 1
    h = x*(x+2) if mm == 2 else x*(x-mm+2)*(x+2)
    coefficient = 2 if mm == 2 else mm+2
    assert poly_matrix(h, A) == coefficient*sp.ones(2*mm)
    # Dividing h(t)-h(-x) by t+x is monic polynomial division over ZZ[x].
    t = sp.Symbol("t")
    quotient, rem = sp.div(sp.expand(h.subs(x,t)-h.subs(x,-x)), t+x, t)
    assert rem == 0
    sp.Poly(quotient, x, t, domain=sp.ZZ)
    return sp.degree(h, x)


report = {"generic_symbolic_identities": 3, "interior_cases": [], "boundary_cases": []}
for mm in range(1,9):
    for cc in range(mm+1):
        if 0 < cc < mm:
            degree = interior(mm, cc)
            report["interior_cases"].append([mm, cc, int(degree)])
        else:
            degree = boundary(mm, cc)
            report["boundary_cases"].append([mm, cc, int(degree)])
report["maximum_degree"] = max(row[2] for row in report["interior_cases"])
assert report["maximum_degree"] == 5
assert len(report["interior_cases"]) == 28
assert len(report["boundary_cases"]) == 16
print(json.dumps(report, indent=2))
print("PASS: generic half-sum identity and 44 exact polynomial matrix checks")
