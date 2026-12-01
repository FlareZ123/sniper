#!/usr/bin/env python3
"""Exact rational ternary Hamming cut bound, using the C++ histogram."""
from fractions import Fraction as F
from math import comb,isqrt
from functools import lru_cache
hist={0:1,6:27,10:81,12:297,14:324,16:1701,18:3258,20:8748,22:22113,24:53244,26:138834,28:356562,30:893268,32:1949103,34:3880548,36:6591528,38:9914481,40:11950740,42:11925765,44:9122301,46:5788584,48:2906523,50:1173690,52:351540,54:75603}
assert sum(hist.values())==2**26

def sqrtup(x,scale=10**12):
    return F(isqrt((x.numerator*scale*scale+x.denominator-1)//x.denominator)+1,scale)

@lru_cache(None)
def bound(d,t):
    if d==3:return sum(F(c,1<<(t*k)) for k,c in hist.items())
    n=3**(d-1);D=2*(d-1);q=F(1,1<<t);p=q*q;a=q**D
    W=2*(bound(d-1,t)-1); W2=2*(bound(d-1,2*t)-1)
    X=W-2*n*a;Y=W2-2*n*a*a
    assert X>=0 and Y>=0
    z=1+3*p**n+F(3,2)*(2*n*a*(p+p**(n-1)+2*p**n)+X*(p*p+p**(n-2)+2*p**n))
    ss=a*a*(n*p+n*(n-1)*p*p+n*p**(n-1)+n*(n-1)*p**n+2*(n*p**n+n*(n-1)*p**(n-1)))
    def f(k):return k*p**k+(n-k)*p**(k+1)+k*p**n+(n-k)*p**(n-1)
    sr=a*X*max(f(k)+f(n-k) for k in range(2,n//2+1))
    rr=(X*(q*q+q**(n-2))/2)**2
    z+=3*(ss+sr+rr)
    Q=2*a*a*(n*(1+p**n)+n*(n-1)*(p*p+p**(n-2)))
    Q+=2*a*X*max(k*p**(k-1)+(n-k)*p**(k+1)+(n-k)*p**(n-k-1)+k*p**(n-k+1) for k in range(2,n//2+1))
    Q+=min(Y*sum(comb(n,j)*p**j for j in range(s+1))+X*X*p**(s+1) for s in range(6))
    z+=Q*sqrtup(Q)/2
    return z

if __name__=='__main__':
    n=27;D=6;m=n*D//2;p=F(1,64)
    L=1-n*p+(comb(n,2)+m)*p*p-(comb(n,3)+m*(n-2)+n*comb(D,2)+27)*p**3
    assert L-F(129,1000)>F(534,1000)
    z=bound(4,1)
    assert z<=F(1424898,10**6)<1+F(3,2)*F(3,4)**4
    a=F(1,256);mu=F(1,3)
    assert F(3,2)*(2*(F(1,4)+F(3,1024))+F(1,16)+F(3,1024))<F(7,8)
    assert 3*((F(1,2)+F(3,1024))*a+(F(1,16)+F(3,1024)+F(1,32)+F(1,512)+F(1,60))*mu)<F(1,8)
    assert (5+F(2,1024))*a+(F(1,8)+F(2,1024)+F(1,16)+F(1,4))*mu<F(1,5)
    assert F(1,1000)+F(7,8)+F(1,8)+F(1,30)<F(9,8)
    print('H3 reliability > 0.534; H4 cut sum <= 1.424898; all induction constants pass.')
