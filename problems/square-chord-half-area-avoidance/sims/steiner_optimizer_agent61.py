"""Exact rational interval comparisons in the Steiner-centered theorem.

Depends only on the A61 symmetric optimizer interval certificate in the
same directory. The Fourier-energy and perimeter proofs are analytic.
"""
from fractions import Fraction as F
from math import isqrt
from symmetric_optimizer_agent61 import (
    GRID, Interval, as_i, floor_grid, ceil_grid, log_inv_interval,
    positive_series, solve_k, area_prob,
)

def power(x,n):
    x=as_i(x)
    assert n>=0
    y=Interval(1)
    for _ in range(n):
        y=y*x
    return y

def sqrt_i(x):
    x=as_i(x)
    assert x.lo>=0
    def down(q):
        return F(isqrt((q.numerator*GRID*GRID)//q.denominator), GRID)
    return Interval(down(x.lo), down(x.hi)+F(1,GRID))

def atan_q(x):
    assert 0<=x<=1
    # Alternating arctan series; even term count is a lower sum.
    N=64
    total=F(0); p=x
    for j in range(N):
        total += (-1)**j*p/(2*j+1)
        p *= x*x
    return Interval(floor_grid(total),ceil_grid(total+p/(2*N+1)))

def atan_i(x):
    x=as_i(x)
    return Interval(atan_q(x.lo).lo,atan_q(x.hi).hi)

def main():
    a0,a1=F(1948413297,10**10),F(1948413298,10**10)
    k0,k1=solve_k(a0),solve_k(a1)
    A0,_=area_prob(a0,k0); A1,_=area_prob(a1,k1)
    assert A0.lo>F(1,2)>A1.hi
    a=Interval(a0,a1); k=Interval(k1.lo,k0.hi)
    assert F(2228161585,10**10)<k.lo<=k.hi<F(2228161587,10**10)
    L=log_inv_interval(a)
    pi=16*atan_q(F(1,5))-4*atan_q(F(1,239))
    # Machin's identity follows from tan(4 atan(1/5)-atan(1/239))=1
    # and the angle being in (0,pi/2).
    v0=4*k/pi*(Interval(1)/a-a)
    Tc=k*(Interval(1)/a-1-L)
    Ts=k*(1-a+L)
    Tg=v0-k*(Interval(1)/a-1+L)
    Tsin4=2*v0*(F(1,2)-pi/8)-Tg
    Todd=v0/4
    assert v0.hi<F(1402,1000),v0.show()
    assert Tg.hi<F(117,1000),Tg.show()
    assert max(Tc.hi,Ts.hi,Tsin4.hi,Todd.hi)<F(557,1000)
    v4=4*k/pi*(Interval(1)/a-a-8*(pi/4-atan_i(a)))
    W2=4*k.square()/pi*(Interval(1)/(3*power(a,3))+Interval(3)/a-3*a-power(a,3)/3)
    # Positive coefficient for v4^2 after collecting terms.
    Cb=2*(F(1,15)-F(1,63))*v4.square()+(W2-v0.square())/63
    assert Cb.hi<F(3,100),Cb.show()
    # Candidate perimeter upper bound from degree-10 binomial polynomial.
    m=F(1,4)-k
    B=sqrt_i(a)/positive_series(m*L.square(),0)
    total=Interval(0); coeff=F(1)
    for j in range(6):
        p=F(4*j-1,2)
        M=k*power(a,2*j+1)/(2*j+1)+k*(p*B-power(a,2*j)*(p+k*a))/(p*p-m)
        if j==0:
            alternative=(1-B)/2
            assert M.lo<=alternative.hi and alternative.lo<=M.hi
        total += coeff*M
        coeff *= (F(1,2)-j)/(j+1)
    z=4*total/pi
    assert z.hi<F(3998,10000),z.show()
    x=(2+sqrt_i(2))/sqrt_i(2*pi)
    y=sqrt_i(2*pi)*F(3998,10000)
    X,Y=F(13621,10000),F(100215,100000)
    assert x.hi<X and y.hi<Y, (x.show(),y.show())
    R=(sqrt_i(X*X-1)+sqrt_i(Y*Y-1))/(X+Y)
    assert R.square().hi<F(176,1000),R.show()
    gap=F(443,1000)-(F(2402,1000)+F(3,100)/F(44,100))*F(176,1000)
    assert gap>0
    for name,value in [('v0',v0),('Tcos2',Tc),('Tsin2',Ts),
                       ('Tcos4',Tg),('Tsin4',Tsin4),('Todd',Todd),
                       ('C_upper',Cb),('mean_support_upper',z),
                       ('x_upper',x),('y_upper',y),('r2_upper',R.square())]:
        print(name,value.show(12))
    print("Strict normalized energy margin:",gap)
    print("Exact rational inequalities passed.")

if __name__=="__main__":
    main()
