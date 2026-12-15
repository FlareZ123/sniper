"""Deterministic exact regression of polynomial rigidity identities.
Finite checks are supplements, not asymptotic proof or prime enumeration.
"""
from fractions import Fraction as F
from random import Random

rng = Random(20261215)
N = 100000
for _ in range(N):
    e, d = rng.randrange(1, 200), rng.randrange(1, 100)
    E = e + d
    u, z, a, b, cH, cL, tH = [rng.randrange(-1000, 1001) for _ in range(7)]
    K = E*E-e*e
    f = 2*z*u+z*z+K
    p = (z*z-(E+e)**2)*(z*z-d*d)
    tL = tH-a*f-b*((u+z)**2-e*e)+(cL-cH)*u+cL*z
    j = b*p+2*z*((K-z*z)*cL-(K+z*z)*cH)+4*z*z*(tL-tH)
    assert j == -f*(4*z*z*a+b*(f+2*(z*z-K))-2*z*(cL-cH))
    assert (e*(p+2*z*(K+z*z))+d*(z*z-d*d)*(z*z-d*d+2*z)) % E == 0
    assert (E*(p+2*z*(K-z*z))-d*(z*z-d*d)*(z*z-d*d-2*z)) % e == 0
    if z*z != d*d:
        assert (z*z-d*d+2*z)*(z*z-d*d-2*z) != 0
    T = 1 << d
    R = F(rng.randrange(1, 50), rng.randrange(1, 20))
    s, sh, t = F(cL, e), F(cH, E), tL
    X = (R*(u*u-e*e)-s*u+t)/(T*T)
    th = b*(u*u-E*E)+T*R*K+(sh-T*s)*u+T*t
    assert (R*sh+b*s-R*T*s)*u+b*X*T*T+(R*R*K+R*t)*T-b*t-b*R*K-R*th == 0
    alpha, beta = F(z, e), F(b, E)
    v = alpha*T+beta
    assert R*(v*v-e*e)-s*v+t-X*T*T == ((R*alpha*alpha-X)*T*T+alpha*(2*R*beta-s)*T+R*(beta*beta-e*e)-s*beta+t)
    zz = sorted(rng.sample(range(-1000,1000),3))
    zz1, zz2, zz3 = zz
    cc = [zz2-zz3,zz3-zz1,zz1-zz2]
    dd = [rng.randrange(0,200) for _ in range(3)]
    assert sum(c*(3*w*w+(E-vv)**2) for c,w,vv in zip(cc,zz,dd)) == sum(c*(3*w*w+vv*vv) for c,w,vv in zip(cc,zz,dd))-2*E*sum(c*vv for c,vv in zip(cc,dd))
    dd = [alpha+beta*w for w in zz]
    assert sum(c*(3*w*w+vv*vv) for c,w,vv in zip(cc,zz,dd)) == -(3+beta*beta)*(zz2-zz1)*(zz3-zz2)*(zz3-zz1)
print(f'PASS {N} exact regression tuples: remainder, both residues, nonzero factors, coincident midpoint, affine polynomial, second-order relation and convex determinant')
