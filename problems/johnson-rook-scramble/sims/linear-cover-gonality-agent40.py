"""Exact rational certificate for the finite strip in linear-cover-gonality-agent40.md."""
from fractions import Fraction as F
from math import comb

def coefficient(k,n):
    assert k>=2 and n>=2*k
    l=n-k+1; N=comb(n,k); s=F(N,n-2)
    t=F(min(k,(l-1)//2),k)
    best=None
    for i in range(1,k):
        c=i*(i+1)
        z=F(1) if i==1 else 1+F(c,(k-i)*(l-i))
        t=(c*t+z)/(c-1)
        M=comb(k-1,i)*comb(l,i+1)
        if M>s:
            a=F(k,l)*t/(1-s/M)
            if best is None or a<best[0]: best=(a,i)
    assert best is not None
    return best

a=F(1)
for i in range(1,9):
    c=i*(i+1); a*=F(c,c-1)
assert a*F(9,8)<F(17,5)
assert sum((F(1,i) for i in range(1,63)),F(0))<8
assert F(12,7)+F(1,64)<F(16,9)
checks=0; worst=(F(0),0,0,0)
for k in range(2,64):
    for n in range(7*k,8*k):
        c,j=coefficient(k,n)
        assert c<1,(k,n,c,j)
        checks+=1
        worst=max(worst,(c,k,n,j))
assert checks==2015
for n in range(35,42):
    c,j=coefficient(6,n)
    assert c<1,(n,c,j)
print('finite strip:',checks,'exact passes; largest coefficient',float(worst[0]),'at',worst[1:])
print('rank-six extension: 7 exact passes')
