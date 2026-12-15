#!/usr/bin/env python3
"""Finite exact short-band and nearby-cap arithmetic regressions, not a proof of density."""
from collections import defaultdict
from fractions import Fraction
from math import gcd,isqrt

def caps(n,r,m,D):
    v=(r+6*m)*n*n
    lo=max(0,(v+r-1)//r-m*D)
    lo=max(n,0 if not lo else isqrt(lo-1)+1)
    hi=min(2*n,isqrt(v//r+m*D))
    return range(lo,hi+1)

def progression(k,j,b,lo,hi):
    a=9*k*k
    mod=2*j
    d=gcd(a,mod)
    if b%d:
        return []
    mod//=d
    u=(b//d)*pow(a//d,-1,mod)%mod if mod>1 else 0
    return list(range(lo+(u-lo)%mod,hi+1,mod))

def check_census():
    rational=nonrational=0
    for D in (0,1,3,7):
        for X in (8,16,32,64,128):
            widths=defaultdict(set)
            heights=defaultdict(set)
            scales=defaultdict(set)
            for n in range(X,2*X):
                for r in range(2,min(isqrt(16*n),n*n//max(1,D))+1):
                    C=[caps(n,r,m,D) for m in range(r)]
                    for m in range(1,r):
                        for k in range(1,min(5,m)+1):
                            for z in C[m]:
                                for zp in C[m-k]:
                                    if zp>=z: continue
                                    w=z-zp
                                    T=z*z-zp*zp
                                    E0=r*T-6*k*n*n
                                    e0=k*(z*z-n*n)-m*T
                                    if abs(E0)>r*k*D or abs(e0)>k*m*D: continue
                                    g=gcd(gcd(n,z),zp)
                                    assert E0%(g*g)==e0%(g*g)==0
                                    if not (E0 or e0):
                                        rational+=1
                                        assert r<9*k*k
                                        if n>1 and all(n%d for d in range(2,isqrt(n)+1)) and r<n*n:
                                            assert z==2*n and zp==n
                                    else:
                                        nonrational+=1
                                        assert g*g<=r*k*D
                                        f=Fraction(w,n)
                                        h=Fraction(z,n)
                                        assert f.denominator*4*k>=r
                                        widths[r,m,k].add(f)
                                        heights[r,m,k,f].add(h)
                                        scales[r,m,k,f,h].add(g)
                                    a=r+6*m
                                    q=a-3*k
                                    E=6*e0-E0
                                    j=(2*a-3*k)*w-6*k*z
                                    b=9*k*k*w-2*q*j
                                    assert E==6*k*z*z-a*T
                                    assert w*b+j*j==6*k*E
                                    if j>0:
                                        assert w in progression(k,j,b,1,2*n)
                                        assert (9*k*k*w-b)//(2*j)==q
                                    if j==0:
                                        assert 2*E==3*k*w*w and 3*k*T==2*q*w*w
                                        if r*r*D<n*n:
                                            assert 3*w*w<=8*r*D
                                    for d in (-k,k):
                                        v=zp if d<0 else z
                                        u=z if d<0 else zp
                                        t=m if d<0 else m-k
                                        F=r*u*u-(r+6*t)*n*n
                                        G=r*(v*v-u*u)-6*d*n*n
                                        assert r*((r+6*t)*v*v-(r+6*t+6*d)*u*u)==(r+6*t)*G-6*d*F
            assert all(len(s)<=16*D*key[2]+1 for key,s in widths.items())
            assert all(len(s)<=16*D*key[2]+1 for key,s in heights.items())
            assert all(len(s)<=isqrt(key[0]*key[2]*D) for key,s in scales.items())
        print(f"D={D}: cumulative rational={rational}, nonrational={nonrational}",flush=True)
    assert rational>0 and nonrational>0
    print("BAND CENSUS PASS",flush=True)

def main():
    for k in range(1,11):
        for j in range(1,41):
            for b in range(-10,11):
                assert progression(k,j,b,1,160)==[w for w in range(1,161) if (9*k*k*w-b)%(2*j)==0]
    for k in range(1,41):
        for d in range(1,6*k+1):
            for u in range(1,3*k+1):
                if (6*k)%d: continue
                x=u*u+6*k//d
                if isqrt(x)**2==x: assert d*u*u<9*k*k
    for delta in range(1,101):
        N=1000*delta**12
        assert 10**5*33**6*delta**48<=17**5*N**4
    for beta in (Fraction(1,200),Fraction(1,150),Fraction(1,142)):
        alpha=Fraction(7,18)+beta/6
        g=Fraction(35,36)+47*beta/12
        assert 5*alpha/2+7*beta/2==g
        assert Fraction(7,6)-alpha/2+4*beta==g
        assert max(g,Fraction(11,12)+32*beta/3)<1
        assert 5*beta+1-3*alpha<0
    print("CONGRUENCES AND EXPONENTS PASS",flush=True)
    check_census()

if __name__=="__main__":
    main()
