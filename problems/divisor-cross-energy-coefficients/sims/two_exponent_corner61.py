"""Exact rational constants for the complete two-exponent corner theorem.
No floating point. The proof of the all-order classification is analytic.
An optional proposed strict cubic witness for (2,19) is also certified
over the full torus by Bernstein subdivision.
"""
from fractions import Fraction as F
from math import comb
from heterogeneous_corners61 import add, scale, mul, chebs, prove_negative

PI_L, PI_U = F(157,50), F(22,7)

def arcsin_lo(x,J=4):
    c=F(1); s=x
    for j in range(1,J+1):
        c*=F((2*j-1)**2,2*j*(2*j+1))
        s+=c*x**(2*j+1)
    return s
def arcsin_hi(x,J=12):
    return arcsin_lo(x,J)+x**(2*J+3)/(1-x*x)
def sin_u(x):return x-x**3/6+x**5/120
def sin_l(x):return sin_u(x)-x**7/5040
def atan_u(x):return x-x**3/3+x**5/5

def checks():
    # Universal sufficient gap D<=16: tangent lower bound for
    # convex 16*arcsin_lo(t)-22*t+3.14 on [0,1].
    u=F(69,100)
    L=16*arcsin_lo(u)-22*u+PI_L
    slope=16*(1+u*u/2+3*u**4/8+5*u**6/16+35*u**8/128)-22
    assert min(L-slope*u,L+slope*(1-u))>F(1,10)
    # Radial error and midpoint bound for q*m>=38.
    y=PI_U/38
    assert PI_U**2/(2*(1-y*y/2)**2)<5
    assert F(17,10)**2<3
    x=F(17,50)
    assert x-x**3/3>PI_U*(F(1,3)+F(1,17))/4
    m0=F(1,2)+F(5,38**2)
    assert 1-m0*m0>F(86,100)**2
    assert (1+F(1,2)+F(10,38**2))**2<3
    # Uniform impossibility D>=18; and D=17 except m=2.
    for D,Q0,u,qm in [(18,72,F(7,10),38),(17,114,F(173,250),76)]:
        E=F(5,qm)/F(86,100)
        K=F(D-2,2)*PI_L
        a=F(D-2,2)*PI_U/(Q0-D)
        z=sin_u(a*u)/sin_l(a)
        assert 0<z<1
        zhi=arcsin_hi(z)
        assert a*u+zhi<PI_L/2
        upper=D*zhi-(K-E)*u
        assert upper<-PI_U,(D,upper)
        print(f"uniform D={D} exclusion: exact upper<-22/7",flush=True)
    # Exceptional (2,19) analytic baseline t=.389, D=17,Q=76.
    t=F(389,1000); D=17; Q=76
    assert 59*arcsin_lo(t)>F(15,2)*PI_U
    cv=(D+(D-Q)*t*t)/(t*(Q-2*D))
    assert -t<cv<1
    v=F(1053,1000); y=F(2837,10000)
    assert 1-v*v/2+v**4/24-v**6/720>cv
    assert t*t*(1-cv*cv)/(1+t*cv)**2<y*y
    assert D*v-Q*atan_u(y)>-PI_L
    print("PASS exact analytic scalar inequalities",flush=True)

def cubic_witness(n,a,b,c):
    # e=(2,n), W=T^n, lambda=T^(2n+2), T=w.
    T=chebs(3*n+2)
    A=add([1+b*b],scale(T[n],2*b))
    B=add([a*a+c*c],scale(T[n],2*a*c))
    X=[F(0)]
    for i in range(4):
        for j in range(2):
            v=F(comb(3,i))*a**(3-i)*c**i*b**j
            X=add(X,scale(T[abs((i-j)*n-2*(n+1))],v))
    return add(add(mul(B,B),scale(mul(A,B),18)),
               add(scale(mul(A,A),-27),scale(X,-8)))

if __name__=="__main__":
    checks()
    t=F(389,1000); eps=F(1,10**11)
    a,b,c=t+2000*eps,t,1+eps
    leaves,depth=prove_negative(cubic_witness(19,a,b,c))
    print("strict continuous (2,19) cubic certificate:",a,b,c,leaves,depth,flush=True)
