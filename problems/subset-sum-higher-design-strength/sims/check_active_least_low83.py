"""Exact diagnostics for the low-band identities and signed endpoints."""
from math import gcd, comb
from fractions import Fraction


def divisors(n):
    return [d for d in range(1, n+1) if n%d == 0]


def mu(n):
    s, p = 1, 2
    while p*p <= n:
        if n%p == 0:
            n //= p
            s = -s
            if n%p == 0:
                return 0
        p += 1
    return -s if n>1 else s


def raw(f,j,x,y,a):
    if j<=0:
        return 0
    d=gcd(a,f)
    L=f//d
    inv=pow(a//d,-1,L) if L>1 else 0
    ans=0
    for r in range(1,j+1):
        c=(x-r*y)%f
        if c%d==0:
            i=(c//d*inv)%L
            if i<=j-r:
                ans+=(j-r-i)//L+1
    return ans


def normalized_correction(n,k,x,y,a,p):
    ds=divisors(n)
    v=Fraction(0)
    for D in ds:
        if D%p==0 and D<k:
            for h in range(1,(k-1)//D+1):
                j=k-D*h
                v+=Fraction((-1)**h*comb(n//D,h),n)*sum(mu(D//f)*f*raw(f,j,x,y,a) for f in ds if D%f==0)
    return v


def claimed_correction(n,k,x,y,a,p):
    g=n//(2*p)
    s=(k-1)//p
    b=k-s*p
    P=lambda j: raw(p,j,x,y,a)
    Q=lambda j: raw(2*p,j,x,y,a)
    if s==0:
        return 0
    if s==1:
        return -P(b)
    if s==2:
        return -P(p+b)+g*P(b)-Q(b)
    assert s==3
    ans=-P(2*p+b)+g*P(p+b)-Q(p+b)-Fraction((2*g-1)*(g-1),3)*P(b)
    if p==3 and n%9==0:
        ans+=-raw(9,b,x,y,a)+Fraction(P(b),3)
    return ans


def main():
    cells=0
    for m in (45,63,75,105,135,175,189,245,275,315,385,525,693,735):
        n=2*m
        p=next(d for d in range(3,m+1,2) if m%d==0)
        pe=p
        while m%(pe*p)==0:
            pe*=p
        H=m//pe
        for a in divisors(m):
            if not (1<a<m and a%p):
                continue
            for k in range(4,min(4*p,m-3)+1,2):
                for x in range(min(n,2*p+5)):
                    for e in (0,1):
                        y=e
                        w=y+2*H
                        v=normalized_correction(n,k,x,y,a,p)-normalized_correction(n,k,x,w,a,p)
                        c=claimed_correction(n,k,x,y,a,p)-claimed_correction(n,k,x,w,a,p)
                        assert v==c,(m,a,k,x,y,w,v,c)
                        cells+=1
    endpoints=0
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        b=p-1
        T=b//2
        for x in (T,T+p):
            R=lambda u: raw(2*p,b,x,u if u%2==0 else u+p,1)-raw(2*p,b,x,u if u%2 else u+p,1)
            assert abs(R(0)-R(1))==2*((T+1)//2)
            endpoints+=1
        for b in range(1,p+1,2):
            for x in range(p):
                v=[raw(p,b,x,y,1) for y in range(p)]
                assert min(v)<max(v)
    print('exact p-layer identities',cells,'signed endpoints',endpoints,'PASS')


if __name__=='__main__':
    main()
