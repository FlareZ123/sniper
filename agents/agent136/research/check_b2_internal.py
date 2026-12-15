#!/usr/bin/env python3
"""Exact checks for the denominator-two internal-gap theorem."""
from fractions import Fraction as F
from math import gcd
from argparse import ArgumentParser
from check_drift_chain import gaps

def pp(x):return max(F(0),x)

def geometry(limit):
    ncheck=0
    for m in range(5,limit+1):
        for d in range(1,m//2):
            if (m+d)%2:continue
            v=(m+d)//2
            if gcd(v,m)!=1:continue
            for j in range(2,m+1):
                G=gaps(m,v,j)
                T=max(0,m-(j-2)*d)
                assert 2*sum(g*g for g in G)<=2*(j-2)*d*d+T*T+(j%2==0)*d*d
                if j%2==0 and (j-1)*d<m:
                    assert max(G)==(m-(j-3)*d)//2 or max(G)==d
                ncheck+=1
    return ncheck

def high_geometry():
    ncheck=0
    for m in range(700,3000,11):
        for d in range(3,min(12,m//230)+1):
            if (m+d)%2:continue
            v=(m+d)//2
            if gcd(v,m)!=1:continue
            for y in (F(24,25),F(1),F(9,8)):
                h=y*m/d
                if h<256 or h>=m:continue
                for phi in (F(0),F(1,3),F(2,3)):
                    j=-((-(h-phi+1))//1)
                    G=gaps(m,v,j)
                    assert max(G)>=d,(m,d,h,phi,j,G)
                    j=2*((min(h,F(m,d))-1)//2)
                    G=gaps(m,v,j)
                    assert max(G)==(m-(j-3)*d)//2,(m,d,h,j,G)
                    ncheck+=1
    return ncheck

def constants():
    r=F(257,256);delta=F(9,8*256);err=(1+F(81,64))/512+F(1,256)+r*delta/2+2*r*(F(81,64*256)+(F(1,25)+3*delta)**2/2)
    assert err<F(1,40)
    print('mean error budget',err,'margin',F(1,40)-err)
    assert F(1,128)+F(2,3*128**2)<F(1,120)
    margins=[F(16,27)-F(1,3)-F(17,128), F(1,9)-F(1,384)-((1+F(5,256))**2-1)/2,
             F(7,96)-F(1,384)-F(129,8192),F(7,18),F(4,3)-F(8,9)*r]
    for i,x in enumerate(margins):
        assert x>F(1,30);print('case',i,'margin before budget',x)

def main():
    ap=ArgumentParser();ap.add_argument('--limit',type=int,default=80);args=ap.parse_args()
    print('gap-square checks',geometry(args.limit))
    print('high-cost intact-gap cases',high_geometry())
    constants()
    print('PASS denominator-two internal-gap scalar margins')
if __name__=='__main__':main()
