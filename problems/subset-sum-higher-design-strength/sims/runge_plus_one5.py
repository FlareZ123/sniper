#!/usr/bin/env python3
"""Exact bounded deletion-prime remainder for the unbounded p=1 (mod d) theorem.
Only j=1 in the original orientation and j=d-2 after flipping need be tested.
All computations are integers; no prime bound on p is used.
"""
from collections import Counter
from math import gcd, isqrt
import sys


def primes(n):
    s = bytearray(b'\x01')*(n+1)
    s[:2] = b'\x00\x00'
    for i in range(2, isqrt(n)+1):
        if s[i]:
            s[i*i:n+1:i] = bytes((n-i*i)//i+1)
    return (i for i in range(5, n+1, 2) if s[i])


def ceildiv(a, b):
    return -((-a)//b)


def roots(a,b,c,stats):
    if a == 0:
        stats['linear'] += 1
        assert b or c, 'identically zero polynomial'
        return [-c//b] if b and (-c)%b==0 else []
    stats['discriminants'] += 1
    delta=b*b-4*a*c
    if delta<0:
        return []
    r=isqrt(delta)
    if r*r!=delta:
        return []
    stats['squares']+=1
    return sorted({x//(2*a) for x in (-b+r,-b-r) if x%(2*a)==0})


def scan(d,j,flip,stats):
    stats['shapes']+=1
    A=2*d*d-2*d+1
    L=4*d-3
    T=A-L
    R=(3*d-1)*(2*d-2*j-1)
    X=A-j*L
    Y=A+(d-j)*L
    W=T*R
    t=T*X*Y
    B2=-2*d*j-d+2*j
    B1=-2*d*d+2*d*j+3*d+2*j-2
    B0=4*d-4*j-2
    C3=-j*(d-j)
    C2=d*j+d-j*j-2*j
    C1=-d+2*j+1
    q2=C3*R
    n1=B2*X*Y+C2*A*R+L*q2
    assert n1%A==0
    q1=n1//A
    n0=B1*X*Y+C1*A*R+L*q1
    assert n0%A==0
    q0=n0//A
    assert B0*X*Y-A*R==-L*q0
    pmin=d**3+2
    E=ceildiv((abs(L)+abs(B1)+abs(C2))*pmin**2+(abs(B0)+abs(C1))*pmin+1,pmin**3)
    assert 0<E<-C3
    def cross(target):
        # Unique positive root of f(x)=target; floor(sqrt(discriminant))
        # gives the exact floor of the root after integer division.
        z=(-B2*W+isqrt((B2*W)**2-4*A*(C3*W*W-target)))//(2*A)
        f=A*z*z+B2*W*z+C3*W*W
        return z if f>=target else z+1
    Amin=A*pmin-L
    lo=cross(-E*W*W)-1+min(0,(-t)//Amin)
    hi=cross(E*W*W)+max(0,ceildiv(W*L-t,Amin))
    # With p=1 mod d, the original orientation (j=1) has k=-16 mod d;
    # the flipped orientation (j=d-2) has k=-28 mod d. Combine with
    # L*k=t mod A. Its explicit solution is below.
    g=gcd(A,L)
    assert g in (1,5)
    base=j*(d-j)*L*L+(8 if flip else -7)*A
    step=A*d//g
    assert (L*base-t)%A==0
    assert (L*step)%A==0
    assert base%d==(-28 if flip else -16)%d
    for k in range(lo+(base-lo)%step,hi+1,step):
        stats['quotients']+=1
        assert (t-L*k)%A==0
        v=(t-L*k)//A
        aa=A*k*k+B2*W*k+C3*W*W
        bb=2*A*k*v+B1*W*k+W*T*q1
        cc=A*v*v+B0*W*k+W*T*q0
        if aa and abs(aa)*pmin*pmin>abs(bb)*pmin+abs(cc):
            stats['large_term']+=1
            continue
        for p in roots(aa,bb,cc,stats):
            stats['integer']+=1
            assert aa*p*p+bb*p+cc==0
            if p<pmin or p%d!=1 or p%2!=1:
                continue
            stats['range']+=1
            if (k*p+v)%W:
                continue
            u=(k*p+v)//W
            if not 2<=u<=p-2 or (u-1+j*p)%2:
                continue
            l=(u-1+j*p)//2
            m=d*p
            if not 1<=l<m:
                continue
            stats['digit']+=1
            if flip:
                u,l=p-u,m-l-1
            if not 2<=u<=p-2 or not 1<=l<m or u%(d*d) or l%d or (2*l-u+1)%p:
                continue
            pd,ud=p-1,u
            while pd%d==0:
                pd//=d
                if ud%d:
                    break
                ud//=d
            else:
                if ud%(d*d) or u*(u-1)*(d-1)*(d-2)%(p-1):
                    continue
                assert u*(u-1)*(m-1)*(m-2)==(p-1)*l*((p+2*u)*m-4*u-2*p*l)
                stats['survivors']+=1
                print('INTEGER SURVIVOR',d,j,k,p,u,l,flip)


def main():
    bound=int(sys.argv[1]) if len(sys.argv)>1 else 250000
    direct,flipped=Counter(),Counter()
    for d in primes(bound):
        scan(d,1,False,direct)
        # The analytic flipped proof already covers d>=100; independently
        # include the entire requested finite range here as well.
        scan(d,d-2,True,flipped)
    keys=('shapes','quotients','large_term','linear','discriminants','squares','integer','range','digit','survivors')
    print('bound',bound)
    for label,stats in [('direct',direct),('flipped',flipped)]:
        print(label,' '.join(f'{k}={stats[k]}' for k in keys))
    assert direct['survivors']==flipped['survivors']==0

if __name__=='__main__':
    main()
