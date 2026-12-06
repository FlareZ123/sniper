#!/usr/bin/env python3
"""Exact coefficients and rigorous rational radius bracket for rooted block graphs."""
from fractions import Fraction as Q

def euler_next(a, f, n):
    # f=prod (1-x^i)^(-a_i); n f_n=sum_{k=1}^n b_k f_{n-k}.
    b=[0]+[sum(d*a[d] for d in range(1,k+1) if k%d==0) for k in range(1,n+1)]
    u=sum(b[k]*f[n-k] for k in range(1,n+1))
    assert u % n == 0
    return u//n

def counts(M):
    r=[0]; e=[1]; f=[1]; a=[0]
    for n in range(1,M+1):
        r.append(f[n-1]); e.append(euler_next(r,e,n))
        a.append(e[n]); f.append(euler_next(a,f,n))
    return r,e

# R(1/6)<=1/4, E(1/6)<=4/3 by ordered-tree domination.
# Thus coefficient bounds r_n<=6^n/4 and e_n<=4*6^n/3.
def correction(x, a, C, J):
    M=len(a)-1
    p=sum((Q(a[n],j)*x**(n*j) for j in range(2,J+1) for n in range(1,M+1)), Q(0))
    tail_n=C*(6*x*x)**(M+1)/((1-x)*(1-6*x*x))
    tail_j=C*6*x**(J+1)/((1-x)*(1-6*x**(J+1)))
    return p,p+tail_n+tail_j

def exp_interval(z, N=30):
    assert 0<=z<N+2
    # exact fractions at every step; keep the outer arguments short by rounding
    t=s=Q(1)
    for i in range(1,N+1):
        t=t*z/i; s+=t
    return s,s+t*z/(N+1)/(1-z/(N+2))

def outward(lo,hi,scale=10**22):
    return Q(lo*scale//1,scale), Q(-((-hi*scale)//1),scale)

def test(x,r,e,ylo,yhi):
    A0,A1=outward(*correction(x,r,Q(1,4),20))
    B0,B1=outward(*correction(x,e,Q(4,3),20))
    elo,ehi=outward(*exp_interval(ylo+A0))
    upper_at_lo=exp_interval(ylo+A1)[1]
    lower_at_hi=exp_interval(yhi+A0)[0]
    assert ylo*upper_at_lo<1<yhi*lower_at_hi
    # Fixed point test at midpoint, and upper bound for global maximum of P_x.
    y=(ylo+yhi)/2
    inner=outward(*exp_interval(y+A1))[1]
    lower_radius=x*exp_interval(inner-1+B1)[1]<=y
    upper_radius=x*exp_interval(elo-1+B0)[0]>yhi
    return lower_radius,upper_radius,(A0,A1),(B0,B1)

if __name__=='__main__':
    r,e=counts(30)
    assert r[:16]==[0,1,1,3,8,25,77,258,871,3049,10834,39207,143609,532193,1990163,7503471]
    print('rooted block graph counts through order 15:',r[1:16])
    # The following values and all decisions are exact rational numbers.
    x0=Q(2386856,10**7); x1=Q(2386857,10**7)
    t0=test(x0,r,e,Q(5541956786,10**10),Q(5541956789,10**10))
    t1=test(x1,r,e,Q(5541956661,10**10),Q(5541956664,10**10))
    assert t0[:2]==(True,False) and t1[:2]==(False,True)
    print('PASS: rigorous radius bracket',x0,x1)
    print('Growth constant lies between',1/x1,1/x0)
    print('Decimal display only:',float(1/x1),float(1/x0))
