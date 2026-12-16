#!/usr/bin/env python3
"""Finite diagnostics for the analytic arithmetic theorems (not proof of exhaustiveness).
No floating point or external libraries. Run Python 3.
"""
from itertools import product
from math import gcd, lcm, prod
from collections import Counter
from fractions import Fraction

def primitive(x): return gcd(*x)==1

def det(M):
    a,b,c,d=M
    return a*d-b*c

def mul(M,N):
    a,b,c,d=M; e,f,g,h=N
    return (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)

def mat(q):
    x,t,r,s=q
    return x+s,r-t,r+t,x-s

def quad(M):
    a,b,c,d=M
    return a+d,c-b,c+b,a-d

def reduce(v):
    d=gcd(*v)
    return tuple(x//d for x in v),d

def rot_den_e(q):
    x,y,z,w=q;n=sum(t*t for t in q)
    nums=(x*x+y*y-z*z-w*w,2*(y*z-x*w),2*(y*w+x*z),2*(y*z+x*w),x*x-y*y+z*z-w*w,2*(z*w-x*y),2*(y*w-x*z),2*(z*w+x*y),x*x-y*y-z*z+w*w)
    return n//gcd(n,*nums)

def oddpart(n):
    n=abs(n)
    return n//(n&-n)

def rot_den_m(M):
    a,b,c,d=M; n=det(M)
    # Column numerators over 2*det, in the T,R,S order.
    nums=(a*a+b*b+c*c+d*d, c*c+d*d-a*a-b*b, 2*(b*d+a*c),d*d-c*c-a*a+b*b,a*a-b*b+d*d-c*c,2*(b*d-a*c),2*(a*b+c*d),2*(c*d-a*b),2*(a*d+b*c))
    return abs(2*n)//gcd(2*n,*nums)

def two_good(M):
    a,b,c,d=M;n=abs(det(M))
    if n%2: return (a%2,d%2,b%2,c%2) in ((1,1,0,0),(0,0,1,1))
    return n%4==2 and all(x%2 for x in M)

def check_quad():
    cnt=0
    for q in product(range(-7,8),repeat=4):
        if not primitive(q): continue
        n=sum(x*x for x in q)
        assert rot_den_e(q)==oddpart(n),q
        m,c=reduce(mat(q));assert c in (1,2)
        assert c==2 if (q[0]-q[3])%2==0 and (q[1]-q[2])%2==0 else c==1
        v,h=reduce(quad(m));assert v==q and h*c==2,(q,m,v,h,c)
        cnt+=1
    print('primitive quadruples checked',cnt)

def check_matrices():
    cnt=0
    for M in product(range(-7,8),repeat=4):
        if not primitive(M) or not det(M):continue
        de=rot_den_m(M)
        assert oddpart(de)==oddpart(det(M)),(M,de)
        assert (de%2==1)==two_good(M),(M,de)
        j=sum(x%2 for x in M);e=0 if j%2 else j//2
        k=vp(abs(det(M)),2)
        assert de==oddpart(det(M))*2**max(0,k+1-e)
        if det(M)%2==0 and two_good(M):
            W=(1,1,1,-1);V=mul(W,M)
            assert all(x%2==0 for x in V)
            V=tuple(x//2 for x in V);assert det(V)%2 and two_good(V),(M,V)
        q,h=reduce(quad(M));m,c=reduce(mat(q));assert m==M and h*c==2
        cnt+=1
    print('primitive matrices checked',cnt)

def primes(n):
    p=2
    while p*p<=n:
        if n%p==0:
            a=0
            while n%p==0:n//=p;a+=1
            yield p,a
        p+=1
    if n>1:yield n,1

def vp(n,p):
    a=0
    while n%p==0:n//=p;a+=1
    return a

def cyclic_lattices(n):
    # Column-Hermite normal forms [[a,b],[0,d]], ad=n, 0<=b<a.
    for a in range(1,n+1):
        if n%a:continue
        d=n//a
        for b in range(a):
            M=(a,b,0,d)
            if primitive(M):yield M

def check_distribution():
    cnt=0
    for e in range(1,81):
        L=list(cyclic_lattices(e));psi=prod(p**a+p**(a-1) for p,a in primes(e));assert len(L)==psi
        for d in range(1,61):
            M=(1,0,0,d)
            obs=Counter(gcd(*mul(M,N)) for N in L)
            for g in range(1,gcd(d,e)+1):
                if gcd(d,e)%g:continue
                pr=Fraction(1)
                for p,b in primes(e):
                    a=vp(d,p);k=vp(g,p);r=min(a,b)
                    def tail(i):return Fraction(1) if i==0 else Fraction(1,p**i+p**(i-1))
                    pr*=tail(k)-(tail(k+1) if k<r else 0)
                assert obs[g]==psi*pr,(d,e,g,obs[g],psi*pr)
            assert sum(obs.values())==psi
            cnt+=1
    print('exact cancellation distributions checked',cnt)

if __name__=='__main__':
    check_quad();check_matrices();check_distribution()
