"""Exact endpoint/valuation identity tests (not an asymptotic proof)."""
from math import isqrt, lcm
from functools import lru_cache

@lru_cache(None)
def divisors(m):
    out = []
    for a in range(1, isqrt(m)+1):
        if m % a == 0:
            out.append(a)
            if a*a != m:
                out.append(m//a)
    return out

@lru_cache(None)
def S(n):
    return sum(len(divisors(2**n-v*v)) for v in range(1,isqrt(2**n-1)+1,2))

def direct(n,k):
    return sum((a-v)%(2**k)==0 or (a+v)%(2**k)==0
               for v in range(1,isqrt(2**n-1)+1,2)
               for a in divisors(2**n-v*v))

@lru_cache(None)
def roots(c,z):
    return tuple(r for r in range(1,z+1) if (r*r-c)%z==0)

@lru_cache(None)
def A(e,z):
    X = isqrt(2**e-1)
    rset = {(r*pow(2,e//2,z)-1)%z+1 for r in roots(1+e%2,z)}
    return sum((X-r)//z+1 for r in rset if r<=X)

def correction(n,k):
    t = n-4*k+2
    if t<=0: return (0,0)
    E=C=0
    for z in range(1,isqrt(2**t-1)+1,2):
        J=(n+1-(z*z).bit_length()+1)//4
        E+=A(n-2*k,z)-A(n-2*J-2,z)
        C+=len(roots(1+n%2,z))*(2**(J-1)-2**(k-2))
    return E,C

def formula(n,k):
    B=2**(n//2) if n%2==0 and 2*k<=n else 0
    E,C=correction(n,k)
    assert E>=C
    return 2+B+4*sum(S(n-2*j) for j in range(k,(n-1)//2+1))-4*(E-C)

def diagonal_mod8(k,d):
    n=4*k+d
    E,C=correction(n,k)
    return (2+4*(n%2)-4*E)%8

if __name__=='__main__':
    cases=0
    for n in range(3,19):
        for k in range(2,n+1):
            assert direct(n,k)==formula(n,k),(n,k,direct(n,k),formula(n,k))
            cases+=1
        if n>=8:
            E,C=correction(n,2)
            assert S(n)%16==(2+4*(n%2)+8*(n//2)-4*(E-C))%16
    for d in range(-5,9):
        for k in range(4,17):
            if d%2==0:
                t=d+2
                M=lcm(*range(1,isqrt(2**t-1)+1,2)) if t>0 else 1
                p=1
                while pow(2,p,M)!=1%M: p+=1
                assert diagonal_mod8(k,d)==diagonal_mod8(k+p,d)
            elif d<=-3:
                assert diagonal_mod8(k,d)==6
    print(f'{cases} exact filtered counts, all mod-16 recurrences, and even/empty diagonal checks passed')
