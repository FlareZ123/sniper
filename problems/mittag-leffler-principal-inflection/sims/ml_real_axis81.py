"""Diagnostics for the all-real-beta negative-axis cut/curvature algorithm.
The manuscript proves the count and multiplicity bounds; this script is not interval arithmetic.
Dependencies: scipy==1.15.3, mpmath==1.3.0.
"""
from math import sin, cos, pi, exp, log, gamma
import mpmath as mp
from scipy.integrate import quad
from scipy.optimize import brentq


def cut(alpha,beta,t,n=0):
    s=sin(pi*beta) if beta!=int(beta) else 0.
    v=sin(pi*(alpha-beta))
    p=alpha-beta+1+n
    def fn(y):
        x=(y/t)**alpha
        return exp(-y)*y**(p-1)*(s*x-v)/(1+2*cos(pi*alpha)*x+x*x)
    return quad(fn,0,100,epsabs=1e-10,epsrel=1e-10,limit=250)[0]/(pi*t**p)*(-1)**n


def pole(alpha,beta,t,n=0):
    theta=pi/alpha
    return 2/alpha*exp(t*cos(theta))*cos(t*sin(theta)+(1-beta+n)*theta)


def f(alpha,beta,t): return pole(alpha,beta,t)+cut(alpha,beta,t)


def representation():
    with mp.workdps(55):
        for alpha in (1.3,1.7):
            for beta in (-4.,-3.4,-2.2,-1.,-.7,.3,1.,1.4,2.,alpha+.65):
                for t in (.8,2.4):
                    a,b,x=map(mp.mpf,map(str,(alpha,beta,t)))
                    val=mp.fsum((-1)**k*mp.rgamma(a*k+b)*x**(a*k+b-1) for k in range(160))
                    assert abs(float(val)-f(alpha,beta,t))<1e-7*max(1,abs(float(val)))
        print('40 original-series / pole-cut comparisons PASS')


def curvature(alpha,beta,t):
    a=-cos(pi/alpha)
    return cut(alpha,beta,t,2)+2*a*cut(alpha,beta,t,1)+cut(alpha,beta,t)


def V(alpha,beta,t):
    return pole(alpha,beta,t)*cut(alpha,beta,t,1)-pole(alpha,beta,t,1)*cut(alpha,beta,t)


def signed_count(alpha,beta):
    # Finite diagnostic window [0.1,50]; manuscript gives exact general cutoff.
    a=-cos(pi/alpha);b=sin(pi/alpha);phase=(1-beta)*pi/alpha
    lo,hi=.1,50.
    x2=None
    if curvature(alpha,beta,lo)*curvature(alpha,beta,hi)<0:
        x2=brentq(lambda t:curvature(alpha,beta,t),lo,hi)
    ends=[lo]+[(pi/2+k*pi-phase)/b for k in range(-20,40) if lo<(pi/2+k*pi-phase)/b<hi]+[hi]
    ends=sorted(ends);roots=[]
    for l,r in zip(ends,ends[1:]):
        q=[l]+([x2] if x2 is not None and l<x2<r else [])+[r]
        v0=[]
        for u,w in zip(q,q[1:]):
            if V(alpha,beta,u)*V(alpha,beta,w)<0:
                v0.append(brentq(lambda t:V(alpha,beta,t),u,w))
        # Ordinary sample parameters avoid boundaries and tangencies.
        z=[l]+v0+[r]
        for u,w in zip(z,z[1:]):
            if f(alpha,beta,u)*f(alpha,beta,w)<0:
                roots.append(brentq(lambda t:f(alpha,beta,t),u,w))
    xs=[lo+i*(hi-lo)/1800 for i in range(1801)]
    vals=[f(alpha,beta,x) for x in xs]
    direct=[brentq(lambda t:f(alpha,beta,t),x,y) for x,y,u,v in zip(xs,xs[1:],vals,vals[1:]) if u*v<0]
    assert len(roots)==len(direct)
    assert all(abs(x-y)<1e-7 for x,y in zip(roots,direct))
    print('alpha,beta',alpha,beta,'curvature zero',x2,'roots in diagnostic window',len(roots))


def fixed_beta_asymptotics():
    for beta in (-2.,-1.3,1.,1.3,2.,2.7):
        for eta in (1e-3,1e-5,1e-7):
            alpha=2-eta;a=-cos(pi/alpha);p=alpha-beta+1
            T=abs(sin(pi*(alpha-beta))); A=2/alpha
            D=A*pi/(T*gamma(p));L=log(1/eta)
            y=brentq(lambda y:y-p*log(y)-log(D)+p*log(a),p,1000)
            t=y/a
            actual=log(A)-a*t-log(abs(cut(alpha,beta,t)))
            assert abs(actual)<.001
            p0=3-beta
            if beta==int(beta):
                q=p0+1; const=p0*log(4*q/pi)-log(gamma(p0))
            else:
                q=p0;const=p0*log(4*q/pi)+log(pi/(abs(sin(pi*beta))*gamma(p0)))
            residual=y-q*L-p0*log(L)-const
            print('fixed beta',beta,'eta',eta,'log-envelope residual',actual,'constant residual',residual)
            if eta<=1e-5: assert abs(residual)<1.5

if __name__=='__main__':
    representation()
    for alpha,beta in ((1.5,-2.3),(1.6,-1.15),(1.8,1.9),(1.9,-4.45),(1.7,.1)):
        signed_count(alpha,beta)
    fixed_beta_asymptotics()
    print('All diagnostics PASS (not exhaustive certification)')
