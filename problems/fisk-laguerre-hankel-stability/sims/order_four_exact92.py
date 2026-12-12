"""Exact scalar and polynomial checks for the all-shift order-four proof.
Run next to order_three_sturm92.py (the order-three arithmetic certificate).
"""
from fractions import Fraction as Q
from math import comb, factorial
from order_three_sturm92 import flo, integrals, add, sub, mul, sc, D
S=10**6

def trim(p):
    p=p[:]
    while len(p)>1 and p[-1]==0:p.pop()
    return p

def divide_constant(p,k):
    assert all(v%k==0 for v in p)
    return trim([v//k for v in p])

def divide_monic(p,q):
    p=trim(p);q=trim(q);assert q[-1]==1 and len(p)>=len(q)
    z=[0]*(len(p)-len(q)+1)
    for i in reversed(range(len(z))):
        a=p[i+len(q)-1];z[i]=a
        for j,b in enumerate(q):p[i+j]-=a*b
    assert not any(p)
    return trim(z)

def lag(N):return [comb(N,k)*factorial(N+3)//factorial(k+3) for k in range(N+1)]
def reflected(p):return [(-1)**i*v for i,v in enumerate(p)]

def grids():
    count=0;worst=Q(100)
    for i in range(10,100):
        for k in range(35,53):
            v=0
            for j in range(40):
                b=(i+1)*(400+5*j*(k+1))
                if 10*b<=13*40000:
                    v+=min(flo(i*(100+j*k),10000),flo(b,40000))
            assert v*i*k > 670000000+56000*i*k,(i,k,v)
            worst=min(worst,Q(v,S)-Q(670,i*k)-Q(56,1000));count+=1
    print('c=4 Sturm boxes',count,'minimum rational margin',worst,float(worst))

def finite_density():
    for N in range(1,100):
        r=lag(N);R=mul(r,reflected(r));p=[(-1)**i*R[2*i] for i in range(N+1)]
        assert all(x>0 for x in p)
        V=add(mul(p,D(p)),[0]+sub(mul(p,D(D(p))),mul(D(p),D(p))))
        W=add(mul(p,V),sc([0]+sub(mul(p,D(V)),sc(mul(D(p),V),2)),2))
        assert W[0]>0 and all(x<=0 for x in W[1:]) and any(x<0 for x in W[1:]),N
    print('c=4 finite density cases N=1..99: PASS')

def finite_ratio():
    for N in range(1,51):
        r=lag(N);r2=mul(r,r);w=[0]+D(r)
        A=trim(sub(mul(D(w),r),mul(w,D(r))))
        B=divide_constant(sub(sc(mul(A,D(r)),2),mul(D(A),r)),2)
        C=divide_constant(sub(sc(mul(B,D(r)),3),mul(D(B),r)),3)
        F=divide_monic(sub(mul(add(r2,A),C),mul(B,B)),r2)
        E=mul(mul(A,F),mul(reflected(B),reflected(B)))
        re=[(-1)**i*E[2*i] for i in range((len(E)+1)//2)]
        assert all(a>0 for a in re),(N,[(i,a) for i,a in enumerate(re) if a<=0])
    print('c=4 finite ratio cases N=1..50: PASS, every real numerator coefficient positive')

def scalar():
    assert Q(71,2)**2 < 16**2*5
    assert Q(314,100)**2>Q(35,100)**2*80 and Q(22,7)**2<Q(53,100)**2*Q(71,2)
    assert Q(35,4)/Q(71,2)<Q(1,4)
    assert 1-Q(21,20)**2*Q(289,500)-Q(1,36)>Q(1,3)
    assert 1-Q(13,10)**2*Q(8000,408**2)-Q(1,4)>Q(16,25)
    assert Q(179,1000)/Q(7,4)-Q(67,1000)>Q(53,1000)*(Q(19,50)+Q(7,125))
    # bulk sector / bootstrap constants
    assert Q(7,6)**2*3>4
    assert Q(13,12)**4*3>4
    assert 1+Q(13,12)**2-Q(13,12)<Q(21,20)**2
    assert Q(16,3)*(Q(21,40)+Q(11,250))/(1-Q(11,250))<Q(13,4)
    assert Q(16,3)*(Q(21,40)+Q(13,1000))/(1-Q(13,1000))<3
    b=Q(21,40)+Q(3,250);den=1-Q(3,250)
    assert Q(133,9)*b/den+3*(Q(13,12)+Q(7,3)*b+Q(441,1600))/den<17
    U=Q(13,4)**4
    assert U+4<11**2 and U+16<Q(23,2)**2
    assert Q(13,4)**2*Q(23,2)<11**2+1  # sharpen below using exact squared bound
    assert Q(13,4)**4*(U+16)<11**4  # |D|/N<11
    assert (U+16)**2<12**2*(U+4)
    d1=Q(77,1000);d2=Q(104,1000);d3=Q(212,1000)
    assert 4*Q(13,4)/250+Q(70*22,250**2)<d1
    assert 4*Q(13,4)/250+Q(280,250**2)*Q(23,2)<d2
    assert 8*Q(13,4)/250+Q(560*12,250**2)<d3
    assert 2*(d1+d3+d1*d3)+2*d2+d2*d2<Q(83,100)
    assert Q(83,100)**2<Q(3,4) and d1<Q(1,4) and d2<Q(1,4)
    # sin(pi/12) > 1/4: (sqrt6-sqrt2)^2 > 1
    assert Q(7,4)**2>3
    # far field
    assert (4+Q(8,51))/Q(13,4)**2<Q(2,5)
    assert (1+Q(3,51))/Q(13,4)**4<Q(1,100)
    assert Q(2,5)<Q(41,100) and (1+Q(2,5))**2<2
    assert Q(1,100)*(1+(1+Q(2,5)**2)**2/Q(7,10))<Q(3,100)
    print('c=4 scalar bounds: PASS')

if __name__=='__main__':scalar();integrals();grids();finite_density();finite_ratio()
