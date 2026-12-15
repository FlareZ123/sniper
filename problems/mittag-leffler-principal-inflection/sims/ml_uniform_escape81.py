"""Uniform logarithmic-rank and affine-path escape diagnostics.
Analytic proof supplies all completeness claims. mpmath==1.3.0.
"""
from fractions import Fraction
from math import factorial
import mpmath as mp


def first_variation_coefficients():
    for M in range(0,9):
        for B in (Fraction(-1,2),Fraction(0),Fraction(1,2),Fraction(1),Fraction(2)):
            for k in range(M):
                j=M-k
                p=(k+B)*(-1)**(M-1)*factorial(M-1-k)
                q=(-1)**M*(M+B-j)*factorial(j-1)
                assert p+q==0
            assert (M+B-(M+1))*factorial(M)==(B-1)*factorial(M)
            assert (M+B-(M+2))*factorial(M+1)==(B-2)*factorial(M+1)
    print('Exact affine first-variation cancellations PASS')


def test_path(M,B0,L):
    with mp.workdps(380):
        B=mp.mpf(B0);delta=mp.exp(-L)
        if B==1:
            p=M+2;K=mp.mpf(factorial(M+1));sig=1;h=2*p
        else:
            p=M+1;K=abs(B-1)*factorial(M);sig=1 if B<1 else -1
            h=(B-2)*(M+1)/(B-1)
        R=mp.findroot(lambda x:x-p*mp.log(x)-L+mp.log(K),L+p*mp.log(L))
        nmax=int(mp.ceil(R/mp.pi));rmax=3*R+20
        N=int(5*rmax+150)
        coef=[mp.rgamma(k+1-M+(k+B)*delta) for k in range(N+1)][::-1]
        f=lambda w:mp.polyval(coef,w)
        roots=[]
        for n in sorted(set((0,1,int(R/(2*mp.pi)),nmax))):
            theta=(2*n+(0 if sig==1 else 1))*mp.pi
            u=1-theta*1j/R
            pred=-R+1j*theta-p*mp.log(u)-(p*p*mp.log(u)-h)/(R*u)
            if theta==0: pred=pred.real
            g=lambda w:w**(p-M)*f(w)/(K*delta)
            w=mp.findroot(g,(pred,pred+mp.mpf('.001')),tol=mp.mpf('1e-70'))
            err=abs(w-pred)*R**2
            assert err<5000
            assert abs(w)>abs(roots[-1]) if roots else True
            roots.append(w)
            print('M,B,L,n',M,B0,L,n,'phase/R',mp.nstr(theta/R,5),'R^2 error',mp.nstr(err,6))
        if sig==1: assert abs(roots[0].imag)<mp.mpf('1e-60') and roots[0].real<0
        else: assert roots[0].imag>0
        if M and B==0:
            assert coef[-1]==0
            if M>=2:
                k=M-1;eps=delta**(mp.mpf(1)/k)
                a=-mp.mpf(factorial(k-1))**(mp.mpf(1)/k)
                x=mp.findroot(lambda x:f(eps*x)/(eps*x*delta),(a,a+.001),tol=mp.mpf('1e-65'))
                assert abs(x-a)<.05

if __name__=='__main__':
    first_variation_coefficients()
    for M,B in ((0,0),(0,2),(2,0),(2,.5),(2,1),(3,-.5),(3,2)):
        test_path(M,B,40)
    for M,B in ((2,1),(3,2)):
        test_path(M,B,80)
    print('All diagnostics PASS (not exhaustive numerical certification)')
