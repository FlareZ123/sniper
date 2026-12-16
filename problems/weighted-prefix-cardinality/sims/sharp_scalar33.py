"""Exact short-high cap and scalar lower-profile diagnostics.
The asymptotic estimates and A23 fixed-margin dependency are analytic.
"""
from fractions import Fraction as F
from math import comb,isqrt
from random import Random


def short_shift(rng):
    n=0
    for _ in range(100):
        u=rng.randrange(12,120)
        L=rng.randrange(5000,20000)*u
        k=rng.randrange(3*L//4,L+1)
        # S=16 sqrt(u L); use exact ceil of the root.
        z=isqrt(u*L); S=16*(z+(z*z<u*L))
        A=rng.randrange((2*k)//3+S+2,k+1)
        B=k-A; bv=rng.randrange(u+1)
        g=F(3*A-2*k,3)
        assert g*g>256*u*L
        s=-(-(2*u*k*g.denominator)//g.numerator)
        assert u+s<=g/2
        Ap=A-u-s; Bp=B+s
        assert Ap+Bp==k-u and F(Ap,k-u)>=F(2,3)+g/(2*k)
        # Exact binomial ratio without constructing two million-bit factorials.
        R=F(1)
        for i in range(u): R*=F(A-i,k-i)
        for j in range(1,s+1): R*=F(A-u-j+1,B+j)
        assert R>=2**(bv+s)
        assert u-bv+bv+s+Ap==A
        n+=1
    return n


def lower_profile(m):
    K=m**4;b=m;g=isqrt(K*(K.bit_length()-1))//16
    alpha=F(1,4)
    W=[]; n=0; total=F(0); maxrank=0
    for k in range(K,K+b):
        A=(2*k+2)//3+g
        end=min(k-1,A+isqrt(K))
        v=comb(k,A);weight=0;count=0
        target=F(3**k,4*b)
        for r in range(A,end+1):
            rem=target-weight
            if rem<=0:break
            coin=2**r
            need=-(-rem.numerator//(rem.denominator*coin))
            x=min(v,need)
            count+=x;weight+=x*coin
            v=v*(k-r)//(r+1)
        assert count>0 and F(weight,3**k)>=alpha/b
        assert F(weight,3**k)<=alpha/b+F(2,3)**K
        assert count*2**A<=weight
        W.append((k,weight,count))
        n+=count;total+=F(weight,3**k)
        maxrank=max(maxrank,end)
    assert alpha<=total<=F(1,3)
    assert n*F(2,3)**K>=alpha
    # Bound total high output mass via event at base K, exactly.
    # For modest m this bound need not yet be small; the proof is asymptotic.
    r=(2*K+2)//3+(g//2)-b
    r=max(0,r)
    v=comb(K,r);T=0
    for a in range(r,K+1):
        T+=v*2**a
        v=v*(K-a)//(a+1)
    event_bound=F(T,3**K)
    assert event_bound<=1
    return len(W),n.bit_length(),g,event_bound


def run():
    print('short-high exact cap transforms:',short_shift(Random(33504203)))
    levels=0
    for m in [4,5,6,8,10,12]:
        cells,logn,g,t=lower_profile(m)
        levels+=cells
        print('m',m,'levels',cells,'n bit length',logn,'g',g,'event-bound<1:',t<1)
    print('exact lower-profile depth cells:',levels)
    print('PASS')

if __name__=='__main__':run()
