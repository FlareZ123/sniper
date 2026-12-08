#!/usr/bin/env python3
"""Exact polynomial certificates for n>=512, 4<=k<54, even two-deletion pair exclusion.

For fixed k and n mod 12, every signed margin below is a polynomial in
T=(n-n0)/12 of degree at most k+6. Nonnegative forward differences at
T=0 prove positivity on every nonnegative integer T (Newton basis).
"""
from math import comb, factorial
from functools import lru_cache

N0=512
K0=54
DEG=K0+5  # >= k+6 for 4 <= k < K0


def margins(n):
    N=n//2; v=n-2; den=v*(v-1)
    @lru_cache(None)
    def C(t,j):return comb(t,j) if 0<=j<=t else 0
    @lru_cache(None)
    def B(e,t,s):
        a=[0]*K0
        for l in range(min(n//e-t,(K0-1)//e)+1):a[e*l]=C(n//e-t,l)
        for _ in range(s):
            for i in range(1,len(a)):a[i]+=a[i-1]
        return a
    def b(e,t,s,m):return B(e,t,s)[m] if m>=0 else 0
    def pair(k,sigma,q,q4,typ):
        j=(k-2)//2; D=C(N-4,j); Dp=C(N-4,j-1)
        if sigma==-1:
            assert k%2==0
            L=n*(n-4)*C(N-3,j)
        elif k%2:
            L=2*n*(n-6)*D+4*n*Dp
        else:L=n*(n-4)*D-n*(n-12)*Dp
        err=n*n*(q4*b(4,2,2,k-4)+(n+k)*b(6,2,2,k-6))
        err+=4*n*(q4*b(4,1,3,k-3)+n*b(6,1,3,k-4)+b(6,1,4,k-2))
        if k%2:
            Qp=(-1)**j*(-4*D+4*Dp)
            Pp=(-1)**(j+1)*(-2*C(N-2,j+1))
            Qm=Pm=0
        else:
            Qp=(-1)**j*(D-6*Dp+C(N-4,j-2))
            Pp=(-1)**(j+1)*(C(N-2,j+1)-C(N-2,j))
            Qm=(-1)**j*C(N-2,j)
            Pm=(-1)**(j+1)*C(N-1,j+1)
        high=4*n*(den*b(3,0,4,k-2)+k*(k-1)*b(3,0,2,k))
        base=L*den-err*den-high
        # Instead of taking an absolute maximum, check all four polynomial margins.
        for i,z in enumerate([den*Qp-k*(k-1)*Pp,-den*Qm-k*(k-1)*Pm]):
            for sign in (-1,1):
                yield (typ,k,sigma,i,sign),base-4*(q-1)*sign*z
    def singleton(k):
        J=(k-1)//2;D=C(N-2,J);q4=2 if n%4==0 else 0
        L=(n-2)*D
        err=n*(q4*b(4,1,2,k-2)+n*b(6,1,2,k-3))+2*n*b(3,0,3,k-1)
        return L-err
    out={}
    for k in range(4,K0):
        types=[(n//4,n//4 if n%4==0 else 0,'h4+')]
        if n%3==0:types.append((n//3,0,'h3'))
        for q,q4,typ in types:
            for sigma in ((1,-1) if k%2==0 else (1,)):
                out.update(pair(k,sigma,q,q4,typ))
        if k%2:out[('q2-odd-singleton',k)]=singleton(k)
    return out


def certify():
    # Large-size arithmetic: C(R,8) >= (n/7)^8/8! > 100*n^3.
    assert N0>=462 and N0**5 > 100*7**8*factorial(8)
    assert all((k-2)//2-k//3>=8 for k in range(K0,K0+6))
    count=coeffs=0
    for nbase in range(N0,N0+12,2):
        values=[margins(nbase+12*t) for t in range(DEG+2)]
        keys=set(values[0]);assert all(set(v)==keys for v in values)
        for key in sorted(keys):
            a=[v[key] for v in values]
            assert a[0]>0,(nbase,key,'constant',a[0])
            for j in range(DEG+1):
                assert a[0]>=0,(nbase,key,'difference',j,a[0])
                coeffs+=1
                a=[y-x for x,y in zip(a,a[1:])]
            assert a==[0],(nbase,key,'degree bound',a)
            count+=1
        print(f'n mod 12={nbase%12}: {len(keys)} positive polynomial margins',flush=True)
    print(f'PASS {count} polynomial margins, {coeffs} nonnegative Newton coefficients; large-k arithmetic PASS')

if __name__=='__main__':certify()
