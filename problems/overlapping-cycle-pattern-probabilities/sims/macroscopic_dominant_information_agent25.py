"""Exact rational diagnostics for dominant-private critical information."""
from fractions import Fraction as F
from itertools import product
from math import comb, prod


def rising(x, n):
    return prod((x+j for j in range(n)), start=F(1))


def main():
    checks = [0, 0, 0]
    for lam, alpha, t, s in product(
            (F(0), F(1,5), F(1,2), F(1)),
            (F(1,7), F(1,2), F(1), F(3), F(5)),
            (F(0), F(1,11), F(2,7), F(1,3)),
            (1, 2, 3, 5, 11)):
        S=lam+alpha+t
        p=(lam/S,alpha/S,t/S)
        beta=(1-lam)/S
        hvar=s*beta*(1+beta)
        mean=F(0); projected=F(0); mass=F(0); wmean=F(0); w2=F(0)
        cov=-alpha*(1-lam)*t/S**2
        for j in range(s+1):
            for x in range(s-j+1):
                y=s-j-x
                weight=comb(s,j)*comb(s-j,x)*p[0]**j*p[1]**x*p[2]**y
                a0=j-s*p[0]; a1=x-s*p[1]; ay=y-s*p[2]
                A=a1-alpha*a0
                # Integrate the centered NB hidden count with E[V]=0, E[V^2]=hvar.
                pu=-S/((1+alpha)*s)*(A*ay-t/(1+alpha)*(A*(a0+a1)-alpha*hvar))
                w=-S/(1+alpha)*(A*ay/s-cov)
                mean+=weight*pu
                projected+=weight*(pu-w)
                mass+=weight; wmean+=weight*w; w2+=weight*w*w
        assert mass==1 and mean==0 and projected==0 and wmean==0
        checks[0]+=4
        a=[(i==1)-p[1]-alpha*((i==0)-p[0]) for i in range(3)]
        b=[(i==2)-p[2] for i in range(3)]
        va=sum(p[i]*a[i]**2 for i in range(3)); vb=sum(p[i]*b[i]**2 for i in range(3))
        cab=sum(p[i]*a[i]*b[i] for i in range(3))
        vab=sum(p[i]*a[i]**2*b[i]**2 for i in range(3))-cab**2
        assert cab==cov
        assert w2==(S/(1+alpha))**2*((1-F(1,s))*(va*vb+cab**2)+vab/s)
        checks[1]+=2
        # First-order-in-t coefficient of the asymptotic projected variance.
        S0=lam+alpha; p0=lam/S0; p1=alpha/S0
        va0=p0*(-p1-alpha*(1-p0))**2+p1*((1-p1)+alpha*p0)**2
        assert va0==(1+alpha)**2*alpha*lam/S0**2
        assert (S0/(1+alpha))**2*va0/S0==alpha*lam/S0
        checks[1]+=2
    for m in range(2,18):
        for l in range(1,m+1):
            for n in (0,1,3,7,13):
                # Beta-binomial marginal of the dominant Dirichlet-multinomial count.
                weights=[F(comb(n,x))*rising(l,x)*rising(m-l,n-x)/rising(m,n) for x in range(n+1)]
                mean=F(n*l,m)
                assert sum(weights)==1
                assert sum(x*w for x,w in enumerate(weights))==mean
                assert sum((x-mean)**2*w for x,w in enumerate(weights))==F(n*l*(m-l)*(m+n),m*m*(m+1))
                checks[2]+=3
    print('PASS',sum(checks),'exact identities; projection centering',checks[0],
          'observable information',checks[1],'dominant-count variance',checks[2])

if __name__=='__main__':
    main()
