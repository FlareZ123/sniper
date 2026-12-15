#!/usr/bin/env python3
"""Exact finite checks of uniform quadratic-field pencil capacity."""
from fractions import Fraction as F
from itertools import product
from math import gcd,isqrt
from random import Random

def tau(n):
    return sum(1+(d*d!=n) for d in range(1,isqrt(n)+1) if n%d==0)

def square_class(n):
    assert n>0
    d=1;s=1;p=2
    while p*p<=n:
        e=0
        while n%p==0:
            n//=p;e+=1
        d*=p**(e%2);s*=p**(e//2)
        p+=1
    d*=n
    return d,s

def conic_checks():
    ds=[d for d in range(1,70) if square_class(d)[0]==d]
    count=0; solutions=0
    for D in ds:
        for n in range(1,72):
            xx={}
            for x in range(n):
                xx[x*x%n]=xx.get(x*x%n,0)+1
            r=sum(xx.get(D*y*y%n,0) for y in range(n))
            assert r<=n*tau(n)**3
            # Explicit direct comparison on smaller moduli.
            if n<=15:
                assert r==sum((x*x-D*y*y)%n==0 for x,y in product(range(n),repeat=2))
            count+=1;solutions+=r
    for A in range(1,301):
        for G in (1,2,7,30,100):
            assert sum(g*gcd(2*g,A) for g in range(1,G+1))<=2*G*G*tau(A)
    print("conic congruences",count,"residue solutions",solutions,"gcd sums",1500)

def floor_over_sqrt(t,D):
    if t>=0: return isqrt(t*t//D)
    return -isqrt(t*t//D)-1 # t nonzero, squarefree D>1

def ceil_over_sqrt(t,D):
    return -floor_over_sqrt(-t,D)

def root_ge_int(z,D,r):
    # z sqrt(D)>=r; exact signs and squares.
    if z>=0:
        return r<=0 or D*z*z>=r*r
    return r<0 and D*z*z<=r*r

def root_ge_rat(z,D,r):
    r=F(r)
    return root_ge_int(z*r.denominator,D,r.numerator)

def separation_checks():
    ds=[2,3,5,6,7,13,35,97,999983,2*999983,1000000007,2*1000000007]
    ntests=0
    for D in ds:
        assert square_class(D)[0]==D
        for g in (1,2,3,7,31,1000):
            for h in (1,2,3,9,25,100,1001,100000):
                q=floor_over_sqrt(2*g*h,D)
                z=q+int(16*g*g*h*h>=D*(2*q+1)**2)
                # Compare |2gh-z sqrt(D)| >=1/(6gh) exactly.
                t=F(1,6*g*h); center=2*g*h
                assert (root_ge_rat(z,D,center+t) or
                        root_ge_rat(-z,D,-center+t))
                ntests+=1
    rng=Random(311215)
    strips=0; pairs=0
    for _ in range(2500):
        D=rng.choice(ds);g=rng.randint(1,20);n=rng.randint(1,30)
        K=rng.randint(max(1,n//4),8*n);B=rng.randint(1,100)
        k0=rng.randrange(n);s0=rng.randrange(n)
        total=0
        for k in range(-K,K+1):
            if k%n!=k0: continue
            lo=ceil_over_sqrt(2*g*k-B,D)
            hi=floor_over_sqrt(2*g*k+B,D)
            count=max(0,(hi-s0)//n-((lo-1-s0)//n))
            total+=count
            if count:
                first=s0+((lo-s0+n-1)//n)*n
                last=first+(count-1)*n
                assert lo<=first<=last<=hi
                for s in (first,last):
                    assert root_ge_int(s,D,2*g*k-B)
                    assert root_ge_int(-s,D,-2*g*k-B)
        assert total<=100*(1+F(g*K*B,n*n))
        strips+=1;pairs+=total
    print("uniform separation inequalities",ntests,"strip residues",strips,"strip pairs",pairs)

def mul(x,y,D):
    a,b=x;c,d=y
    return (a*c+D*b*d,a*d+b*c)

def add(x,y):
    return (x[0]+y[0],x[1]+y[1])

def scale(t,x):
    return (t*x[0],t*x[1])

def key(C,v):
    a,b,c=v;u,t,w=C
    return (b*w-c*t,c*u-a*w,a*t-b*u)

def line_checks(Q,M):
    circles=[C for C in product(range(-Q,Q+1),repeat=3)
             if C[0]**2+C[1]**2>C[2]]
    points={}; field_set=set(); factors=0; lines=0; conjugates=0; ng=0; odd=0
    for v in product(range(-M,M+1),repeat=3):
        a,b,c=v
        if not (a or b) or gcd(gcd(abs(a),abs(b)),abs(c))!=1: continue
        if next(t for t in v if t)<0: continue
        g=gcd(abs(a),abs(b)); a0,b0=a//g,b//g
        A=a*a+b*b; A0=a0*a0+b0*b0
        r=b0*pow(a0,-1,A0)%A0 if A0>1 else 0
        assert gcd(g,c)==1 and (r*r+1)%A0==0
        if g>1: ng+=1
        if c%2: odd+=1
        by_triple={};by_line={}
        for C in circles:
            u,t,w=C
            J=a*u+b*t;K=-b*u+a*t;k=K//g
            Delta=4*K*K+4*c*J-4*A*w-c*c
            if Delta<=0 or isqrt(Delta)**2==Delta: continue
            D,s=square_class(Delta)
            assert D>1 and D*s*s==Delta
            if k<0:s=-s
            assert (D*s*s-(2*g*k+r*c)**2)%A0==0
            assert abs(D*s*s-4*g*g*k*k)<=20*Q*max(abs(a),abs(b),abs(c))*max(abs(a),abs(b))
            tr=(D,k,s);lk=key(C,v)
            assert by_triple.setdefault(tr,lk)==lk
            assert by_line.setdefault(lk,tr)==tr
            factors+=1;field_set.add(D)
            p0=(F(c*a-2*b*K,2*A),F(c*b+2*a*K,2*A))
            for sign in (-1,1):
                p=((p0[0],F(-sign*b*s,2*A)),(p0[1],F(sign*a*s,2*A)))
                x,y=p
                assert x[1] or y[1]
                assert add(scale(2*a,x),scale(2*b,y))==(c,0)
                eq=add(add(mul(x,x,D),mul(y,y,D)),add(scale(-2*u,x),scale(-2*t,y)))
                assert add(eq,(w,0))==(0,0)
                assert points.setdefault((D,p),v)==v
                conjugates+=1
        lines+=len(by_triple)
    assert ng and odd and factors and lines
    print("quadratic pencil checks",Q,M,"factorizations",factors,"lines",lines,
          "conjugate incidences",conjugates,"unique points",len(points),"fields",len(field_set),
          "nonprimitive horizontal",ng,"odd c",odd)

if __name__=="__main__":
    conic_checks()
    separation_checks()
    line_checks(3,3)
    line_checks(5,3)
    print("PASS exact uniform quadratic field lattice identities")
