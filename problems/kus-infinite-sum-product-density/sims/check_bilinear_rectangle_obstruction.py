"""Exact finite checks of algebra for the bilinear extension."""
from itertools import product
from math import gcd

def F(a,b,c,d,x,y):
    return a*x*y+b*x+c*y+d

def main():
    for a,b,c,d in product(range(1,6),range(-3,4),range(-3,4),range(-3,4)):
        for x,y in product(range(1,7),repeat=2):
            assert a*F(a,b,c,d,x,y)+b*c-a*d==(a*x+c)*(a*y+b)
    for m in range(2,65):
        for u in range(1,16):
            if gcd(m,u)!=1: continue
            for v in range(-4,5):
                assert len({(u*n+v)%m for n in range(m)})==m
    # Finite ratio gap: intervals with indices k>=4. Internal ratio < 1+1/1000;
    # across different intervals the larger/smaller ratio exceeds 1000.
    T=lambda k: 2**(2**k)
    for k in range(4,8):
        assert 1000*k<T(k)
        assert T(k+1)>1000*(T(k)+k)
    # Anchor slopes and ratios for signed offsets.
    for a,b,c,d in product(range(1,4),range(-3,4),range(-3,4),range(-3,4)):
        x,xp=10,11
        s,sp=a*x+c,a*xp+c
        assert s>0 and sp>s
        for y in range(1,10):
            assert F(a,b,c,d,x,y)==s*y+b*x+d
            assert F(a,b,c,d,xp,y)==sp*y+b*xp+d
    print("PASS exact bilinear, affine permutation, interval separation and anchor checks")
if __name__=="__main__":
    main()
