#!/usr/bin/env python3
"""Exact scalar closure for exponent p^2, 53 <= p < 1000.
All computations are integers. The analytic argument is in the manuscript.
"""
from math import isqrt


def need(m):
    return (m+1)**2//4+1


def ceil_div(a,b):
    return (a+b-1)//b


def clog(n,d=1):
    return (ceil_div(n,d)-1).bit_length()


SCALE=224

def energy_scaled(M,r,mhi):
    D=min(M-1,need(mhi)-1)
    return min(2*r*r*clog((M-1)**16),r*r*clog(((M-1)*D)**16,(M-D)**16))


def weights(r,A,n):
    u=ceil_div(5*A,SCALE*n)
    J=min((r-1)//2,isqrt(u-1))
    s2=J*(J+1)*(2*J+1)//6
    s4=J*(J+1)*(2*J+1)*(3*J*J+3*J-1)//30
    W=(2*J+1)*u*u-4*u*s2+2*s4
    V=SCALE*n*u-A
    assert V>0 and W>0
    return V*V,SCALE**2*W


def packed_energy(m,C):
    q,rem=divmod(m,C)
    z=(q-1)//2
    ss=z*(z+1)*(2*z+1)//3
    if q%2==0:ss+=(q//2)**2
    return C*ss+rem*((q+1)//2)**2


def min_energy_distinct_cosets(M,r,p,m):
    return packed_energy(m-p+2,M//(r*p))


def intervals(M):
    lo=isqrt(2*(M+1))-2
    while need(lo)<=(M+1)//2:lo+=1
    assert need(lo-1)<=(M+1)//2
    hi=isqrt(4*M-1)
    width=max(1,isqrt(M)//1000)
    for a in range(lo,hi+1,width):
        yield a,min(hi,a+width-1)


def prime(p):
    return all(p%i for i in range(2,isqrt(p)+1))


def check():
    failed=[]; counts=[0,0,0]; failures=[0,0,0]
    for p in range(53,1000,2):
        if not prime(p):continue
        for m,mhi in intervals(p**3):
            M=p**3
            for i,r in enumerate((p,p*p)):
                A=energy_scaled(M,r,mhi)
                x,y=weights(r,A,m)
                counts[i]+=1
                if r*p*x<=M*y*(m+4*p) and SCALE*min_energy_distinct_cosets(M,r,p,m)<=A:
                    failures[i]+=1
                    if len(failed)<30:failed.append((p,3,r,m,mhi,'collision'))
        M=p**4;h=p*p;r=p*p
        for m,mhi in intervals(M):
            A=energy_scaled(M,r,mhi)
            counts[2]+=1
            for t in range(1,65):
                s=(h-1)//(need(t)-1)+1
                B=2*t*s
                if (4*B>m if p<100 else 10*B>3*m):continue
                x,y=weights(r,A,m-B)
                if x>y*t*(m-B):break
            else:
                block=isqrt(4*(p-1)-1)+1
                B=block*(p+1)
                n=m-(p-2)-p*block
                if (4*B<=m if p<100 else 10*B<=3*m) and n>0 and SCALE*packed_energy(n,block-1)>A:
                    continue
                failures[2]+=1
                if len(failed)<30:failed.append((p,4,r,m,mhi,'batch'))
    print('intervals',counts,'failures',failures,'first failures',failed)
    assert failures==[0,0,0]
    print('PASS')

if __name__=='__main__':check()
