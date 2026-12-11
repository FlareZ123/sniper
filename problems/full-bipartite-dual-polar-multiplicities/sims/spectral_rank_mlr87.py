#!/usr/bin/env python3
"""Exact scalar certificates for the sharp dual-polar rank MLR theorem.
Standard library only.  The proof reduces all ranks to the six polynomials
below; the finite recurrence diagnostics are supplementary, not a cutoff.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import comb


class Poly:
    def __init__(self, value=0):
        self.p = ({(0, 0): value} if value else {}) if isinstance(value, int) else {k: v for k, v in value.items() if v}

    @staticmethod
    def aspoly(x):
        return x if isinstance(x, Poly) else Poly(x)

    def __add__(self, other):
        out = defaultdict(int, self.p)
        for k, v in self.aspoly(other).p.items():
            out[k] += v
        return Poly(out)

    __radd__ = __add__

    def __neg__(self):
        return Poly({k: -v for k, v in self.p.items()})

    def __sub__(self, other):
        return self + (-self.aspoly(other))

    def __rsub__(self, other):
        return self.aspoly(other) - self

    def __mul__(self, other):
        out = defaultdict(int)
        for (i, j), a in self.p.items():
            for (k, l), b in self.aspoly(other).p.items():
                out[i+k, j+l] += a*b
        return Poly(out)

    __rmul__ = __mul__

    def __pow__(self, n):
        assert n >= 0
        ans = Poly(1)
        for _ in range(n):
            ans = ans * self
        return ans


x, y = Poly({(1, 0): 1}), Poly({(0, 1): 1})
delta = x-y
D = [Poly(1), delta]
for j in range(2, 5):
    D.append(delta*D[-1] + x*y*(1-x**(j-1))*D[-2])
N = (1-x)*x*y + y*y*(1+x*x)
H = (1-x)*(1-delta-x**4)
Z = delta*N + x*y*H
polys = {
    'boundary': delta*(1-x*x)-D[2]-y*y*x,
    'h2': (1-x**3)*D[2]-D[3]-y*y*delta*(1+x+x*x),
    'M_le_x': x*H-N,
    'r3_ge_M': D[3]*H-N*(1-x**3)*D[2],
    'r4_ge_M': D[4]*H-N*(1-x**4)*D[3],
    'F3_ge_M': H*(delta*Z+x*y*(1-x**4)*N)-N*(1-x**5)*Z,
}
P = 1+6*x+8*x*x+2*x**3
R = 1+8*x+18*x*x+12*x**3+2*x**4


def certificate(f):
    degree = max(j for i, j in f.p)
    g = Poly()
    for (i, j), c in f.p.items():
        g += c*x**i*(x*P*y)**j*R**(degree-j)
    low = min(i for i, j in g.p)
    g = Poly({(i-low, j): c for (i, j), c in g.p.items()})
    dx = max(i for i, j in g.p)
    dv = max(j for i, j in g.p)
    out = defaultdict(int)
    for (i, j), c in g.p.items():
        for r in range(i, dx+1):
            for s in range(j, dv+1):
                out[r, s] += c*2**(dx-i)*comb(dx-i, r-i)*comb(dv-j, s-j)
    assert all(c >= 0 for c in out.values())
    return low, dx, dv, sum(c != 0 for c in out.values())


def diagnostics():
    count = ties = 0
    params = {(F(1,q),F(1,E)) for q in range(2,16) for E in range(2,22)}
    params |= {(F(i,20),F(j,100)) for i in range(1,11) for j in range(1,51) if F(i,20)-(1+F(i,20))*F(j,100)-F(j,100)**2 >= 0}
    for Q,a in sorted(params):
        boundary=Q-(1+Q)*a-a*a
        L = [{0:F(1)}, {-1:a,0:1-a,1:a}]
        for D0 in range(2,14):
            p,h=L[-1],L[-2]
            L.append({k:(1-a)*p.get(k,0)+a*Q**(D0-1)*(p.get(k-1,0)+p.get(k+1,0))+a*(1-Q**(D0-1))*(1+a*Q**(D0-2))*h.get(k,0) for k in range(-D0,D0+1)})
        if boundary<0:
            assert L[2][1]*L[1][0]-L[2][0]*L[1][1] < 0
            count += 1
            continue
        for D0 in range(1,13):
            for k in range(D0+1):
                det=L[D0+1].get(k+1,0)*L[D0].get(k,0)-L[D0+1].get(k,0)*L[D0].get(k+1,0)
                assert det>=0
                assert (det==0)==(D0==1 and k==0 and boundary==0)
                ties += det==0
                count += 1
    return len(params),count,ties


if __name__ == '__main__':
    total=0
    for name,p in polys.items():
        data=certificate(p)
        print(name, data)
        total+=data[-1]
    print('positive nonzero coefficients:',total)
    print('exact recurrence diagnostics (parameters, minors, ties):',diagnostics())
