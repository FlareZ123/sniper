"""Exact rational replay of the analytic intervals in the nine-row theorem."""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, isqrt, prod

@lru_cache(None)
def J(a,t,r):
    return sum((F((-1)**(j+1)*comb(a,j)*prod(range(1,r)),
                  prod(j*(t-1)+k for k in range(1,r+1)))
                for j in range(1,a+1)), F(0))

@lru_cache(None)
def R(p,t,r):
    return max((p-s+1)*((r-s%r)*J(s//r,t,r)+(s%r)*J(s//r+1,t,r))
               for s in range(r,p+1))

@lru_cache(None)
def D(j,a):
    if a<=0:return 0
    if j<2:return 10**12
    return min(s*(s-1)//2*x*x+D(j//s,max(0,a-(s-1)*x))
               for s in range(2,j+1) for x in range(1,(a+s-2)//(s-1)+1))

@lru_cache(None)
def m(j,b):
    a=1
    while D(j,a)<=b:a+=1
    return a

def ff(p,b):
    S=max(6,isqrt(12*b+8)+1)
    return max(2*p,(p*S+2)//3,S+sum(max(2,m(j,b)) for j in range(4,p+1)))

def lower(p,q):
    return 3*q+min(ff(p,b)-b for b in range(q+1))

L9=[57,61,65,68,72,76,79,83,87,90,94,98,102,106,109,112,115,119,122,125,128,132,135,138,141,144,148,151,154,157,161,164,167,170,174,177]

def upper(p,q,r):
    return min((r*q+p*t+int(q*R(p,t,r)),t) for t in range(1,q+1))

if __name__=='__main__':
    for q in range(17,95):
        U,t=upper(9,q,2)
        L=L9[q-9] if q<=44 else max(L9[-1]+2*(q-44),lower(9,q))
        assert U<L,(q,U,L)
        print(q,L,U,t)
    print('All 78 inequalities passed; q>=95 uses previous Director theorem.')
