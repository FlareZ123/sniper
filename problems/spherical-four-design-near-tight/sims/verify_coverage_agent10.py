#!/usr/bin/env python3
"""Independent exact finite arithmetic for A87 corank-two dimension coverage.
Direct binomial Fourier coefficients in epsilon (not the r-product tail),
integer/rational majorization, and Bernstein sign inequalities for d=6.
No external libs or original checker import; analytic hypotheses in review.
"""
from fractions import Fraction as F
from math import comb,isqrt,gcd,prod
from functools import lru_cache

GRID=10**14


def require(c,msg):
    if not c:raise RuntimeError(msg)


def root_interval(x):
    require(x>=0,('negative radicand',x)); x=F(x)
    t=isqrt((x.numerator*GRID*GRID)//x.denominator)
    return F(t,GRID),F(t+1,GRID)


def ceilgrid(x):
    n=x.numerator*GRID;d=x.denominator
    return F(-(-n//d),GRID)


def parameters(d):
    N=d*(d+3)//2+2; h=d+3;b=d+2;e=F(4*b,d*h)
    require(0<e<1,('epsilon',d));a2=F(h,1-e)
    return N,b,h,e,a2


@lru_cache(None)
def fourier(d):
    # cos^k(theta)=2^-k sum_j C(k,j) exp(i(k-2j)theta).
    # Truncate directly in k, preserving every nonnegative coefficient.
    e=parameters(d)[3]; K=72; c=[F(0)]*(K+1)
    for k in range(K+1):
        factor=F(comb(2*k,k),8**k)*e**k
        for m in range(k%2,k+1,2):c[m]+=factor*comb(k,(k-m)//2)
    # Sum omitted full Fourier mass <= e^(K+1)/(1-e), since a_k<=1.
    return tuple(c),e**(K+1)/(1-e)


def majorant(d):
    N,b,h,e,a2=parameters(d); C,err=fourier(d);v=root_interval(1-e)[0]
    points=[(0,F(0))]; old=F(1);total=C[0];L=0
    while (2*L+1)*(d+1)<N:
        if L:total+=2*C[L]
        gamma=min(old,1-v*total)
        require(0<gamma<=1,('tail bound',d,L,gamma));old=gamma
        points.append(((2*L+1)*(d+1),N*(1-gamma)))
        L+=1
    points.append((N,F(N)))
    blocks=[]
    for (i,u),(j,w) in zip(points,points[1:]):
        blocks.append((j-i,w-u))
        while len(blocks)>=2 and blocks[-2][1]*blocks[-1][0]<blocks[-1][1]*blocks[-2][0]:
            c,z=blocks.pop();b,y=blocks.pop();blocks.append((b+c,y+z))
    require(sum(k for k,v in blocks)==N and sum(v for k,v in blocks)==N,'bad partition')
    return [(k,v/k) for k,v in blocks]


def rational_shift(d,a,q):
    N,b,h,e,a2=parameters(d);lo,hi=root_interval(a2)
    require(gcd(a,q)==1 and (q>1 or a>hi),('singularity',d,a,q))
    delta=max(abs(a-q*lo),abs(a-q*hi))
    factors=[(k,ceilgrid(delta+q*hi*v)) for k,v in majorant(d)]
    U=prod(f**k for k,f in factors)
    lower=2**(N-1) if a%2==q%2==1 else 1
    require(U<lower,('shift not excluded',d,a,q))


def quadratic_shift(d):
    N,b,h,e,a2=parameters(d);p,q=a2.numerator,a2.denominator
    require(q>1,('integer alpha squared',d))
    # Product t_i <= alpha^N product v_i; AMGM on lambda_i-alpha
    # yields determinant <= (3p)^N product v_i.
    U=prod(ceilgrid(3*p*v)**k for k,v in majorant(d))
    lower=2**(N-1) if p%2==q%2==1 else 1
    require(U<lower,('quadratic not excluded',d))


def row_bounds(d,paired):
    N,b,h,e,a2=parameters(d);C,err=fourier(d)
    shlo,shhi=root_interval(F(h));alo,ahi=root_interval(a2)
    muL=N*C[0]/shhi-ahi;muH=N*(C[0]+err)/shlo-alo
    if paired:
        # Even Fourier mass, excluding zero, exactly (f0+fpi)/2-C0.
        mass=(root_interval(1/(1-e))[1]+root_interval(1/(1+e))[1])/2-C[0]
    else:
        mass=root_interval(1/(1-e))[1]-C[0]-2*C[1]
    E=N*F(b,d)/shlo*mass
    return muL,muH,E


def poly_bernstein(p,a,b):
    # exact rational Bernstein degree four on a+bounds
    w=b-a
    q=[sum(p[k]*comb(k,j)*a**(k-j)*w**j for k in range(j,5)) for j in range(5)]
    return [sum(q[j]*F(comb(i,j),comb(4,j)) for j in range(i+1)) for i in range(5)]


def sign_test(p,a,b):
    stack=[(a,b)];n=0
    while stack:
        a,b=stack.pop();n+=1;c=poly_bernstein(p,a,b)
        if min(c)>=0:continue
        require(b-a>F(1,10**8),('sign inequality failed',a,b,c))
        m=(a+b)/2;stack.extend([(a,m),(m,b)])
    return n


def d6():
    N=29;coeflo=[F(x,100000) for x in (17004,174173,-67309,-59608,35481)]
    coefhi=[F(x,100000) for x in (44029,148530,-78808,-47977,35842)]
    require(F(638,1000)**2<F(11,27) and F(1262,1000)**2>F(43,27),'support')
    n=0
    for s,a,b in [(1,F(638,1000),F(1262,1000)),(-1,F(-1262,1000),F(-638,1000))]:
        p=[-x for x in coeflo];p[0]+=s;n+=sign_test(p,a,b)
        p=coefhi.copy();p[0]-=s;n+=sign_test(p,a,b)
    t=[F(1),F(0),F(1,6),F(0),F(1,16)]
    y=[sum(N*comb(k,j)*8**j*t[j]/3**k for j in range(k+1))-3**k for k in range(5)]
    low=sum(a*b for a,b in zip(coeflo,y));high=sum(a*b for a,b in zip(coefhi,y))
    require(4<low<=high<8 and 29*6%4 !=29*28%4,'d6 row parity')
    print('d6 PASS, Bernstein boxes',n,'sign sums',low,high)


def main():
    shifts={**{d:(5,1) for d in range(10,17)},18:(31,6),19:(21,4),20:(16,3),21:(27,5),22:(11,2),23:(95,17),24:(17,3),25:(23,4),26:(35,6),27:(71,12),28:(6,1),29:(79,13),30:(197,32),31:(399,64)}
    for d,(a,q) in shifts.items():rational_shift(d,a,q)
    for d in range(32,68):quadratic_shift(d)
    require(36*F(9,8)**2*F(5,2)**9<F(68)**3,'uniform threshold')
    print('determinant PASS:',len(shifts),'linear shifts, 36 quadratic shifts, uniform d>=68')
    for d,paired,lattice in [(8,False,9),(17,False,33),(9,True,11)]:
        L,H,E=row_bounds(d,paired);require(lattice<L<=H and H+E<lattice+2,('parity',d))
        print('row parity PASS d=',d)
    L,H,E=row_bounds(7,True)
    require(F(7846,1000)<L<=H<F(7847,1000) and E<F(984,1000),'d7 spectral bound')
    # let m=(s-8)/2, a=8-mu in [0.153,0.154], E0=0.984:
    # f=4m^2+(4a-2E0)m+a(a-E0)>=2.644*m^2-.128
    require(4*F(153,1000)-2*F(984,1000)==-F(1356,1000),'linear coefficient')
    require(4*F(154,1000)-2*F(984,1000)<0,'coefficient sign')
    require(F(154,1000)*(F(984,1000)-F(153,1000))<F(128,1000),'constant bound')
    require(2*2644>37*128,'integer square parity')
    print('d7 regularity PASS (integer square parity)')
    d6(); print('ALL d>=6 except d7 (handled by separate A107 certificate) PASS')

if __name__=='__main__':main()
