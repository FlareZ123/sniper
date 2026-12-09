from math import gcd,isqrt,prod
from bisect import bisect_right

def primes_to(n):
    a=bytearray(b'\1')*(n+1);a[:2]=b'\0\0'
    for p in range(2,isqrt(n)+1):
        if a[p]: a[p*p:n+1:p]=b'\0'*((n-p*p)//p+1)
    return [p for p,v in enumerate(a) if v]

def test(limit=2000):
    primes=primes_to(limit+1)
    m=2
    for k in range(2,limit+1):
        while (m//2)*(bisect_right(primes,m)-bisect_right(primes,m//2))<=k:
            m+=1
        factors=[]
        for p in primes:
            if p>k+1: break
            if p>m and k%(p-1)==0:
                t=k;d=p
                while t%p==0: t//=p;d*=p
                factors.append(d)
        D=prod(factors);g=0
        for b in range(2,m+1):g=gcd(g,b**k-1)
        assert g==D,(k,m,g,D)
    print('PASS',limit-1,'exponents; largest cutoff',m)
if __name__=='__main__':test()
