#!/usr/bin/env python3
"""Exact arithmetic certificate for the bounded second-layer residual.
No external libraries; prime tests by trial division; all roots exact.
"""
from math import isqrt

def prime(q):
    return q>=2 and all(q%d for d in range(2,isqrt(q)+1))

def divisors(n):
    for d in range(1,isqrt(n)+1):
        if n%d==0:
            yield d
            if d*d!=n: yield n//d

def f(a,t): return 3*a*a-(4*t+2)*a-1

def coeff(q,a,t):
    L=a-1+q*t
    A=2*a*(a-1)
    return A,-3*A-(q-1)*L*(q+2*a),2*A+(q-1)*L*(4*a+q*L)

def scalar(q,N,a,t):
    A,B,C=coeff(q,a,t);m=N*q*q
    return (A*m+B)*m+C

def admissible(q,N,a,t):
    if N<11 or N%2==0 or N%q==0 or not 1<=t<=(21 if N>=17 else 27):return False
    if not 2<=a<=q-2 or (a-1+q*t)%2:return False
    l=(a-1+q*t)//2
    k=q*l+a-1
    return (N*a-1)*(a-1)<q*t and k>=N*q and 2*k<=N*q**3-3

def small():
    raw=retained=disc=roots=0;bad=[]
    for q in range(7,1101,2):
        if not prime(q):continue
        for t in range(1,28):
            for a in range(2,q-1):
                raw+=1
                if (a-1+q*t)%2 or f(a,t)%q:continue
                retained+=1
                A,B,C=coeff(q,a,t);D=B*B-4*A*C
                if D<0:continue
                d=isqrt(D)
                if d*d!=D:continue
                disc+=1
                for num in set((-B+d,-B-d)):
                    if num%(2*A*q*q):continue
                    N=num//(2*A*q*q)
                    roots+=1
                    if admissible(q,N,a,t):
                        assert scalar(q,N,a,t)==0
                        bad.append((q,N,a,t))
    print('small q<=1100: raw, retained mod/parity, square discriminant, integer N:',raw,retained,disc,roots,'survivors:',bad)
    assert not bad
    assert (raw,retained,disc,roots)==(2494800,2334,0,0)
    return raw,retained,disc,roots

def large():
    profiles=divisor_tests=q_tests=0;bad=[]
    for N in range(11,64,2):
        for t in range(1,(21 if N>=17 else 27)+1):
            for s in range(1,8):
                if (2*N-1)*s>=6*t:continue
                profiles+=1
                C=(s+1)*(s+t)*(N+s*s+s*t)
                for a in divisors(C):
                    if a<2:continue
                    divisor_tests+=1
                    F=f(a,t)
                    if F%s:continue
                    q=F//s
                    if q<=1100 or q%2==0:continue
                    if not admissible(q,N,a,t):continue
                    q_tests+=1
                    # No primality test needed: exclude even this superset.
                    if scalar(q,N,a,t)==0:bad.append((q,N,a,t,s))
    print('large q>1100: profiles, positive digit divisors, retained q candidates:',profiles,divisor_tests,q_tests,'survivors:',bad)
    assert not bad
    assert (profiles,divisor_tests,q_tests)==(489,10947,1056)
    return profiles,divisor_tests,q_tests

if __name__=='__main__':
    small();large()
