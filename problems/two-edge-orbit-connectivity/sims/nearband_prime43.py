"""Exact arithmetic illustration of prime-nearband-rigidity-agent43.md."""
from math import isqrt
from collections import Counter

def sieve(n):
    a=bytearray(b'\x01')*(n+1)
    a[:2]=b'\x00\x00'
    for k in range(2,isqrt(n)+1):
        if a[k]:
            a[k*k:n+1:k]=b'\x00'*(((n-k*k)//k)+1)
    return [i for i in range(2,n+1) if a[i]]

P=sieve(isqrt(3*66000**2+4*66000+2))

def prime(n):
    if n<2:return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n%p==0:return n==p
    d=n-1;s=0
    while d%2==0:d//=2;s+=1
    # A witness proves compositeness; passing is NOT used as a proof of primality.
    for a in (2,325,9375,28178,450775,9780504,1795265022):
        x=pow(a%n,d,n)
        if a%n==0 or x in (1,n-1):continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1:break
        else:return False
    for p in P:
        if p*p>n:return True
        if n%p==0:return False
    assert P[-1]**2<=n< (P[-1]+1000)**2
    # Sieve reaches floor(sqrt(maximum possible n)); exhaustion is conclusive.
    return True

def best(p,h):
    pair=None
    while h>=2:
        q=3*h*h+4*h+2-p
        if q<0:break
        assert q%3==0
        g=q//3;d=isqrt(g)
        if d*d==g and (h+1-d)%2==0 and h+1-d>=2:
            pair=(h,d)
        h-=3
    assert pair
    return pair

def cases():
    result={}
    for h in range(65536,66001):
        if h%3!=2:continue
        dmax=isqrt(isqrt(h**3//256))
        for d in range((h+1)%2,dmax+1,2):
            p=3*h*h+4*h+2-3*d*d
            if not prime(p):continue
            h0,d0=best(p,h)
            assert h0>=512 and 256*d0**4<=h0**3
            u,v=h0+1-d0,h0+1+d0
            assert p==3*u*v-u-v+1 and u%2==v%2==0
            assert 8*u*v<3*(p+1)
            q=(h0,d0,u,v,2*u*v)
            assert p not in result or result[p]==q
            result[p]=q
    return result

if __name__=='__main__':
    result=cases()
    extra=[(p,)+v for p,v in sorted(result.items()) if v[1]**2>=6*v[0]-5]
    assert len(result)==11393 and len(extra)==4459
    assert extra[0]==(12882826909,65537,954,64584,66492,8588638656)
    print('Exact prime count',len(result),'outside prior window',len(extra))
    print('First five new cases',extra[:5])
    print('Last five new cases',extra[-5:])
    print('Prime range',min(result),max(result))
