#!/usr/bin/env python3
"""Exact finite illustrations for sharp central prime TP rank.

The asymptotic theorem is analytic; this script does not infer a limit
from finite examples. All coefficients and pivots are exact integers.
"""
from math import isqrt
from fractions import Fraction as F


def primes(X, odd=False):
    a=bytearray(b'\x01')*(X+1)
    a[0:2]=b'\x00\x00'
    for p in range(2,isqrt(X)+1):
        if a[p]:
            a[p*p:X+1:p]=b'\x00'*(((X-p*p)//p)+1)
    return [p for p in range(3 if odd else 2,X+1) if a[p]]


def packed_coeffs(A):
    width=len(A)+1
    packed=1
    for a in A:
        packed += packed << (width*a)
    return packed,width


def ordinary(A):
    R=[1]
    for a in A:
        out=[0]*(len(R)+a)
        for i,v in enumerate(R):
            out[i]+=v
            out[i+a]+=v
        R=out
    return R


def centered(A,cap):
    dummy=sum(A)%2
    if dummy:
        A=A+[1]
    b,w=packed_coeffs(A)
    m=sum(A)//2
    mask=(1<<w)-1
    return [((b>>(w*(m+j)))&mask) if 0<=m+j<=sum(A) else 0
            for j in range(cap)],dummy


def first_nonpositive(a):
    n=len(a)
    M=[[a[abs(i-j)] for j in range(n)] for i in range(n)]
    prev=1
    for k in range(n):
        pivot=M[k][k]
        if pivot<=0:
            return k+1,(-1 if pivot<0 else 0)
        if k==n-1:
            break
        for i in range(k+1,n):
            for j in range(i,n):
                z=M[i][j]*pivot-M[i][k]*M[k][j]
                v,rem=divmod(z,prev)
                assert rem==0
                M[i][j]=M[j][i]=v
        for i in range(k+1,n):
            M[i][k]=M[k][i]=0
        prev=pivot
    return None,1


def det(M):
    M=[list(map(F,row)) for row in M]
    ans=F(1)
    n=len(M)
    for k in range(n):
        j=next((j for j in range(k,n) if M[j][k]),None)
        if j is None:
            return F(0)
        if j!=k:
            M[k],M[j]=M[j],M[k]
            ans=-ans
        pivot=M[k][k]
        ans*=pivot
        for i in range(k+1,n):
            v=M[i][k]/pivot
            for h in range(k+1,n):
                M[i][h]-=v*M[k][h]
            M[i][k]=0
    return ans


def exact_checks():
    n=0
    for X in range(3,30):
        for odd in (False,True):
            A=primes(X,odd)
            b,w=packed_coeffs(A)
            R=ordinary(A)
            assert R==[(b>>(w*i))&((1<<w)-1) for i in range(len(R))]
            a,_=centered(A,8)
            failure,sign=first_nonpositive(a)
            D=[det([[a[abs(i-j)] for j in range(r)] for i in range(r)]) for r in range(1,9)]
            expect=next((i+1 for i,x in enumerate(D) if x<=0),None)
            assert failure==expect
            assert sign==(1 if expect is None else (-1 if D[expect-1]<0 else 0))
            n+=1
    for r in range(1,16):
        E=[[int(h==j or h==j+1) for j in range(r)] for h in range(r+1)]
        for omit in range(r+1):
            assert det([row for h,row in enumerate(E) if h!=omit])==1
            n+=1
    # Insertion exponent identity after squaring removes the half power.
    for X in range(2,31):
        for N in range(1,X+1):
            for j in range(1,N+1):
                h2=F(j,16*N*X*X)
                assert 4*h2*(16*h2)**(2*j-2)==F(1,4*X**(4*j-2))*F(j,N)**(2*j-1)
                n+=1
    return n


if __name__=="__main__":
    print(f"SHARP_PRIME_RANK_142_ALGEBRA_PASS cases={exact_checks()}")
    for X in (50,100,200,400,800,1200):
        for odd in (False,True):
            A=primes(X,odd)
            a,dummy=centered(A,32)
            rank,sign=first_nonpositive(a)
            print(f"X={X} odd={odd} N={len(A)} dummy={dummy} first_nonpositive={rank} sign={sign} cap=32")
    print("SHARP_PRIME_RANK_142_PASS")
