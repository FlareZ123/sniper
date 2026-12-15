"""Exact necessary-degree census for e=3,4, q>30. No dependencies."""
from math import gcd, isqrt, factorial
from itertools import product

def divisors(n):
    assert n > 0
    low = [i for i in range(1, isqrt(n)+1) if n % i == 0]
    return sorted(set(low + [n//i for i in low]))

def isprime(n):
    return n >= 2 and all(n%i for i in range(2,isqrt(n)+1))

def integer_root(n,a):
    l,h=1,n+1
    while h-l>1:
        m=(l+h)//2
        if m**a<=n: l=m
        else: h=m
    return l

def simple_rows(e):
    out=set()
    for a in range(1,e+1):
        A,E=a//gcd(a,e),e//gcd(a,e)
        for b in range(1,5):
            for g in divisors(5**A-b**A):
                for h in range(1,g):
                    c=abs(5**A*(h-g)**E-b**A*h**E)
                    assert c>0
                    for w in divisors(c):
                        if w<=1 or g*(w-1)%h: continue
                        n=1+g*(w-1)//h
                        q=integer_root(n,a)
                        if (q>30 and q**a==n and isprime(q) and w<n
                            and gcd(w,n-1)==g and (5*q**e-b)%w==0):
                            out.add((e,a,b,q,w,g,h))
    return out

EXPECTED={(3,1,1,269,68,4,1),(3,1,1,541,136,4,1),
          (3,1,2,61,21,3,1),(3,1,2,31,21,3,2),
          (4,1,1,1613,404,4,1),(4,1,1,101,76,4,3)}
rows=simple_rows(3)|simple_rows(4)
assert rows==EXPECTED, (rows-EXPECTED,EXPECTED-rows)
for row in sorted(rows): print("SIMPLE",row)

def generic(e):
    U=[1]
    affine=1
    for a in range(1,e+1):
        affine*=5**(a//gcd(a,e))-1
        U.append(max([1,affine]+[U[i]*U[a-i] for i in range(1,a)]
                     +[factorial(k)*U[a//k]**k for k in range(2,a+1) if a%k==0]))
    return U[1:]
assert generic(3)==[4,96,384]
assert generic(4)==[4,32,1984,7936]
for e in (3,4):
    assert 56*generic(e)[-1] < 5*31**e-4
    print("GENERIC",e,generic(e))

def degree_sets(e,q,b):
    r=5*q**e-b
    V=[{1}]
    affine=1
    for a in range(1,e+1):
        affine*=gcd(r,q**a-1)
        S=set(divisors(gcd(r,affine)))
        S.update(w for E,A,B,Q,w,g,h in rows if (E,A,B,Q)==(e,a,b,q))
        for i in range(1,a):
            S.update(x*y for x in V[i] for y in V[a-i] if r%(x*y)==0)
        for k in range(2,a+1):
            if a%k: continue
            P={1}
            for _ in range(k):
                P={x*y for x in P for y in V[a//k] if r%(x*y)==0}
            S.update(nu*x for nu in divisors(factorial(k)) for x in P if r%(nu*x)==0)
        V.append({x for x in S if 0<x<q**a and r%x==0})
    return V
bounds={(3,31,2):21,(3,61,2):21,(3,269,1):408,(3,541,1):136,
        (4,101,1):76,(4,1613,1):404}
for (e,q,b),bound in sorted(bounds.items()):
    V=degree_sets(e,q,b)
    assert max(V[e])==bound
    assert 56*bound < 5*q**e-b
    print("EXCEPTION",e,q,b,sorted(V[e]),bound)
print("PASS: cubic and quartic prime-power arithmetic certificate")
