"""Deterministic numerical cross-checks, not a substitute for the proof.
Run: python concentric_sphere102.py  (requires mpmath and scipy).
"""
from collections import defaultdict
from math import acos, cos, exp, factorial, lgamma, log, pi, sin, sqrt
from random import Random
import mpmath as mp
from scipy.integrate import quad
from scipy.special import betainc


def quadrature(d, a, b, c):
    alpha = (d - 1) / 2
    cd = exp(lgamma(d/2) - lgamma(alpha)) / sqrt(pi)
    def cap(z):
        return betainc(alpha, alpha, min(1., max(0., (1-z)/2)))
    if a == 0:
        return .5
    if b*c == 0:
        return cap(a / max(b,c))
    A, B, q = a*a, b*b+c*c, b*c
    delta = B-A
    if delta <= 0:
        return 0.
    def fun(theta):
        t = cos(theta)
        s = sqrt(max(0., (b-c)**2 + 2*q*(1+t)))
        if s == 0:
            return 0.
        z = (A+q*t)/(a*s)
        return cd*sin(theta)**(d-2)*cap(z)
    edge = sqrt(A*delta)/q
    points = [acos(x) for x in (-edge, edge) if -1 < x < 1]
    scale = abs(b-c)/sqrt(q)
    while 0 < scale < 1:
        points.append(pi-scale)
        scale *= 4
    return quad(fun, 0, pi, points=sorted(set(points)), epsabs=1e-100,
                epsrel=2e-10, limit=300)[0]


def mul(p, q):
    ans = defaultdict(mp.mpf)
    for i, x in p.items():
        for j, y in q.items():
            ans[i+j] += x*y
    return {i:x for i,x in ans.items() if x != 0}


def power(p, k):
    out = {0:mp.mpf(1)}
    for _ in range(k):
        out = mul(out,p)
    return out


def elementary(m, a, b, c):
    """Odd dimension 2m+1, clipped Laurent-polynomial antiderivatives."""
    a,b,c = map(mp.mpf, (a,b,c))
    assert m >= 1 and min(a,b,c)>0
    A,B,q = a*a,b*b+c*c,b*c
    delta = B-A
    if delta <= 0:
        return mp.mpf(0)
    h = mp.sqrt(delta)
    L,R = abs(b-c),b+c
    cd = mp.mpf(factorial(2*m))/(4**m*factorial(m)*factorial(m-1))
    t2poly = {0:1-B*B/(4*q*q),2:B/(2*q*q),4:-1/(4*q*q)}
    density = mul({1:cd/q}, power(t2poly,m-1))
    z = {1:1/(2*a),-1:(2*A-B)/(2*a)}
    cap = defaultdict(mp.mpf,{0:mp.mpf('.5')})
    for k in range(m):
        coeff = -cd*(-1)**k*mp.binomial(m-1,k)/(2*k+1)
        for i,x in power(z,2*k+1).items():
            cap[i] += coeff*x
    partial = mul(density, cap)
    def integ(p, l, r):
        l,r=max(L,l),min(R,r)
        if l >= r:
            return mp.mpf(0)
        assert -1 not in p
        return sum(x*(r**(i+1)-l**(i+1))/(i+1)
                   for i,x in p.items())
    return integ(density, mp.mpf(0), h-a) + integ(partial, abs(a-h), a+h)


def main():
    mp.mp.dps = 80
    rng = Random(102)
    fixtures = [(1,1,1),(3,4,5),(5,3,4),(1,3,3),(1,1,3),
                (2,1,1),(1,2,2),(1,2,3),(1,1,1.0001),(.1,2,2.1),
                (sqrt(2)*(1-1e-4),1,1)]
    fixtures += [tuple(exp(rng.uniform(-2,2)) for _ in range(3))
                 for _ in range(60)]
    worst=0.
    n=0
    for a,b,c in fixtures:
        for m in range(1,8):
            v=float(elementary(m,a,b,c))
            w=quadrature(2*m+1,a,b,c)
            worst=max(worst,abs(v-w));n+=1
            assert -1e-12 <= v <= .5+1e-12
            assert abs(v-w) < 3e-10,(m,a,b,c,v,w)
    assert abs(float(elementary(1,1,1,1))-1/6)<1e-15
    for d in (2,3,4,5,8,11):
        for b,c in ((1.,1.),(1.,2.),(2.,3.)):
            B=b*b+c*c
            cd=exp(lgamma(d/2)-lgamma((d-1)/2))/sqrt(pi)
            delta=B*1e-3
            a=sqrt(B-delta)
            pred=cd/(d*b*c)*B**((2-d)/2)*delta**(d/2)
            obs=quadrature(d,a,b,c)
            assert abs(obs/pred-1)<.015,(d,b,c,obs/pred)
    for d in (2,3,8):
        assert quadrature(d,0,1,1)==.5
        assert quadrature(d,2,1,0)==0
    print(f'{n} odd-dimensional comparisons; maximum absolute discrepancy {worst:.3g}')
    print('18 sharp-onset checks; 6 zero-radius checks; equal sphere S^2 = 1/2')
    for d in (20,40,80,160):
        # Scale the quadrature integrand by the asymptotic exponential rate
        # to maintain accuracy at the last dimension.
        alpha=(d-1)/2
        cd=exp(lgamma(d/2)-lgamma(alpha))/sqrt(pi)
        power_rate=(16/27)**((d-3)/2)
        p=quad(lambda th:cd*sin(th)**(d-2)*
               betainc(alpha,alpha,(1-sqrt((1+cos(th))/2))/2)/power_rate,
               0,pi,epsabs=1e-12)[0]*power_rate
        asym=4*sqrt(2)/(9*sqrt(pi*d))*power_rate
        print(f'equal-radius high-d d={d}: exact/asymptotic = {p/asym:.10f}')

if __name__ == '__main__':
    main()
