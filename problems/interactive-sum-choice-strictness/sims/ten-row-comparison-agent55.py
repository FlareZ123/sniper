"""Exact comparison for the ten-row static theorem. Python 3 standard library."""
from fractions import Fraction as F
from functools import lru_cache as cache
from math import comb,isqrt,prod
import sys
@cache(None)
def J(a,t,r):
    return sum((F((-1)**(j+1)*comb(a,j)*prod(range(1,r)), prod(j*(t-1)+k for k in range(1,r+1))) for j in range(1,a+1)),F(0))
@cache(None)
def R(p,t,r):
    return max((p-s+1)*((r-s%r)*J(s//r,t,r)+(s%r)*J(s//r+1,t,r)) for s in range(r,p+1))
@cache(None)
def I(p,t,r):
    return max((p-s+1)*(1-(1-F(1,t))**(s//r))**(r-s%r)*(1-(1-F(1,t))**(s//r+1))**(s%r) for s in range(r,p+1))
@cache(None)
def D(j,a):
    if a<=0:return 0
    if j<2:return 10**12
    return min(s*(s-1)//2*x*x+D(j//s,max(0,a-(s-1)*x)) for s in range(2,j+1) for x in range(1,(a+s-2)//(s-1)+1))
@cache(None)
def m(j,b):
    a=1
    while D(j,a)<=b:a+=1
    return a
@cache(None)
def ff(p,b):
    S=max(6,isqrt(12*b+8)+1)
    return max(2*p,(p*S+2)//3,S+sum(max(2,m(j,b)) for j in range(4,p+1)))
def lower(p,q):
    return 3*q+min(ff(p,b)-b for b in range(q+1))
def upper(p,q):
    return min((r*q+p*t+int(q*R(p,t,r)),t,r) for t in range(1,20) for r in range(1,5))
L10=[65,69,72,76,80,83,87,91,95,99,103,107,111,114,117,120,122,126,128,131,134,137,139,142,145,148,151,153,156,159,162,164,167,170,173,176,178,181,183,186,189,191,194,196,199,201,204,206,209,212,214,217,219,222,224,227,230,232,235,237,240,242,245,247,250,252,255,257,260,262,264,267,269,272,274,276,279,281,284]
if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='goals':
        for q in range(10,89): print(upper(10,q)[0]+(5 if q<=25 else 1))
    else:
        if len(sys.argv)>1:
            with open(sys.argv[1]) as f:
                rows=[tuple(map(int,s.split()[:2])) for s in f if s.strip()]
            assert rows==list(zip(range(10,89),L10)),rows
        for q in range(21,601):
            l=L10[q-10] if q<=88 else lower(10,q)
            u,t,r=upper(10,q)
            assert u<l,(q,u,l,t,r)
        print('PASS: every q=21..600 is strict; analytic tail applies from 600.')
