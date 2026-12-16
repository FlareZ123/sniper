#!/usr/bin/env python3
"""Integer proof certificate for a signed lower polynomial for Pr(X=1).
The accompanying proof supplies the relative factorial-moment bound.
"""
from math import comb, factorial

def coeff(L, lam):
    fact=factorial(L)
    f=[]
    for i in range(L+1):
        a=0
        for j in range(L-i+1):
            den=factorial(i)*factorial(j)
            assert fact%den==0
            a+=fact//den*lam**j
        f.append((-1)**i*a)
    g=[0]*(2*L+1)
    for i,a in enumerate(f):
        for j,b in enumerate(f):
            for r in range(min(i,j)+1):
                g[i+j-r]+=a*b*comb(i,r)*comb(j,r)*factorial(r)
    c=[0]*(2*L+2)
    for j,a in enumerate(g):
        c[j]+=(1-j)*a
        c[j+1]-=a
    return c

def certify(s,m,L,B):
    # G <= Gnum / 2^Gexp, with floor(s/2) in the irrational exponent.
    Gexp=s+2
    Gnum=2**Gexp+2**(Gexp+1-s//2)+2**(Gexp+4-s)+1
    lam=2**(s-1); d=(m+s)//2; u=m//2; K=2*L+2
    assert (m+s)%2==0 and 2*K<=d<=m
    # R_k = 4*k*2^(2*k-u) <= 1/17, so 1/(1-R_k)<=17/16.
    assert u>=2*K and 68*K<=2**(u-2*K)
    assert B>=m and B>=d-2
    assert B>=u+2+(Gexp-2)*K
    c=coeff(L,lam)
    ideal=sum(a*lam**(j+1) for j,a in enumerate(c))
    err=0
    for k,a in enumerate(c,1):
        escaled=2**(B+2*k-d)+k*(k+1)*2**(B-m)+17*k*Gnum**k*2**(B-u-2-(Gexp-2)*k)
        err+=abs(a)*lam**k*escaled
    assert ideal>0
    assert ideal*2**B>err
    print(f'PASS s={s} m={m} L={L} K={K} G={Gnum}/2^{Gexp}; upper error < {100*err//(ideal*2**B)+1}% of ideal')
    return ideal,err

if __name__=='__main__':
    certify(5,327,21,512)
    certify(7,999,77,2048)
