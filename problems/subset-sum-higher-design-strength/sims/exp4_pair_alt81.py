#!/usr/bin/env python3
"""Independent exponent-four moment margins; no singleton-classification input.
For n=512+4T, 4<=k<54, each margin is a polynomial in T of degree <=59.
The Newton coefficients below are exact integers, not extrapolated samples.
"""
from math import comb, factorial
from functools import lru_cache

N0, K0, DEG = 512, 54, 59

def C(n, j):
    return comb(n, j) if 0 <= j <= n else 0

def margins(n):
    N, v, M = n//2, n-2, n//4
    den = v*(v-1)
    @lru_cache(None)
    def b(t,s,m):
        if m < 0: return 0
        return sum(C(M-t,l)*C(m-4*l+s-1,s-1) for l in range(m//4+1))
    result = {}
    for k in range(4,K0):
        j=(k-2)//2
        D,Dp=C(N-4,j),C(N-4,j-1)
        signs=(1,-1) if k%2==0 else (1,)
        for sig in signs:
            if sig==-1: L=n*(n-4)*C(N-3,j)
            elif k%2: L=2*n*(n-6)*D+4*n*Dp
            else: L=n*(n-4)*D-n*(n-12)*Dp
            # h>=4: choose zeta(a)=eta(a), hence Delta=0; at most n/4 square roots.
            err=n*n*(M+2)*b(2,2,k-4)+4*n*(M*b(1,3,k-3)+b(1,4,k-2))
            result['h4+',k,sig]=L-err
            # h=2: eta is selected outside the square image; no eta high F.
            err=2*n*n*b(2,2,k-4)+4*n*b(1,4,k-2)
            # All higher order characters are order 4.
            high=4*n*(den*b(0,4,k-2)+k*(k-1)*b(0,2,k))
            base=den*(L-err)-high
            if k%2:
                Qp=(-1)**j*(-4*D+4*Dp)
                Pp=(-1)**j*2*C(N-2,j+1)
                Qm=Pm=0
            else:
                Qp=(-1)**j*(D-6*Dp+C(N-4,j-2))
                Pp=(-1)**j*(C(N-2,j)-C(N-2,j+1))
                Qm=(-1)**j*C(N-2,j)
                Pm=(-1)**(j+1)*C(N-1,j+1)
            for i,z in enumerate([den*Qp-k*(k-1)*Pp,-den*Qm-k*(k-1)*Pm]):
                for sign in (-1,1):
                    result['h2',k,sig,i,sign]=base-4*(N-1)*sign*z
    return result

def certify():
    assert 512**6>100*5**10*factorial(10)
    assert min((k-2)//2-k//4 for k in range(54,58))>=10
    vals=[margins(N0+4*t) for t in range(DEG+2)]
    assert all(v.keys()==vals[0].keys() for v in vals)
    count=0
    for key in vals[0]:
        a=[v[key] for v in vals]
        assert a[0]>0,(key,'constant',a[0])
        for i in range(DEG+1):
            assert a[0]>=0,(key,'coefficient',i,a[0])
            count+=1
            a=[y-x for x,y in zip(a,a[1:])]
        assert a==[0],(key,'degree bound',a)
    print(f'PASS {len(vals[0])} positive margins, {count} nonnegative Newton coefficients')

if __name__=='__main__': certify()
