"""Diagnostics for positive-axis parity, order-two small roots and late lobe births.
Analytic proof supplies completeness and asymptotic statements; these are numerical checks.
Dependencies: mpmath==1.3.0, scipy==1.15.3.
"""
from math import factorial, pi, log, sin, cos, exp
import mpmath as mp
from scipy.integrate import quad
from scipy.optimize import brentq, minimize_scalar


def ml_series(alpha,M,w,N=180):
    return mp.fsum(mp.rgamma(alpha*(n+1)-M)*w**n for n in range(N))


def small_near_two():
    assert 2*factorial(6-4)/factorial(6-2)==1/6
    with mp.workdps(110):
        for M in range(2,13):
            k=M//2
            eta=mp.exp(-60); eps=eta**(mp.mpf(1)/k)
            alpha=2-eta
            a0=mp.mpf(factorial(M-2))**(mp.mpf(1)/k)
            if M%2: a0*=mp.exp(mp.pi*1j/k)
            coeff=[mp.rgamma(alpha*(n+1)-M)*eps**n/eta for n in range(70)]
            f=lambda x:mp.polyval(coeff[::-1],x)
            roots=[]
            for j in range(k):
                a=a0*mp.exp(2*mp.pi*1j*j/k)
                pred=a
                if k>=2:
                    r=mp.mpf(2)/((M-2)*(M-3))
                    g=mp.mpf(1)/(2 if M%2 else 6)
                    pred=a+(r-g)/k*eps*a*a
                    if M==6: pred=a+mp.mpf(7)/180*eps**2*a**3
                x=mp.findroot(f,(pred,pred+mp.mpf('.00001')),tol=mp.mpf('1e-70'))
                if k>=2:
                    order=3 if M==6 else 2
                    assert abs(x-pred)<1000*eps**order
                else: assert abs(x-a)<100*eps
                roots.append(x)
            if M==6:
                assert abs(roots[1])<abs(roots[0]) and abs(roots[2])<abs(roots[0])
            if M==4: assert abs(roots[1])<abs(roots[0])
            print('M',M,'k',k,'small roots checked',len(roots))


def logB_scaled(alpha,M,t,positive=False):
    eta=2-alpha; P=alpha+M+1
    sign=-1 if positive else 1
    val=quad(lambda y: exp(-y)*y**(P-1)/(1+sign*2*cos(pi*alpha)*(y/t)**alpha+(y/t)**(2*alpha)),0,100,epsabs=1e-10,epsrel=1e-11)[0]
    return log(sin(pi*eta)/pi)+log(val)-P*log(t)


def lobe(alpha,M,j,y):
    theta=pi/alpha; a=-cos(theta); b=sin(theta)
    t=(2*pi*j+(M+1)*(pi-theta)+y)/b
    return log(2/alpha)-a*t-logB_scaled(alpha,M,t)+log(cos(y))


def max_lobe(alpha,M,j):
    res=minimize_scalar(lambda y:-lobe(alpha,M,j,y),bounds=(-pi/2+1e-8,pi/2-1e-8),method='bounded',options={'xatol':1e-11})
    return -res.fun


def births():
    for M in (1,2,6):
        prev=0
        for j in (40,100,1000,5000):
            alpha=brentq(lambda alpha:max_lobe(alpha,M,j),1.75,2-1e-12,xtol=1e-14)
            assert alpha>prev; prev=alpha
            eta=2-alpha;q=M+4
            C=(M+2)*log(2)+(M+5)*log(pi)-log(q)-log(factorial(M+2))
            residual=pi*pi*j*eta/2-q*log(j)+log(log(j))-C
            print('birth M',M,'j',j,'eta',eta,'constant residual',residual)
            if j>=1000:
                assert abs(residual)<1
                for s in (-.2,.2):
                    v=max_lobe(alpha+s/j,M,j)
                    assert abs(v-pi*pi*s/2)<.3


def positive_parity():
    with mp.workdps(50):
        for alpha in (mp.mpf('1.2'),mp.mpf('1.5'),mp.mpf('1.9')):
            for M in range(1,9):
                assert mp.sign(ml_series(alpha,M,mp.mpf('1e-10')))==(-1)**(M+1)
                assert ml_series(alpha,M,mp.mpf('30'))>0
            print('positive-axis sign diagnostics at alpha',alpha)


if __name__=='__main__':
    small_near_two(); births(); positive_parity()
    print('All diagnostics PASS (not exhaustive numerical certification)')
