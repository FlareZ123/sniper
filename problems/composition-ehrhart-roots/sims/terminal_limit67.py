#!/usr/bin/env python3
"""Exact diagnostics for the terminal-block diagonal-grid theorem.
All tests are integer or rational; the theorem has a separate analytic proof.
"""
from fractions import Fraction as F
from math import comb, factorial, prod
from random import Random
import argparse


def bc(x, n):
    return prod(((F(x)-i)/(i+1) for i in range(n)), start=F(1))


def rise(x, n):
    return prod((F(x)+i for i in range(n)), start=F(1))


def initial(a, u, m, x=None):
    if a is None:
        return [(-x)**j for j in range(m+1)]
    return [(-1)**j*rise(a*(1-u), j)/rise(a+1, j) for j in range(m+1)]


def transfer(f, r, u):
    g = [bc(r*u, j) for j in range(len(f))]
    return [sum(f[l]*g[r+j-l] for l in range(r+j+1))
            for j in range(len(f)-r)]


def residual(a, tail, u, x=None):
    f = initial(a, u, sum(tail), x)
    for r in tail:
        f = transfer(f, r, u)
    return f[0]


def singleton(a, l, u, x=None):
    f = initial(a, u, l, x)
    return sum(F(j+1,l+1)*bc((l+1)*u,l-j)*f[j] for j in range(l+1))


def bernstein(l, u, j):
    return F((-1)**j,l+1)*bc((l+1)*u,l-j)*bc((l+1)*(1-u),j)


def scaled_value(a, tail, p, q):
    """Positive scale q**m*m!*(a+1)_m, omitting (a+1)_m for a=None."""
    m, s = sum(tail), 0
    if a is None:
        f = [factorial(j)*(p-q)**j for j in range(m+1)]
    else:
        den = prod(range(a+1,a+m+1)); f = [den]; num = 1
        for j in range(1,m+1):
            num *= j*(a*(p-q)-(j-1)*q)
            den //= a+j
            f.append(num*den)
    for r in tail:
        g=[1]
        for j in range(1,len(f)):
            g.append(g[-1]*(r*p-(j-1)*q))
        f=[sum(f[l]*g[r+j-l]*comb(s+r+j,r+j-l) for l in range(r+j+1))
           for j in range(len(f)-r)]
        s += r
    return f[0]


def compositions(m):
    if not m:
        yield ()
    else:
        for r in range(1,m+1):
            for t in compositions(m-r):
                yield (r,)+t


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--max-m',type=int,default=20)
    ap.add_argument('--explore-diagonal',type=int,default=0)
    args=ap.parse_args(); rng=Random(671208)
    identities=0
    for _ in range(360):
        l=rng.randrange(11); u=F(rng.randrange(1,20),20); x=F(rng.randrange(1,20),20)
        a=rng.randrange(1,50); r=rng.randrange(1,7); b=rng.randrange(7); m=b+r
        h=singleton(None,l,u,x)
        assert h==residual(None,(1,)*l,u,x)
        assert h==sum(bernstein(l,u,j)*x**j*(1-x)**(l-j) for j in range(l+1))
        assert singleton(None,l,u,1-u)==bc((l+1)*u-1,l)
        assert singleton(a,l,u)==sum(bernstein(l,u,j)*rise(a*(1-u),j)*rise(a*u+1,l-j)/rise(a+1,l) for j in range(l+1))
        for aa, xx in ((a,None),(None,1-u)):
            R=residual(aa,(1,)*b+(r,),u,xx)
            assert R==sum(bc((d-1)*u,d)*singleton(aa,m-d,u,xx) for d in range(r+1))
            scale=u.denominator**m*factorial(m)*(rise(aa+1,m) if aa is not None else 1)
            assert R*scale==scaled_value(aa,(1,)*b+(r,),u.numerator,u.denominator)
        identities+=8
    margins=0; signs=0
    for m in range(1,args.max_m+1):
        a=m*m*(m+1)*(m+1)//2
        for k in range(1,m):
            u=F(k,m); v=1-u
            for l in range(m+1):
                alpha=(l+1)*u; h=alpha.numerator//alpha.denominator
                theta=alpha-h
                if not theta: continue
                j0=l-h; C=abs(bernstein(l,u,j0))*v**j0*u**h
                D=bc(alpha-1,l); delta=abs(D)/C
                assert delta==theta*(1-theta)/((l+1)*u*v*comb(l,h)*u**h*v**j0)
                assert 0<delta<=1
                s=F(l*(l+1),2*a)/min(u,v)
                assert s<delta
                assert (-1)**j0*singleton(a,l,u)>0
                margins+=1
        for r in range(1,m+1):
            tail=(1,)*(m-r)+(r,)
            for k in range(m+1):
                for aa in (None,a,2*a):
                    assert (-1)**(m-k)*scaled_value(aa,tail,k,m)>0
                    signs+=1
    print(f'PASS {identities} exact transfer/Bernstein/terminal identities; {margins} central margin tests; {signs} strict finite/limit grid signs',flush=True)
    if args.explore_diagonal:
        tested=0
        for m in range(1,args.explore_diagonal+1):
            for t in compositions(m):
                for k in range(m+1):
                    value=scaled_value(None,t,k,m)
                    if (-1)**(m-k)*value<=0:
                        print('FAIL exploratory general diagonal grid',t,k,m,value)
                        return
                    tested+=1
            print(f'Exploratory: all ordered tails of total size <= {m} passed ({tested} grid signs)',flush=True)


if __name__=='__main__':
    main()
