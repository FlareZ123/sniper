"""Exact scalar checks and actual long-cycle endpoint witnesses.

No numerical root solver; finite witnesses prove two negative endpoint roots,
not full real-rootedness at the small displayed L.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb


def necklace(l, q):
    n, p, primes = l, 2, []
    while p*p <= n:
        if n % p == 0:
            primes.append(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        primes.append(n)
    terms = [(1, 1)]
    for p in primes:
        terms += [(d*p, -mu) for d, mu in terms]
    s = sum(mu*q**(l//d) for d, mu in terms)
    assert s % l == 0
    return s//l


def alphabet(lam, q, sig):
    z = 1
    for l, r in lam.items():
        if sig < 0 and l % 2:
            N = necklace(l, q)
            if r > N:
                return 0
            z *= comb(N, r)
        else:
            N = necklace(l, sig*q)
            z *= comb(N+r-1, r)
    return z


def score(x, y):
    return y/(x*x)


def pair_max(p, q):
    """Maximum y/x^2 on closed segment, exact rational."""
    x0, y0 = p
    x1, y1 = q
    if x1 < x0:
        return pair_max(q, p)
    dx, dy = x1-x0, y1-y0
    values = [score(x0, y0), score(x1, y1)]
    if dx > 0 and dy > 0:
        t = (x0*dy-2*dx*y0)/(dx*dy)
        if 0 < t < 1:
            values.append(score(x0+t*dx, y0+t*dy))
    return max(values)


def check_pair_formula():
    count = 0
    for x0,x1,y0,y1 in product(range(1,6),range(1,6),range(5),range(5)):
        p,q = (Q(x0),Q(y0)),(Q(x1),Q(y1))
        z = pair_max(p,q)
        R0 = max(score(*p),score(*q))
        m,M = min(x0,x1),max(x0,x1)
        assert z <= R0*Q((M+m)**2,4*M*m)
        for k in range(17):
            t=Q(k,16)
            assert score((1-t)*x0+t*x1,(1-t)*y0+t*y1)<=z
            count+=1
    for m in range(1,10):
        for M in range(m,30):
            assert pair_max((Q(m),Q(m*m)),(Q(M),Q(M*M)))==Q((M+m)**2,4*M*m)
    print('PASS pair maximum and sharp Kantorovich bound:', count, flush=True)


def check_quartic_minimum():
    count=0
    for k in range(4,20):
        a=Q(1,2**k)
        for b in [Q(0),a*a/4,a*a/2,a*a]:
            def f(u):return -u+u*u-a*u**3+b*u**4
            def df(u):return -1+2*u-3*a*u*u+4*b*u**3
            assert 2-12*a>=1
            u0=Q(1,2)+3*a/8
            lo,hi=u0-4*a*a,u0+4*a*a
            assert 0<lo<hi<1 and df(lo)<0<df(hi)
            g_lo=-f(u0)
            g_hi=g_lo+abs(df(u0))*4*a*a
            pred=Q(1,4)+a/8+9*a*a/64-b/16
            assert pred-2*a**3 <= g_lo <= g_hi <= pred+2*a**3
            count+=1
    print('PASS exact quartic minimum brackets:',count,flush=True)


def normalized(lam,sig):
    F={q:alphabet(lam,q,sig) for q in range(2,7)}
    assert F[4]>0
    return {q:Q(F[q],F[4]) for q in F}


def witness(l,r):
    n=l*r
    m=n//(l+1)-1;j=n-m*(l+1)
    b={l+1:m};b[j]=b.get(j,0)+1
    A,B=normalized({l:r},-1),normalized(b,-1)
    assert B[2]==0 and 0<B[3]<A[3]
    assert A[3]**2>=4*A[2]
    lo=B[3]/A[3];hi=Q(1)
    def vals(t):
        x=t*A[3]+(1-t)*B[3]
        y=t*A[2]+(1-t)*B[2]
        a=(t*A[5]+(1-t)*B[5])*x
        b=(t*A[6]+(1-t)*B[6])*x*x
        return x,y,a,b
    x,y,a,b=vals(lo)
    assert y>x*x/4
    for k in range(4*n):
        t=(lo+hi)/2
        x,y,a,b=vals(t)
        d=y/(x*x)-Q(1,4)
        if 0<d<a/16:
            break
        if d>0:
            lo=t
        else:
            hi=t
    else:
        raise AssertionError('no rational near-threshold point')
    assert 0<d<a/16 and 0<b<a/2 and a<Q(1,8)
    assert Q(l+1,5**(l//2))+Q(n,5**l)<Q(1,2)
    E=Q(n,5**(l//2))+Q(n*n,2*l*5**l)
    kceil=(6*E.numerator+E.denominator-1)//E.denominator
    assert 2*x*Q(6,5)**n*2**kceil<1
    assert d-a/8+b/16<0
    assert 2+y/(x*x)-8*a>0
    assert x*x<4*y and x*2<1
    print('PASS actual R<4 local two-root witness: L,r,n=',l,r,n,'bisections',k+1,flush=True)


if __name__=='__main__':
    check_pair_formula()
    check_quartic_minimum()
    witness(8,134)
    witness(10,566)
