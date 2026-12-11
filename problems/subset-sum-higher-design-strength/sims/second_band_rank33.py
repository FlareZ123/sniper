#!/usr/bin/env python3
"""Exact small and affine remainders for second-band projected-rank rigidity.
Requires one_layer_nonzero33.py in the same directory (Aff and no_common_zero).
All infinite profiles certified by stable comparisons and exact affine arithmetic.
"""
from math import gcd
from one_layer_nonzero33 import Aff, no_common_zero, prime


def count(p,lo,hi,D=1,z=0):
    if hi<lo:return 0
    result=(hi-z)//D-(lo-1-z)//D
    for a in range(1,4):
        u=a*p
        if lo<=u<=hi and u%D==z%D:result-=1
    return result


def endpoints(p,r,D,J,T):
    k=2*p+r
    c0=c1=0
    for a in range(4):
        s=T+a*p
        if s>k:continue
        c0+=count(p,1,k-s,D,(J-s)%D*pow(2,-1,D)%D)
        c1+=count(p,1,s,D,(J-s)%D)
    return c0,c1


def diags(p,r,J,T):
    k=2*p+r
    c2=cm=0
    for a in range(7):
        s=T+a*p
        if s%3==J:
            c2+=count(p,max(1,s-k),s//2)
    for a in range(-4,4):
        s=T+a*p
        if s%3==J:
            cm+=count(p,max(1,-s),(k-s)//2)
    return c2,cm


def raw(p,r,D,J,T,l,x):
    k=2*p+r
    return sum((i*l+j-J)%D==0 for i in range(1,k+1) if i%p
               for j in range((T-i*x)%p,k-i+1,p))


def raw_zero_direction(p,r,D,J,l,u):
    k=2*p+r
    return sum(max(0,(k-i-(J-i*l)%D)//D+1) for i in range(u,k+1,p))


def finite():
    n=nzero=checks=0
    for p in range(5,41,2):
        if not prime(p):continue
        for D in (3,5):
            if p==D:continue
            for r in range(1,p+1):
                for J in range(D):
                    for T in range(p):
                        n+=1
                        vals=endpoints(p,r,D,J,T)
                        assert vals==tuple(raw(p,r,D,J,T,2,x) for x in (0,1))
                        checks+=2
                        if any(v%p for v in vals):continue
                        assert any(raw(p,r,D,J,T,l,x)%p for l in range(2,D) for x in range(p)),(p,r,D,J,T)
                    nzero+=1
                    assert any(raw_zero_direction(p,r,D,J,l,u)%p for l in range(2,D) for u in range(1,p)),(p,r,D,J)
    # For p>=41 only D=3 and the two bounded offset families remain.
    for p in range(41,257,2):
        if not prime(p):continue
        for r,T in offsets(p):
            for J in range(3):
                n+=1
                e=endpoints(p,r,3,J,T)
                if e!=(p,p):continue
                ds=diags(p,r,J,T)
                assert ds==tuple(raw(p,r,3,J,T,2,x) for x in (2,-1)),(p,r,J,T,ds)
                checks+=2
                assert any(v%p for v in ds),(p,r,J,T,ds)
    # Verify the claimed uniform small-p D>=7 bound (monotonic in D).
    for p in range(5,41,2):
        if not prime(p):continue
        u=1<<((p-1).bit_length()-1)
        assert sum((3*p-u-a*p+7)//7 for a in range(3))<p,(p,u)
    print('finite nonzero-direction profiles, zero-direction profiles, direct formula checks:',n,nzero,checks)


def offsets(p):
    for r in range(1,10):
        for T in range(r+1):yield r,T
    for s in range(1,15):
        for t in range(1,s):yield p-s,p-t


def affine():
    n=0
    for p0 in range(257,269,2):
        if gcd(p0,6)!=1:continue
        p=Aff(12,p0)
        for r,T in offsets(p):
            for J in range(3):
                e=endpoints(p,r,3,J,T)
                d=diags(p,r,J,T)
                for a in (0,1):
                    for b in (0,1):
                        n+=1
                        eqs=[e[0]-p,e[1]-p,d[0]-a*p,d[1]-b*p]
                        assert no_common_zero(eqs),(p0,r,T,J,a,b,eqs)
    print('infinite affine systems excluded:',n)


if __name__=='__main__':
    finite()
    affine()
