#!/usr/bin/env python3
"""Exact diagnostics of fixed-marked-dimension q-transfer and lower-leading model.
No external dependencies. Proofs in the accompanying note; finite tests are diagnostics.
"""
from math import comb, factorial
from fractions import Fraction
from functools import lru_cache

@lru_cache(None)
def H(d,b,q):
    if b<0:return {}
    row={d:1}
    for h in range(d,d+b):
        new={}
        for v,a in row.items():
            for w,f in ((v,q**(2*v)-q**h),(v+1,q**v+q**(v+1)),(v+2,1)):
                new[w]=new.get(w,0)+a*f
        row=new
    return row

def Hrec(d,b,q,v):
    get=lambda d,b:H(d,b,q).get(v,0)
    a=(q**(2*d)-q**(b+d))*get(d,b)+(q**d+q**(d+1))*get(d+1,b)+get(d+2,b)
    if b:
        a+=(q**b-1)*(1+q)*(q**(2*d)*get(d+1,b-1)+q**d*get(d+2,b-1))
    if b>=2:
        a+=(q**b-1)*(q**(b-1)-1)*q**(2*d+1)*get(d+2,b-2)
    return a

@lru_cache(None)
def L(d,b,v):
    if b<0:return 0
    k=v-d
    if not 0<=k<=b:return 0
    z=b-k
    return factorial(b)*sum(comb(d,z-j)*comb(k,j)*2**(k-j) for j in range(k+1) if 0<=z-j<=d)//factorial(k)

@lru_cache(None)
def stirling(n,k):
    if n==0:return int(k==0)
    if not 0<k<=n:return 0
    return k*stirling(n-1,k)+stirling(n-1,k-1)

def smoothed_lead(h,l,s):
    n=l+s
    return sum(factorial(n+a)*stirling(h,n+a)*comb(l,a) for a in range(l+1))*comb(n,l)//factorial(n)

def main():
    checks=0
    for q in (1,2,3,5):
        for d in range(12):
            for b in range(10):
                for v in range(d,d+2*b+3):
                    assert H(d,b+1,q).get(v,0)==Hrec(d,b,q,v),(q,d,b,v)
                    checks+=1
    print('q-transfer exact integer evaluations',checks)
    checks=0
    for d in range(16):
        for b in range(12):
            for v in range(d,d+b+2):
                assert L(d,b+1,v)==(d-b)*L(d,b,v)+2*L(d+1,b,v)+2*b*L(d+1,b-1,v),(d,b,v)
                checks+=1
    print('leading matching transfer checks',checks)
    for u in range(1,12):
        for v in range((u+1)//2,u+1):
            z=u-v;s=2*v-u
            for B,C in ((1,1),(2,3),(4,-3),(1,0),(0,1)):
                actual=sum(comb(u,d)*C**d*B**(u-d)*L(d,u-d,v) for d in range(u+1))
                predicted=factorial(u)//(factorial(s)*factorial(z))*B**z*(B+C)**z*(C+2*B)**s
                assert actual==predicted,(u,v,B,C)
    print('homogeneous leading-layer compensation checks PASS')
    for n in range(3,13):
        a,b=(n-1,0),(0,n)
        det=lambda x,y:smoothed_lead(x,*a)*smoothed_lead(y,*b)-smoothed_lead(y,*a)*smoothed_lead(x,*b)
        assert det(n,n+1)==Fraction((n+1)*n*(n-1)*(26-9*n),24)<0
        assert det(n-1,n)>0
        print('ordinary smoothing obstruction n=',n,'signed lead=',det(n,n+1))
    print('PASS')

if __name__=='__main__':main()
