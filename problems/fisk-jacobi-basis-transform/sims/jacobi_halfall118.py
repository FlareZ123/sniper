"""Finite rational certificate for adjacent-Bessel half-grid theorem, r=1..63."""
from fractions import Fraction as F
from math import factorial


def j_interval(nu, s):
    # Even alternating truncation after the terms decrease; exact rational.
    N = 2 * ((2 * ((s.numerator + s.denominator - 1) // s.denominator) + 41) // 2)
    t = (s / 2) ** nu / factorial(nu)
    total = t
    for n in range(1, N + 1):
        t = -t * s * s / (4 * n * (n + nu))
        total += t
    assert N % 2 == 0 and s*s < 4 * (N + 1) * (N + nu + 1)
    return total - t * s*s / (4 * (N + 1) * (N + nu + 1)), total


def bounds(r, s):
    u, v = j_interval(r, s), j_interval(r+1, s)
    f = (u[0]+v[0], u[1]+v[1]) # f / sqrt(s)
    g = (u[0]-v[1], u[1]-v[0]) # g / sqrt(s)
    assert f[0]>0 and g[0]>0
    return f, g, (s*f[0]**2,s*f[1]**2), (s*g[0]**2,s*g[1]**2)


def certify(r):
    p = F(2*r+1,2)
    s0=p+F(1,4)
    m=1
    while F(m,2)**3<p: m+=1
    B=p+F(m,4)
    # The unwrapped original Bessel phase increases with derivative <=2
    # for s>=p, and each grid interval has length 1/4. Positivity of
    # f and g at all grid points proves it throughout [p,B].
    samples=[bounds(r,p+F(j,4)) for j in range(m+1)]
    f0,g0,f02,g02=samples[0]
    fs,gs,fs2,gs2=samples[1]
    fB,gB,fB2,gB2=samples[-1]
    assert m>1
    # F(B)>2F(p).
    F_B=((B-p)*fB2[0]+(B+p)*gB2[0])/2
    F_p=p*g02[1]
    assert F_B>2*F_p
    # omega(s0)>eta(s0): a rational sufficient inequality.
    assert 4*(s0+p)*gs[0]>fs[1]
    # Uniform early negative lower bound lies above -s0 F(s0),
    # hence above -Lambda(s0) F(s0).
    h=F(1,4)+1/(8*s0)
    neg_bound=h*(fs2[1]+g02[1])
    two_F_s=(s0-p)*fs2[0]+(s0+p)*gs2[0]
    assert neg_bound<two_F_s
    return m, F_B/F_p, 4*(s0+p)*gs[0]/fs[1], neg_bound/two_F_s


if __name__=='__main__':
    stats=[certify(r) for r in range(1,64)]
    print('orders',len(stats),'grid points',sum(m+1 for m,*_ in stats))
    print('minimum F(B)/F(p) lower bound >', float(min(s[1] for s in stats)))
    print('minimum phase margin >', float(min(s[2] for s in stats)))
    print('maximum early-negative ratio <', float(max(s[3] for s in stats)))
    assert min(s[1] for s in stats)>F(27,10)
    assert min(s[2] for s in stats)>4
    assert max(s[3] for s in stats)<F(61,100)
    print('All finite certificates PASS (exact rational assertions).')
