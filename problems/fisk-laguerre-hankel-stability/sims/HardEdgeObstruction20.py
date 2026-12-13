"""Exact rational certificate: rank-three Laguerre instability at c=297/1000
for every N=n+1 >= 80. Requires Python 3 and SymPy. No floating-point
arithmetic is used in acceptance; the displayed decimal bounds are diagnostics.
"""
from fractions import Fraction as F
from math import factorial
from functools import reduce
from sympy.polys.rings import ring
from sympy import QQ


def derivative(p, d=1):
    for _ in range(d):
        p = [i*p[i] for i in range(1,len(p))] or [F(0)]
    return p


def absbound(p, r):
    return sum(abs(x)*r**i for i,x in enumerate(p))


def gaussian_eval(p, z):
    a = b = F(0)
    x,y = z
    for v in reversed(p):
        a,b = a*x-b*y+v,a*y+b*x
    return a,b


def l1(z):
    return abs(z[0])+abs(z[1])


def coeff(c,k):
    return F(1,factorial(k))/reduce(lambda a,j:a*(c+j),range(k),F(1))


def tail(c,M,r,d):
    """Bound the dth derivative tail after term M, for |z|<=r."""
    k=M+1
    a=coeff(c,k)*F(factorial(k),factorial(k-d))*r**(k-d)
    ratio=r/((k+1-d)*(c+k))
    assert ratio<1
    return a/(1-ratio)


def main():
    c=F(297,1000); M=14; N0=80; r=F(21,10); rho=F(6,5000)
    center=(F(1289,1000000),F(2025065,1000000))
    delta=rho+F(3,10*N0)
    assert center[0]>rho and l1(center)+delta<r
    R,z,h=ring('z,h',QQ)
    g=R.zero; p=R.one
    for k in range(M+1):
        g+=QQ(coeff(c,k))*z**k*p
        p*=1-k*h
    gp=g.diff(z); gpp=gp.diff(z); gppp=gpp.diff(z)
    Q=2*gpp*g*g+z*gppp*g*g-2*gp*gp*g-3*z*gp*gpp*g+2*z*gp*gp*gp
    H=max(k[1] for k in Q)
    assert H==38 and max(k[0] for k in Q)<3*M
    rows=[[F(str(Q.get((i,j),QQ.zero))) for i in range(3*M)] for j in range(H+1)]
    vals=[gaussian_eval(p,center) for p in rows]
    slopes=[gaussian_eval(derivative(p),center) for p in rows]
    curvs=[absbound(derivative(p,2),r) for p in rows]
    a=slopes[0]
    slope=max(abs(a[0]),abs(a[1]))
    # z0(h)=z0-(3/10)i h: compensate the first h derivative.
    resid=l1((vals[1][0]+F(3,10)*a[1],vals[1][1]-F(3,10)*a[0]))
    variation=sum((l1(vals[j])+delta*l1(slopes[j])+delta**2*curvs[j]/2)/N0**j
                  for j in range(2,H+1))
    q1var=delta*l1(slopes[1])+delta**2*curvs[1]/2
    cs=[coeff(c,k) for k in range(M+1)]
    E=[tail(c,M,r,d) for d in range(4)]
    B=[absbound(derivative(cs,d),r)+E[d] for d in range(4)]
    # Telescope each product of three factors in the numerator.
    terms=[(2,(2,0,0)),(r,(3,0,0)),(2,(1,1,0)),(3*r,(1,2,0)),(2*r,(1,1,1))]
    lip=sum(t*sum(E[d]*reduce(lambda x,e:x*B[e],(v for j,v in enumerate(ds) if j!=i),F(1))
                  for i,d in enumerate(ds)) for t,ds in terms)
    err=l1(vals[0])+delta**2*curvs[0]/2+(resid+q1var)/N0+variation+lip
    assert err<F(223,10000)       # 0.0223, rigorous upper bound
    assert slope*rho>F(255,10000) # 0.0255, rigorous lower bound
    print('PASS: all integers N >=',N0,'and the limit h=0')
    print('error < 0.0223 < 0.0255 < linear lower bound')
    print('diagnostic actual bounds:',float(err),float(slope*rho),float(lip))


if __name__=='__main__':
    main()
