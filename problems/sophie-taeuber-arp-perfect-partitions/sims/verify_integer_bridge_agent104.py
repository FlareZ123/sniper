#!/usr/bin/env python3
"""Exact finite arithmetic regression; not a premise of the density theorem."""
from collections import defaultdict
from fractions import Fraction
from math import gcd, isqrt

def square(x):
    return x >= 0 and isqrt(x)**2 == x

def ceildiv(a,b):
    return -((-a)//b)

def ceil_sqrt(x):
    return 0 if x<=0 else 1+isqrt(x-1)

def caps(n,r,m,D):
    # Solve the exact integral interval for the cap square.
    c=(r+6*m)*n*n
    lo=max(n,ceil_sqrt(ceildiv(c,r)-m*D))
    hi=min(2*n,isqrt(c//r+m*D))
    return range(lo,hi+1)

def progression(j,b,lo,hi):
    mod=2*j
    d=gcd(9,mod)
    if b%d:
        return []
    mod//=d
    a=(b//d)*pow(9//d,-1,mod)%mod if mod>1 else 0
    first=lo+(a-lo)%mod
    return list(range(first,hi+1,mod))

def check_census():
    total=0
    for D in (0,1,2,4,8):
        dtotal=0
        for X in (8,16,32,64,128,256):
            widths=defaultdict(set)
            heights=defaultdict(set)
            scales=defaultdict(set)
            for n in range(X,2*X):
                for r in range(3,min(isqrt(16*n),n*n//max(1,D))+1):
                    C=[caps(n,r,m,D) for m in range(r)]
                    for m in range(1,r):
                        for z in C[m]:
                            for zp in C[m-1]:
                                if zp>=z:
                                    continue
                                w=z-zp
                                K=z*z-zp*zp
                                E=r*K-6*n*n
                                e=z*z-n*n-m*K
                                if abs(E)>r*D or abs(e)>m*D:
                                    continue
                                dtotal+=1
                                g=gcd(gcd(n,z),zp)
                                assert E or e
                                assert E%(g*g)==e%(g*g)==0
                                assert g*g<=r*D
                                a=Fraction(w,n)
                                b=Fraction(z,n)
                                assert a.denominator*4>=r
                                widths[r,m].add(a)
                                heights[r,m,a].add(b)
                                scales[r,m,a,b].add(g)
                                k=r+6*m
                                q=k-3
                                B=6*e-E
                                j=(2*k-3)*w-6*z
                                t=9*w-2*q*j
                                assert B==6*z*z-k*K
                                assert 9*w*w-2*q*w*j+j*j==6*B
                                assert w*t+j*j==6*B
                                if j>0:
                                    assert w in progression(j,t,1,2*n)
                                    assert (9*w-t)//(2*j)==q
                                assert ((2*k-3)*w-j)//6==z
            assert all(len(s)<=16*D+1 for s in widths.values())
            assert all(len(s)<=16*D+1 for s in heights.values())
            assert all(len(s)<=isqrt(key[0]*D) for key,s in scales.items())
            # Spacing claims checked exactly, without floating-point square roots.
            for s in widths.values():
                a=sorted(s)
                assert all(y-x>=Fraction(1,4*X*X) for x,y in zip(a,a[1:]))
            for key,s in heights.items():
                a=sorted(s)
                b=key[2].denominator
                assert all(y-x>=Fraction(b,4*X*X) for x,y in zip(a,a[1:]))
        print("D=%d exact relaxed bridge triples=%d"%(D,dtotal),flush=True)
        if D==0:
            assert dtotal==0
        total+=dtotal
    assert total>0
    print("CENSUS PASS total=%d"%total,flush=True)

def main():
    for gap,expected in [(6,[2]),(12,[4])]:
        actual=[a for a in range(1,100001) if square(a*(a+gap))]
        assert actual==expected,(gap,actual)
    print("SQUARECLASS PASS",flush=True)
    for j in range(1,81):
        for b in range(-18,19):
            assert progression(j,b,1,500)==[w for w in range(1,501) if (9*w-b)%(2*j)==0]
    print("CONGRUENCE PASS",flush=True)
    check_census()

if __name__=="__main__":
    main()
