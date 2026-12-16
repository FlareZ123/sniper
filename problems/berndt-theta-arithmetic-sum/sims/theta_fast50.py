#!/usr/bin/env python3
"""Independent exact floor-sum and parity/gcd checks. Standard library only."""
from math import gcd, isqrt

def floorsum(n,m,a,b=0):
    assert n>=0 and m>0 and a>=0 and b>=0
    total=0
    while True:
        qa,a=divmod(a,m)
        qb,b=divmod(b,m)
        total+=qa*n*(n-1)//2+qb*n
        y=a*n+b
        if y<m: return total
        n,b=divmod(y,m)
        m,a=a,m

def row(h,k):
    return 2*(floorsum(k,k,h+k)-2*floorsum(k,2*k,h+k))-(k-1)

def directrow(h,k):
    return sum(1 if (j+1+h*j//k)%2==0 else -1 for j in range(1,k))

def theta(k):
    return sum(row(h,k) for h in range(1,k))

def divs(n):
    return sorted({d for i in range(1,isqrt(n)+1) if n%i==0 for d in (i,n//i)})

def phi(n):
    return sum(gcd(i,n)==1 for i in range(1,n+1))

def q(b,n):
    r=n%(2*b)
    return 0 if r in (0,b) else (1 if r<b else -1)

def primitive_total(b):
    return sum(row(a,b) for a in range(1,b) if gcd(a,b)==1 and (a+b)%2)

def exact_decomposition(k):
    m=k
    while m%2==0: m//=2
    t=k//m
    gsum=sum((k//d)*phi(d) for d in divs(m))
    if t==1:
        assert (2*k-1-gsum)%2==0
        return (2*k-1-gsum)//2+sum(primitive_total(b) for b in divs(k) if b>1)
    assert gsum%2==0
    return k-1-gsum//2+sum(primitive_total(t*d) for d in divs(m))

def run_checks(limit=300):
    nr=nc=nl=0
    for k in range(1,limit+1):
        for h in range(1,k):
            v=row(h,k)
            assert v==directrow(h,k),(h,k,v)
            d=gcd(h,k); a=h//d; b=k//d
            u=1-d if (a+b)%2==0 else (1 if d%2==0 else row(a,b))
            assert v==u,(h,k,v,u)
            nr+=1
            if k%2==0 and gcd(h,k)==1:
                c=sum((-1 if j%2==0 else 1)*q(k,j)*q(k,h*j) for j in range(2*k))
                assert c==2*v,(h,k,c,v)
                nc+=1
                assert row(h+k,k)==-row(k-h,k),(h,k)
                nl+=1
        assert theta(k)==exact_decomposition(k),(k,theta(k),exact_decomposition(k))
    print(f'PASS: {limit} full moduli, {nr} literal rows and gcd reductions, {nc} even correlations, {nl} unit-lift reflections')

if __name__=='__main__':
    run_checks()
    for k in (2310,30030,60060,102102,153153,306306,510510,1021020,2042040):
        print(k,theta(k),flush=True)
