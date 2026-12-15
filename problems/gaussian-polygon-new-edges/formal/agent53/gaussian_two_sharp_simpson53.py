#!/usr/bin/env python3
"""Independent smaller Simpson certificate for the sharp two-polygon bound.
Imports only the exact one-dimensional enclosure routine; all integration
nodes, signless tail reduction and sums differ from the rectangle checker.
"""
from fractions import Fraction as F
from math import comb,isqrt
from gaussian_two_sharp_agent53 import Q,R,PI_LO,ROOT_HI,ceildiv,mulup,arrays,constants

S=128


def derivative_bound(p,signs):
    B=[1,1,2,4,8]     # x^j exp(-x^2/2)
    E=[1,1,3,7,23]    # absolute derivatives of exp(-x^2/2)
    A=[1,F(1,2),F(1,2),F(3,2),F(7,2)] # derivatives of Phi or 1-Phi
    H=[1,1,3,15,105]  # derivatives of (1+t^2)^(-1/2), 0<=t<=1
    D=[1,0,0,0,0]
    for _ in range(p):
        D=[sum(comb(j,l)*D[j-l]*A[l] for l in range(j+1)) for j in range(5)]
    G=[sum(comb(j,l)*E[j-l]*D[l] for l in range(j+1)) for j in range(5)]
    mr=signs*sum(comb(4,j)*G[j]*G[4-j] for j in range(5))
    mt=signs*sum(comb(4,j)*H[4-j]*B[j]*G[j] for j in range(5))
    assert (mr+mt).denominator==1
    return int(mr+mt)


def interpolate(lo,hi,num,den,M):
    # Argument x=num/den, interpolation on mesh 1/S.
    i,rem=divmod(num*S,den)
    if rem==0:
        return lo[i],hi[i]
    err=ceildiv(Q*M,8*S*S)
    a=((den-rem)*lo[i]+rem*lo[i+1])//den-err
    b=ceildiv((den-rem)*hi[i]+rem*hi[i+1],den)+err
    return max(0,a),min(Q,b)


def powerup(x,p):
    return ceildiv(x**p,Q**(p-1))


def mesh(N,n,abs_only):
    assert N>0 and N%2==0
    el,eh,fl,fh,_=arrays(S)
    p=n-1
    sums=0
    def weight(i,lim):
        return 1 if i==0 or i==lim else 4 if i%2 else 2
    for i in range(R*N+1):
        _,e1=interpolate(el,eh,i,N,2)
        f1l,f1h=interpolate(fl,fh,i,N,1)
        x=powerup(f1h,p);xb=powerup(Q-f1l,p)
        for j in range(N+1):
            _,e2=interpolate(el,eh,i*j,N*N,2)
            f2l,f2h=interpolate(fl,fh,i*j,N*N,1)
            y=powerup(f2h,p);yb=powerup(Q-f2l,p)
            den=min(Q,isqrt((Q*N)**2//(N*N+j*j))+1)
            w=mulup(mulup(e1,e2),den)
            v=mulup(x+xb,y+yb) if abs_only else mulup(x,y)+mulup(xb,yb)
            sums+=weight(i,R*N)*weight(j,N)*mulup(w,v)
    der=derivative_bound(p,4 if abs_only else 2)
    t=4 if abs_only else 2
    integral=F(sums,Q*9*N*N)+F(R*der,180*N**4)+F(t*eh[-1],Q*R)
    upper=4*ROOT_HI/PI_LO*n*n*integral
    assert upper < F(227,100)
    print(f"n={n} abs={abs_only} N={N} sum={sums} derivatives={der} tail={eh[-1]} upper={ceildiv(upper.numerator*10**9,upper.denominator)}/1e9")
    return sums,der,eh[-1]

if __name__=='__main__':
    constants()
    mesh(24,3,False)
    mesh(24,4,False)
    mesh(32,5,True)
    print('PASS: n=3,4 and all n>=5 diagonal bounds below 227/100.')
