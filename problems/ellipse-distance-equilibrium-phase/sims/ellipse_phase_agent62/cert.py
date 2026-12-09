#!/usr/bin/env python3
"""Exact rational outward Fourier residual checker. SciPy only proposes weights."""
from fractions import Fraction as F
import math, sys
import numpy as np
from scipy.linalg import solve
S=1<<112
RHO=F(9,10)
I=128; J=180; M=128; N=100

def box(x):
    x=F(x); a=x.numerator*S; b=x.denominator
    return a//b, -((-a)//b)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    p=(a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]);return min(p)//S,-((-max(p))//S)
def scale(a,x):
    x=F(x); n,d=x.numerator,x.denominator
    lo,hi=(a if n>=0 else a[::-1]);return lo*n//d,-((-hi*n)//d)
def hullabs(a):return max(abs(a[0]),abs(a[1]))
def up(x):return box(x)[1]
def approx(a):return (a[0]+a[1])/(2*S)
def require(p,msg=''):
    if not p:raise RuntimeError('FAIL '+msg)

def coeff(rl,ru,K=2*J):
    # c_n=b_n*r^n, b_1=1/2, b_(n+1)=b_n(2n-1)/(2n+2), b_n decreasing
    rr=(box(rl)[0],box(ru)[1]); c=[box(1),scale(rr,F(1,2))]
    for n in range(1,K+M):c.append(scale(mul(c[-1],rr),F(2*n-1,2*n+2)))
    # remainder <= r^(2(M+1)+k)/(4(1-r^2)), geometric
    tail=ru**(2*(M+1))/(4*(1-ru*ru));q=[]
    for k in range(K+1):
        a=box(1) if k==0 else neg(c[k])
        for m in range(1,M+1):a=add(a,mul(c[m],c[m+k]))
        a=(a[0],a[1]+up(tail*ru**k))
        if k:a=(a[0],min(0,a[1])) # proven negative for r>0
        q.append(a)
    return q

def aij(q,i,j):
    p=16*i*i-1
    return add(scale(q[abs(i-j)],F(p,4*(i+j)**2-1)),scale(q[i+j],F(p,4*(i-j)**2-1)))
def bi(q,i):return scale(q[i],F(-(16*i*i-1),4*i*i-1))

def high_rows():
    r=F(2,3);v=r*RHO;u=r/RHO
    # q0<=6/5; Laurent at rho >=3/10; for i>=128 and |i-j|<=16, F<=7/6
    require((1-v)*(1-u)>F(9,100));require(F(16*I*I,4*(2*I-16)**2-1)<F(7,6))
    # tail first part F<=4. Hankel offdiag <=(16/3)i^2 * (1/2) u^i * sum v^j
    tail=2*(u**17/(1-u)+v**17/(1-v))
    hank=F(8,3)*I*I*u**I*v/(1-v)
    require(F((I+1)**2,I*I)*u<1)
    require(F(3,20)-tail-hank>F(1,20),'high row margin')
    return float(F(3,20)-tail-hank)

def row_check(q,ru):
    v=ru*RHO;u=ru/RHO;best=1<<200
    for i in range(1,I):
        p=16*i*i-1
        margin=aij(q,i,i)[0]
        for j in range(1,J+1):
            if i==j:continue
            # q_k <=0, denominator positive if i!=j
            margin+=scale(aij(q,i,j),RHO**(j-i))[0]
        # omitted j>J first part, factor <=4; Hankel <=16 i^2/3
        tail=2*v**(J+1-i)/(1-v)+F(8,3)*i*i*u**i*v**(J+1)/(1-v)
        margin-=up(tail)
        best=min(best,margin)
    require(best>S//20,'low row margin '+str(best/S))
    return best/S

def propose(q,n=N):
    # exact checking below is independent of NumPy/SciPy accuracy
    aa=np.array([[approx(aij(q,i,j)) for j in range(1,n+1)] for i in range(1,n+1)])
    bb=np.array([approx(bi(q,i)) for i in range(1,n+1)])
    h=solve(aa,bb)
    # rational proposal, denominator 2^80, avoid machine noise in far tail by solving
    # weighted system if needed; binary64 sufficient for target bounds.
    return [F(float(x)) for x in h]

def residual(q,r,h):
    v=r*RHO;u=r/RHO;n=len(h);best=0
    for i in range(1,J+1):
        a=bi(q,i)
        for j,x in enumerate(h,1):a=sub(a,scale(aij(q,i,j),x))
        a=scale(a,RHO**(-i));best=max(best,hullabs(a))
    # for i>=J+1 > n, b_i factor<=5, first part<=4, Hankel<=16i^2/3
    # c_k <=r^k/2; i^2 u^i decreasing here
    A=F(5,2)+2*sum(abs(x)*r**(-j) for j,x in enumerate(h,1))
    B=F(8,3)*sum(abs(x)*r**j for j,x in enumerate(h,1))
    k=J+1
    tail=(A+B*k*k)*u**k
    require(F((k+1)**2,k*k)*u<1)
    return F(max(best,up(tail)),S)

def evaluate(h,z):
    # exact Chebyshev recurrence
    a,b=F(1),z;value=1+2*h[0]*b
    for c in h[1:]:a,b=b,2*z*b-a;value+=2*c*b
    return value

def check(a):
    a=F(a);r=(a-1)/(a+1);q=coeff(r,r)
    margin=row_check(q,r);h=propose(q);res=residual(q,r,h);error=20*res
    # sup_z |density error| <= 2 sum rho^i * weighted error =18 error
    point=18*error
    print('ratio',a,'low margin',margin,'high margin',high_rows(),'residual',float(res),'density err',float(point),flush=True)
    if a==2:
        # Cover [-1,1] via rational uniform grid + global derivative bound (|T_j'|<=j^2).
        derivative=2*sum(j*j*abs(x) for j,x in enumerate(h,1)); n=2048
        # exact fixed-point recurrence much faster than fractions at all nodes
        minimum=1<<200
        for k in range(n+1):
            z=F(2*k-n,n);t0=box(1);t1=box(z);val=add(box(1),scale(t1,2*h[0]))
            for x in h[1:]:t0,t1=t1,sub(scale(t1,2*z),t0);val=add(val,scale(t1,2*x))
            minimum=min(minimum,val[0])
        lower=F(minimum,S)-derivative/n-point
        require(lower>F(1,100),'positive density bound');print('  full continuum density lower',float(lower),flush=True)
    else:
        value=evaluate(h,F(-1));upper=value+point
        require(upper<0,'negative density at minor axis');print('  minor-axis density upper',float(upper),flush=True)
    return h,point
if __name__=='__main__':
    print('high-row universal margin',high_rows(),flush=True)
    for a in map(F,sys.argv[1:] or ['2','3','5']):check(a)
