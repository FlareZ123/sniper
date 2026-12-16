from math import comb
from fractions import Fraction


def numerator(m, two_L):
    n = m + 2
    return [sum((-1)**i * comb(n+1, i) * (k-i)**m * (2*(k-i)-two_L)**2
                for i in range(k+1)) for k in range(n+1)]


def scaled_eval(a, p, q):
    # q^n S(-p/q), p,q positive integers, no floating point.
    v = a[-1]
    qp = q
    for c in reversed(a[:-1]):
        v = -p*v + c*qp
        qp *= q
    return v


def grid(a):
    pts = []
    want = -1
    for e in range(-80, 81):
        for u in range(16, 32):
            v = Fraction(u, 16) * (Fraction(2)**e)
            if scaled_eval(a, v.numerator, v.denominator) * want > 0:
                pts.append((v.numerator, v.denominator))
                want = -want
    return pts


if __name__ == '__main__':
    m, L2 = 31, 5
    a = numerator(m, L2)
    pts = grid(a)
    assert len(pts) == m+2
    assert a[0] == 0 and a[1] == 9 and a[-1] == 49
    assert all(p*q2 < p2*q for (p,q), (p2,q2) in zip(pts, pts[1:]))
    assert all((-1)**j * scaled_eval(a,p,q) > 0
               for j,(p,q) in enumerate(pts,1))
    print(len(a), len(pts), pts)
    print('all exact signs PASS')
