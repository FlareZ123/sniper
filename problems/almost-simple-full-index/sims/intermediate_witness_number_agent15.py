#!/usr/bin/env python3
"""Arithmetic regression for the graph-free linear witness-number theorem.
No finite tests are premises of the analytic proof.
"""
from math import gcd, lcm

def prime_factors(n):
    p=2
    out=[]
    while p*p<=n:
        if n%p==0:
            out.append(p)
            while n%p==0:n//=p
        p+=1
    if n>1:out.append(n)
    return out

def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]

def ordmod(a,p):
    assert gcd(a,p)==1
    k=1;v=a%p
    while v!=1:k+=1;v=v*a%p
    return k

def affine_cycles(c,a,b):
    seen=set();lengths=[]
    for x in range(c):
        if x in seen:continue
        y=x;j=0
        while y not in seen:
            seen.add(y);j+=1;y=(a*y+b)%c
        assert y==x
        lengths.append(j)
    return lengths

def regular_orbit_regression(N=80):
    tests=0
    for c in range(1,N+1):
        for a in range(c):
            if gcd(a,c)!=1:continue
            for b in range(c):
                ls=affine_cycles(c,a,b)
                assert max(ls)==lcm(*ls),(c,a,b,ls)
                tests+=1
    print('affine permutations with a regular orbit:',tests)

def no_stabilizer(K,Q,t,I):
    N=K-1;I=set(I)
    for s in range(t):
        u=Q**s
        J={u*i%N for i in I}
        z=next(iter(J))
        for y in I:
            a=(y-z)%N
            if {(x+a)%N for x in J}==I:
                assert s==0 and a==0,(Q,t,I,s,a)

def split_regression():
    tests=0
    for Q in (2,3,4,5,7,8,9,11):
        for t in range(3,10):
            K=Q**t
            for n in range(3,t+1):
                d=gcd(n,K-1)
                for c in divisors(d):
                    if Q%2==0:
                        if n*(n-1)//2%d:raise AssertionError
                        targets=[0] if c==d else []
                    else:
                        targets=range(c) if n>=4 or c==1 else [0]
                    for target in targets:
                        delta=(target-n*(n-1)//2)%c
                        I=list(range(n-1))+[n-1+delta]
                        assert len(set(I))==n
                        assert sum(I)%c==target
                        no_stabilizer(K,Q,t,I);tests+=1
    print('determinant-adjusted split interval tests:',tests)

def missing_root_regression():
    tests=0
    for Q in (2,3,4,5,7,8,9,11,13,16,17):
        r=prime_factors(Q)[0]
        for m in range(2,31):
            q=Q**m
            for n in range(3,33):
                for p in prime_factors(n):
                    if (q-1)%p or (Q-1)%p==0:continue
                    e=ordmod(Q,p)
                    for ell in prime_factors(e):
                        l=1
                        while m%(l*ell)==0:l*=ell
                        K=Q**(m//l)
                        ee=ordmod(K,p)
                        assert ee>1 and gcd(l,p)==1
                        if ell==r:
                            A=l*((K**p-1)//(K-1))*K**(n-p)
                            B=q**(n-1)-1
                        else:
                            if (n-1)%ee:parts=[n-1,1]
                            elif ee>=3:parts=[n-2,2]
                            else:parts=[n-2,1,1]
                            assert sum(parts)==n
                            assert all(d%p and d%ee for d in parts)
                            tor=1
                            for d in parts:tor*=K**d-1
                            A=l*tor//(K-1)
                            B=((q**p-1)//(q-1))*q**(n-p)
                        assert gcd(A,B)==1,(Q,m,n,p,ell)
                        tests+=1
    print('missing-root exact coprime witness arithmetic:',tests)

def examples():
    q=64;n=3;K=8
    A=2*(K**3-1)//(K-1);B=q**2-1
    assert (A,B,gcd(A,B))==(146,4095,1)
    print('socle-infinite example: centralizers',A,B)
    q=25;n=6;K=5
    A=2*(K**5-1);B=((q**3-1)//(q-1))*q**3
    assert (A,B,gcd(A,B))==(6248,10171875,1)
    print('finite socle gap example:',A,B)
    Q=17;m=30;q=Q**m;K=Q**15;n=4;c=2;h=15
    assert gcd(h,q-1)>1 and gcd(h,((q**4-1)//(q-1))//c)>1
    assert gcd(h,K-1)==1
    A=2*(K-1)**3;B=q**3*h
    assert gcd(A,B)==1
    print('smooth twisted finite gap example: arithmetic PASS')

if __name__=='__main__':
    regular_orbit_regression()
    split_regression()
    missing_root_regression()
    examples()
